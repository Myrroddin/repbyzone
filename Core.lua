-- Cache global functions and constants once; keep saved-variable access through the live global table.
local _G = _G
local ACCEPT = ACCEPT
local CollapseFactionHeader = C_Reputation and C_Reputation.CollapseFactionHeader or CollapseFactionHeader
local DEFAULT = DEFAULT
local Enum = Enum
local ExpandFactionHeader = C_Reputation and C_Reputation.ExpandFactionHeader or ExpandFactionHeader
local FACTION_ALLIANCE = FACTION_ALLIANCE
local FACTION_HORDE = FACTION_HORDE
local FACTION_INACTIVE = FACTION_INACTIVE
local GetActiveCovenantID = C_Covenants and C_Covenants.GetActiveCovenantID
local GetBestMapForUnit = C_Map.GetBestMapForUnit
local GetDelvesFactionForSeason = C_DelvesUI and C_DelvesUI.GetDelvesFactionForSeason
local GetFactionDataByID = C_Reputation and C_Reputation.GetFactionDataByID
local GetFactionDataByIndex = C_Reputation and C_Reputation.GetFactionDataByIndex
local GetInstanceInfo = GetInstanceInfo
local GetInventoryItemID = GetInventoryItemID
local GetMapInfo = C_Map.GetMapInfo
local GetMinimapZoneText = GetMinimapZoneText
local GetNumFactions = C_Reputation and C_Reputation.GetNumFactions or GetNumFactions
local GetWatchedFactionData = C_Reputation and C_Reputation.GetWatchedFactionData
local INVSLOT_TABARD = INVSLOT_TABARD
local IsInInstance = IsInInstance
local IsPlayerNeutral = IsPlayerNeutral
local IsQuestFlaggedCompleted = C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted
local LegacyGetFactionInfo = GetFactionInfo
local LegacyGetFactionInfoByID = GetFactionInfoByID
local LegacyGetWatchedFactionInfo = GetWatchedFactionInfo
local LibStub = LibStub
local max = math.max
local MAX_REPUTATION_REACTION = MAX_REPUTATION_REACTION
local next = next
local NONE = NONE
local pairs = pairs
local rawget = rawget
local SetWatchedFactionByID = C_Reputation and C_Reputation.SetWatchedFactionByID
local SetWatchedFactionIndex = C_Reputation and C_Reputation.SetWatchedFactionByIndex or SetWatchedFactionIndex
local StaticPopupDialogs = StaticPopupDialogs
local StaticPopup_Show = StaticPopup_Show
local tonumber = tonumber
local type = type
local UNKNOWN = UNKNOWN
local UnitClassBase = UnitClassBase
local UnitFactionGroup = UnitFactionGroup
local UnitOnTaxi = UnitOnTaxi
local UnitRace = UnitRace
local WOW_PROJECT_BURNING_CRUSADE_CLASSIC = WOW_PROJECT_BURNING_CRUSADE_CLASSIC
local WOW_PROJECT_CAMELOT = WOW_PROJECT_CAMELOT
local WOW_PROJECT_CLASSIC = WOW_PROJECT_CLASSIC
local WOW_PROJECT_ID = WOW_PROJECT_ID
local WOW_PROJECT_MAINLINE = WOW_PROJECT_MAINLINE
local WOW_PROJECT_MISTS_CLASSIC = WOW_PROJECT_MISTS_CLASSIC
local WOW_PROJECT_WRATH_CLASSIC = WOW_PROJECT_WRATH_CLASSIC

-- WoWLua-LS needs this class link, AceDB type, and the methods supplied by later-loaded files.
---@class RepByZone: AceAddon, AceEvent-3.0, AceConsole-3.0, LibAboutPanel-2.0
---@field db AceDBObject-3.0
---@field racialRepID number
---@field covenantRepID number
---@field tabardExemptDungeons table<number, boolean>?
---@field GetOptions function
---@field InstancesAndFactionList function
---@field ZoneAndFactionList function
---@field SubZonesAndFactionsList function
local addon = LibStub("AceAddon-3.0"):NewAddon("RepByZone", "AceEvent-3.0", "AceConsole-3.0", "LibAboutPanel-2.0")
local L = LibStub("AceLocale-3.0"):GetLocale("RepByZone")

addon.isEra = WOW_PROJECT_ID == WOW_PROJECT_CLASSIC
addon.isForever = WOW_PROJECT_ID == WOW_PROJECT_CAMELOT
addon.isTBC = WOW_PROJECT_ID == WOW_PROJECT_BURNING_CRUSADE_CLASSIC
addon.isWrath = WOW_PROJECT_ID == WOW_PROJECT_WRATH_CLASSIC
addon.isMists = WOW_PROJECT_ID == WOW_PROJECT_MISTS_CLASSIC
addon.isStandard = WOW_PROJECT_ID == WOW_PROJECT_MAINLINE
addon.hasTabards = addon.isWrath or addon.isMists or addon.isStandard
addon.playerFaction = UnitFactionGroup("player")

-- Normalize only the values actually consumed below, without allocating replacement tables.
local function GetFactionInfo(index)
	if GetFactionDataByIndex then
		local data = GetFactionDataByIndex(index)
		if data then
			return data.name, data.isHeader, data.isCollapsed, data.factionID, data.isHeaderWithRep, data.isChild
		end
	elseif LegacyGetFactionInfo then
		local name, _, _, _, _, _, _, _, isHeader, isCollapsed, hasRep, _, isChild, factionID = LegacyGetFactionInfo(index)
		return name, isHeader, isCollapsed, factionID, hasRep, isChild
	end
end

local function GetFactionInfoByID(factionID)
	if GetFactionDataByID then
		local data = GetFactionDataByID(factionID)
		if data then return data.name, data.reaction end
	elseif LegacyGetFactionInfoByID then
		local name, _, reaction = LegacyGetFactionInfoByID(factionID)
		return name, reaction
	end
end

local function GetWatchedFactionID()
	if GetWatchedFactionData then
		local data = GetWatchedFactionData()
		return data and data.factionID or 0
	elseif LegacyGetWatchedFactionInfo then
		local _, _, _, _, _, factionID = LegacyGetWatchedFactionInfo()
		return factionID or 0
	end
	return 0
end

local CURRENT_DB_VERSION = 2
local TORGHAST_DIFFICULTY_ID = 167
local DELVES_DIFFICULTY_ID = 208
local db
local isOnTaxi = false
local instancesAndFactions
local zonesAndFactions
local subZonesAndFactions
local tabardID
local tabardStandingStatus = false
local bodyguardRepID
local playerClass = UnitClassBase("player")

-- Shared data helpers follow the current faction, including a neutral character choosing a side.
function addon:GetFactionID(allianceFactionID, hordeFactionID, neutralFactionID)
	if self.playerFaction == "Alliance" then return allianceFactionID end
	if self.playerFaction == "Horde" then return hordeFactionID end
	return neutralFactionID
end

function addon:GetSingleFactionID(faction, factionID)
	if self.playerFaction == faction then return factionID end
end

function addon:GetClassFactionID(faction, class, factionID)
	if playerClass == class then return self:GetSingleFactionID(faction, factionID) end
end

-- Racial defaults are independent of the account-wide allied-race unlock.
local racialFactions = {
	-- [playerRaceName]		= factionID

	-- Classic Era
	["Dwarf"]				= 47,		-- Dwarf/Ironforge
	["Gnome"]				= 54,		-- Gnome/Gnomeregan
	["Human"]				= 72,		-- Human/Stormwind
	["NightElf"]			= 69,		-- Night Elf/Darnassus
	["Orc"]					= 76,		-- Orc/Orgrimmar
	["Scourge"]				= 68,		-- Scourge (Forsaken)/Undercity
	["Tauren"]				= 81,		-- Tauren/Thunder Bluff
	["Troll"]				= 530,		-- Troll/Darkspear Trolls

	-- The Burning Crusade
	["BloodElf"]			= 911,		-- Blood Elf/Silvermoon City
	["Draenei"]				= 930,		-- Draenei/Exodar

	-- Cataclysm
	["Goblin"]				= 1133,		-- Goblin/Bilgewater Cartel
	["Worgen"]				= 1134,		-- Worgen/Gilneas

	-- Legion
	["HighmountainTauren"]	= 1828,		-- Highmountain Tauren/Highmountain Tribe
	["LightforgedDraenei"]	= 2165,		-- Lightforged Draenei/Army of the Light
	["Nightborne"]			= 1859,		-- Nightborne/The Nightfallen
	["VoidElf"]				= 2170,		-- Void Elf/Argussian Reach

	-- Battle for Azeroth
	["DarkIronDwarf"]		= 2159,		-- Dark Iron Dwarf/7th Legion
	["KulTiran"]			= 2160,		-- Kul Tiran/Proudmoore Admiralty
	["MagharOrc"]			= 941,		-- Maghar Orc/The Mag'har
	["Mechagnome"]			= 2391,		-- Mechagnome/Rustbolt Resistance
	["Vulpera"]				= 2158,		-- Vulpera/Voldunai
	["ZandalariTroll"]		= 2103,		-- Zandalari Troll/Zandalari Empire

	-- The War Within
	["EarthenDwarf"]		= 2590,		-- Earthen/Council of Dornogal
}

local function GetRacialRep()
	local _, race = UnitRace("player")
	if race == "Pandaren" then return addon:GetFactionID(1353, 1352, 1216) or 1216 end
	if race == "Dracthyr" then return addon:GetFactionID(2524, 2523) or 0 end
	if race == "Harronir" then return addon:GetFactionID(2729, 2728) or 0 end
	if race == "Skyborne" then return addon:GetFactionID(2779, 2778) or 0 end
	return racialFactions[race] or addon:GetFactionID(72, 76) or 0
end

local defaults = {
	profile = {
		enabled = true,
		ignoreExaltedTabards = true,
		useFactionTabards = true,
		verbose = true,
		watchOnTaxi = true,
		watchSubZones = true,
		watchWoDBodyGuards = {["**"] = true},
	},
	char = {watchedRepID = GetRacialRep()},
	global = {},
}

function addon:OnInitialize()
	-- AceDB creates the saved-variable table, so distinguish an existing database before New runs.
	local savedDatabase = rawget(_G, "RepByZoneDB")
	local existingDatabase = type(savedDatabase) == "table" and next(savedDatabase) ~= nil
	self.db = LibStub("AceDB-3.0"):New("RepByZoneDB", defaults, true)

	local oldVersion = tonumber(self.db.global.current_db_version) or 0
	if existingDatabase and oldVersion < CURRENT_DB_VERSION then
		-- Reset before registering callbacks: initialization has not configured the addon yet.
		self.db:ResetDB(DEFAULT)
		StaticPopupDialogs["REPBYZONE_RESET"] = {
			text = L["RepByZone has been updated. The settings have been reset to defaults."],
			button1 = ACCEPT,
			timeout = 0,
			whileDead = true,
			hideOnEscape = true,
		}
		StaticPopup_Show("REPBYZONE_RESET")
	end
	-- Preserve a newer marker when switching between addon versions.
	self.db.global.current_db_version = max(oldVersion, CURRENT_DB_VERSION)

	db = self.db.profile
	self.db.RegisterCallback(self, "OnProfileChanged", "RefreshConfig")
	self.db.RegisterCallback(self, "OnProfileCopied", "RefreshConfig")
	self.db.RegisterCallback(self, "OnProfileReset", "RefreshConfig")
	self:SetEnabledState(db.enabled)

	local options = self:GetOptions()
	options.args.profiles = LibStub("AceDBOptions-3.0"):GetOptionsTable(self.db)
	options.args.aboutTab = self:AboutOptionsTable("RepByZone")
	options.args.aboutTab.order = -1
	LibStub("AceConfig-3.0"):RegisterOptionsTable("RepByZone", options)
	LibStub("AceConfigDialog-3.0"):AddToBlizOptions("RepByZone", "RepByZone")
	self:RegisterChatCommand("repbyzone", "SlashHandler")
	self:RegisterChatCommand("rbz", "SlashHandler")
end

local citySubZonesAndFactions = {
	[L["Dwarven District"]] = 47,
	[L["The Salty Sailor Tavern"]] = 21,
	[L["Tinker Town"]] = 54,
	[L["Valley of Spirits"]] = 530,
	[L["Valley of Wisdom"]] = 81,
}
if addon.isTBC or addon.isWrath or addon.isMists or addon.isStandard then
	citySubZonesAndFactions[L["Shrine of Unending Light"]] = 932
	citySubZonesAndFactions[L["The Seer's Library"]] = 934
end
if addon.isWrath or addon.isMists or addon.isStandard then
	citySubZonesAndFactions[L["The Crimson Dawn"]] = 1124
	citySubZonesAndFactions[L["The Silver Blade"]] = 1094
end

-- Rebuild faction-dependent data only when identity or covenant changes, not on every zone event.
function addon:RefreshFactionData()
	self.racialRepID = GetRacialRep()
	self.covenantRepID = self:CovenantToFactionID()
	instancesAndFactions = self:InstancesAndFactionList()
	zonesAndFactions = self:ZoneAndFactionList()
	subZonesAndFactions = self:SubZonesAndFactionsList()
	if self.isWrath or self.isMists or self.isStandard then
		citySubZonesAndFactions[L["A Hero's Welcome"]] = self:GetFactionID(1094, 1124)
		citySubZonesAndFactions[L["The Beer Garden"]] = self:GetFactionID(1094, 1124)
		citySubZonesAndFactions[L["The Filthy Animal"]] = self:GetFactionID(1094, 1124)
	end
end

function addon:ConfigureEvents()
	self:UnregisterAllEvents()
	-- Login and instance loads need a location refresh even when no zoning event follows.
	self:RegisterEvent("PLAYER_ENTERING_WORLD", "SwitchedZones")
	-- Reputation data can arrive after the first location event on every client.
	self:RegisterEvent("UPDATE_FACTION", "UpdateTabardStanding")
	self:RegisterEvent("ZONE_CHANGED_NEW_AREA", "SwitchedZones")
	self:RegisterEvent("PLAYER_CONTROL_LOST", "CheckTaxi")
	self:RegisterEvent("PLAYER_CONTROL_GAINED", "CheckTaxi")
	if db.watchSubZones then
		self:RegisterEvent("ZONE_CHANGED", "SwitchedZones")
		self:RegisterEvent("ZONE_CHANGED_INDOORS", "SwitchedZones")
	end
	if self.hasTabards and db.useFactionTabards then
		self:RegisterEvent("UNIT_INVENTORY_CHANGED", "GetEquippedTabard")
	end
	if IsPlayerNeutral() then
		self:RegisterEvent("NEUTRAL_FACTION_SELECT_RESULT", "OnFactionSelected")
	end
	if self.isStandard then
		self:RegisterEvent("COVENANT_CHOSEN", "GetCovenantRep")
		self:RegisterEvent("CHAT_MSG_MONSTER_SAY", "UpdateActiveBodyguardRepID")
		self:RegisterEvent("GOSSIP_CLOSED", "UpdateActiveBodyguardRepID")
	end
end

function addon:OnEnable()
	self:CheckTaxi()
	self.playerFaction = UnitFactionGroup("player")
	-- Catch a neutral character's faction selection even if it happened while this addon was disabled.
	if self.db.char.watchedRepID == 1216 and self.playerFaction ~= "Neutral" then
		self.db.char.watchedRepID = GetRacialRep()
	end
	self:RefreshFactionData()
	bodyguardRepID = self:GetActiveBodyguardRepID()
	self:GetEquippedTabard(nil, "player")
	self:ConfigureEvents()
end

function addon:OnDisable()
	self:UnregisterAllEvents()
	isOnTaxi = nil
	tabardID = nil
	tabardStandingStatus = nil
	bodyguardRepID = nil
	instancesAndFactions = nil
	zonesAndFactions = nil
	subZonesAndFactions = nil
end

function addon:RefreshConfig()
	db = self.db.profile
	if not db.enabled then
		self:Disable()
	elseif self:IsEnabled() then
		-- AceAddon skips OnEnable for an already enabled addon; reapply the new profile here.
		self:OnEnable()
	else
		self:Enable()
	end
	-- Login waits for location events; explicit configuration changes refresh immediately.
	if db.enabled then self:SwitchedZones() end
end

function addon:SlashHandler()
	LibStub("AceConfigDialog-3.0"):Open("RepByZone")
end

function addon:CheckTaxi()
	-- Control changes refresh only the taxi flag; zone/subzone events drive reputation updates.
	isOnTaxi = UnitOnTaxi("player")
end

-- Covenant enum values are used only on Standard; older clients need no fabricated Enum table.
local covenantReps = {}
if addon.isStandard and Enum.CovenantType then
	covenantReps[Enum.CovenantType.Kyrian] = 2407
	covenantReps[Enum.CovenantType.Venthyr] = 2413
	covenantReps[Enum.CovenantType.NightFae] = 2422
	covenantReps[Enum.CovenantType.Necrolord] = 2410
end

function addon:CovenantToFactionID()
	local covenantID = self.isStandard and GetActiveCovenantID()
	return covenantReps[covenantID] or self.racialRepID
end

function addon:GetCovenantRep()
	if self:CovenantToFactionID() ~= self.covenantRepID then
		self:RefreshFactionData()
		self:SwitchedZones()
	end
end

function addon:OnFactionSelected(event, success)
	if not success then return end
	local previousRacialRepID = self.racialRepID
	self.playerFaction = UnitFactionGroup("player")
	if self.playerFaction ~= "Alliance" and self.playerFaction ~= "Horde" then return end
	-- Preserve a custom fallback; replace only the default belonging to the former neutral race.
	if self.db.char.watchedRepID == previousRacialRepID then
		self.db.char.watchedRepID = GetRacialRep()
	end
	self:RefreshFactionData()
	local name = GetFactionInfoByID(self.racialRepID) or UNKNOWN
	local faction = self.playerFaction == "Alliance" and FACTION_ALLIANCE or FACTION_HORDE
	self:Print(L["You have joined the %s, switching watched saved variable to %s."]:format(faction, name))
	self:UnregisterEvent(event)
	self:SwitchedZones()
end

addon.WoDFollowerZones = {
	[525]		= true,		-- Frostfire Ridge
	[534]		= true,		-- Tanaan Jungle
	[535]		= true,		-- Talador
	[539]		= true,		-- Shadowmoon Valley
	[542]		= true,		-- Spires of Arak
	[543]		= true,		-- Gorgrond
	[550]		= true,		-- Nagrand
	[582]		= true,		-- Lunarfall
	[590]		= true,		-- Frostwall
}

local bodyguard_quests = {
	-- [questID]	= factionID
	[36877]		= 1736,		-- Tormmok
	[36898]		= 1733,		-- Delvar Ironfist
	[36899]		= 1738,		-- Defender Illona
	[36900]		= 1737,		-- Talonpriest Ishaal
	[36901]		= 1739,		-- Vivianne
	[36902]		= 1740,		-- Aeda Brightdawn
	[36936]		= 1741,		-- Leorajh
}

function addon:GetActiveBodyguardRepID()
	if not self.isStandard or not IsQuestFlaggedCompleted then return end
	for questID, factionID in pairs(bodyguard_quests) do
		if IsQuestFlaggedCompleted(questID) then return factionID end
	end
end

function addon:UpdateActiveBodyguardRepID()
	local factionID = self:GetActiveBodyguardRepID()
	if factionID ~= bodyguardRepID then
		bodyguardRepID = factionID
		self:SwitchedZones()
	end
end

local tabard_itemIDs_to_factionIDs = {
	-- [itemID]		= factionID
	-- Alliance
	[45574]			= 72,		-- Stormwind City
	[45577]			= 47,		-- Ironforge
	[45578]			= 54,		-- Gnomeregan
	[45579]			= 69,		-- Darnassus
	[45580]			= 930,		-- Exodar
	[64882]			= 1134,		-- Gilneas
	[83079]			= 1353,		-- Tushui Pandaren

	-- Horde
	[45581]			= 76,		-- Orgrimmar
	[45582]			= 530,		-- Darkspear Trolls
	[45583]			= 68,		-- Undercity
	[45584]			= 81,		-- Thunder Bluff
	[45585]			= 911,		-- Silvermoon City
	[64884]			= 1133,		-- Bilgewater Cartel
	[83080]			= 1352,		-- Huojin Pandaren
}

function addon:UpdateTabardStanding(event)
	local _, reaction
	if tabardID then _, reaction = GetFactionInfoByID(tabardID) end
	tabardStandingStatus = reaction == MAX_REPUTATION_REACTION
	-- Initialization only fills tabard state; UPDATE_FACTION also retries location selection.
	if event then self:SwitchedZones() end
end

---@param event string?
function addon:GetEquippedTabard(event, unit)
	if not self.hasTabards or unit ~= "player" then return end
	local itemID = GetInventoryItemID("player", INVSLOT_TABARD)
	local factionID = db.useFactionTabards and itemID and tabard_itemIDs_to_factionIDs[itemID] or nil
	if factionID ~= tabardID then
		tabardID = factionID
		self:UpdateTabardStanding()
		if event then self:SwitchedZones() end
	end
end

-- Expanding headers changes row indices. Restore in reverse order so earlier indices remain valid.
local expandedHeaders = {}
function addon:OpenAllFactionHeaders()
	local index = 1
	while index <= GetNumFactions() do
		local name, isHeader, isCollapsed = GetFactionInfo(index)
		if name and isHeader and isCollapsed then
			expandedHeaders[#expandedHeaders + 1] = index
			ExpandFactionHeader(index)
		end
		index = index + 1
	end
end

function addon:CloseAllFactionHeaders()
	for i = #expandedHeaders, 1, -1 do
		CollapseFactionHeader(expandedHeaders[i])
		expandedHeaders[i] = nil
	end
end

function addon:GetAllFactions()
	self:OpenAllFactionHeaders()
	local list = {["0-none"] = NONE}
	local inactive = false
	for index = 1, GetNumFactions() do
		local name, isHeader, _, factionID, hasRep, isChild = GetFactionInfo(index)
		if name and isHeader and not isChild then inactive = name == FACTION_INACTIVE end
		-- Some headers (for example, The Tillers) are themselves valid reputations.
		if name and factionID and factionID > 0 and (not isHeader or hasRep) and not inactive then
			list[factionID] = name
		end
	end
	self:CloseAllFactionHeaders()
	return list
end

-- A known faction may still be absent from this character's reputation list, so report failure.
-- "None" is an explicit successful choice and must not fall through to the racial fallback.
local function WatchFaction(factionID)
	if factionID == "0-none" then factionID = 0 end
	if type(factionID) ~= "number" or factionID < 0 then return false end
	if GetWatchedFactionID() == factionID then return true end
	local name
	if factionID > 0 then
		name = GetFactionInfoByID(factionID)
		if not name then return false end
	end

	local applied = false
	if SetWatchedFactionByID then
		SetWatchedFactionByID(factionID)
		applied = true
	elseif factionID == 0 then
		SetWatchedFactionIndex(0)
		applied = true
	else
		addon:OpenAllFactionHeaders()
		for index = 1, GetNumFactions() do
			local _, _, _, id = GetFactionInfo(index)
			if id == factionID then
				SetWatchedFactionIndex(index)
				applied = true
				break
			end
		end
		addon:CloseAllFactionHeaders()
	end

	-- The watched-faction getter may lag behind a successful setter. Do not replace
	-- an accepted location selection with the fallback based on that immediate read.
	if not applied then return false end
	if name and db.verbose then addon:Print(L["Now watching %s"]:format(name)) end
	return true
end

function addon:SwitchedZones()
	if not db.enabled or (not db.watchOnTaxi and isOnTaxi) then return end

	-- Outdoor zones and instances have separate identifiers and validation requirements.
	local inInstance, instanceType = IsInInstance()
	if inInstance and (not instanceType or instanceType == "none") then return end

	local mapID, parentMapID, instanceID, difficultyID
	if inInstance then
		local instanceName, _, reportedDifficultyID, _, _, _, _, reportedInstanceID = GetInstanceInfo()
		if not instanceName or not reportedInstanceID or reportedInstanceID <= 0 then return end
		instanceID, difficultyID = reportedInstanceID, reportedDifficultyID
	else
		mapID = GetBestMapForUnit("player")
		if not mapID or mapID <= 0 then return end
		local mapInfo = GetMapInfo(mapID)
		if not mapInfo then return end
		parentMapID = mapInfo.parentMapID
	end

	-- An empty reputation list during login is not an unknown location faction.
	-- World-entry, zoning and reputation events retry without choosing a premature fallback.
	if GetNumFactions() == 0 then return end
	if not instancesAndFactions or not zonesAndFactions or not subZonesAndFactions then self:RefreshFactionData() end

	local bodyguardZone = mapID and self.WoDFollowerZones[mapID] and mapID
	if not bodyguardZone and parentMapID and self.WoDFollowerZones[parentMapID] then bodyguardZone = parentMapID end
	local watchBodyguard = self.isStandard and bodyguardRepID and bodyguardZone and db.watchWoDBodyGuards[bodyguardZone]
	local tabardFactionID = inInstance and instanceType == "party" and self.hasTabards and db.useFactionTabards
	and tabardID and (not db.ignoreExaltedTabards or not tabardStandingStatus)
	and not (self.tabardExemptDungeons and self.tabardExemptDungeons[instanceID]) and tabardID

	-- Tabards win over subzones; an active bodyguard replaces outdoor location data.
	local lookupSubzone = db.watchSubZones and not watchBodyguard and not tabardFactionID
	local subzone = lookupSubzone and GetMinimapZoneText()

	local difficultyFactionID
	if self.isStandard then
		if difficultyID == TORGHAST_DIFFICULTY_ID then
			difficultyFactionID = self.covenantRepID
		elseif difficultyID == DELVES_DIFFICULTY_ID then
			difficultyFactionID = GetDelvesFactionForSeason()
		end
	end

	-- Location data is the base; enabled subzones override it, and eligible tabards win.
	local factionID = tabardFactionID
	or (subzone and (citySubZonesAndFactions[subzone] or subZonesAndFactions[subzone]))
	or (inInstance and (difficultyFactionID or instancesAndFactions[instanceID]))
	or (not inInstance and watchBodyguard and bodyguardRepID)
	or (not inInstance and (zonesAndFactions[mapID] or (parentMapID and zonesAndFactions[parentMapID])))

	-- Try the location first, then the character's preference, the racial fallback, and finally None.
	if WatchFaction(factionID) or WatchFaction(self.db.char.watchedRepID) or WatchFaction(self.racialRepID) then return end
	WatchFaction(0)
end