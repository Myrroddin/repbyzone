local DISABLE = DISABLE
local ENABLE = ENABLE
local JUST_OR = JUST_OR
local LibStub = LibStub
local pairs = pairs
local addon = LibStub("AceAddon-3.0"):GetAddon("RepByZone")
local L = LibStub("AceLocale-3.0"):GetLocale("RepByZone")
local GetMapInfo = C_Map.GetMapInfo
local options
-- AceDB is initialized after this file loads; GetOptions assigns the stable database object.
local db

local function IsDisabled()
	return not db.profile.enabled
end

local function TabardsDisabled()
	return not addon.hasTabards or IsDisabled()
end

local function BodyguardsDisabled()
	return not addon.isStandard or IsDisabled()
end

-- AceConfig inherits these handlers and supplies the option key in info.
-- Read db.profile on each call because AceDB replaces it when a profile changes.
local function GetProfileOption(info)
	return db.profile[info[#info]]
end

local function SetProfileOption(info, value)
	local key = info[#info]
	if IsDisabled() then return end
	if (key == "useFactionTabards" or key == "ignoreExaltedTabards") and not addon.hasTabards then return end
	db.profile[key] = value
	if key == "watchSubZones" or key == "useFactionTabards" then
		addon:ConfigureEvents()
	end
	-- Populate equipment state only; this setter performs the reputation update once below.
	if key == "useFactionTabards" then addon:GetEquippedTabard(nil, "player") end
	if key ~= "verbose" then addon:SwitchedZones() end
end

function addon:GetOptions()
	if options then return options end
	db = self.db

	-- Resolve names only for clients which can use these zones. Core owns the zone ID list.
	local bodyguardZones = {}
	if self.isStandard then
		for mapID in pairs(self.WoDFollowerZones) do
			local mapInfo = GetMapInfo(mapID)
			if mapInfo then bodyguardZones[mapID] = mapInfo.name end
		end
	end

	options = {
		name = "RepByZone",
		handler = self,
		type = "group",
		childGroups = "tab",
		args = {
			enableDisable = {
				order = 10,
				name = ENABLE .. " " .. JUST_OR .. " " .. DISABLE,
				desc = L["Toggle RepByZone on or off."],
				descStyle = "inline",
				type = "toggle",
				width = "full",
				get = function() return db.profile.enabled end,
				set = function(_, value)
					db.profile.enabled = value
					if value then self:Enable() else self:Disable() end
				end,
			},
			factionStuff = {
				order = 20,
				name = L["Reputation Settings"],
				type = "group",
				disabled = IsDisabled,
				get = GetProfileOption,
				set = SetProfileOption,
				-- Fractions of the available width keep rows aligned when the panel is resized.
				args = {
					watchSubZones = {
						order = 10,
						name = L["Watch Subzones"],
						desc = L["Switch watched faction based on subzones."],
						type = "toggle",
						width = "relative",
						relWidth = 1 / 3,
					},
					verbose = {
						order = 20,
						name = L["Verbose"],
						desc = L["Print to chat when you switch watched faction."],
						type = "toggle",
						width = "relative",
						relWidth = 1 / 3,
					},
					watchOnTaxi = {
						order = 30,
						name = L["Switch on taxi"],
						desc = L["Switch watched faction while you are on a taxi."],
						type = "toggle",
						width = "relative",
						relWidth = 1 / 3,
					},
					useFactionTabards = {
						order = 40,
						name = L["Faction Tabards Reputation"],
						desc = L["Instead of older instance reputation, watch the equipped faction tabard instead."],
						type = "toggle",
						width = "relative",
						relWidth = 0.5,
						hidden = not self.hasTabards,
						disabled = TabardsDisabled,
					},
					ignoreExaltedTabards = {
						order = 50,
						name = L["Ignore Exalted Faction Tabards"],
						desc = L["Stop watching dungeon tabards at Exalted"],
						type = "toggle",
						width = "relative",
						relWidth = 0.5,
						hidden = not self.hasTabards,
						-- A child disabled callback overrides its parent's callback in AceConfig.
						-- Include the addon state as well as the feature dependency here.
						disabled = function() return TabardsDisabled() or not db.profile.useFactionTabards end,
					},
					watchWoDBodyGuards = {
						order = 100,
						name = L["Watch WoD garrison bodyguard faction."],
						desc = L["This prefers the bodyguard reputation over zone or subzone reputations for Warlords of Draenor content."],
						type = "multiselect",
						dialogControl = "Dropdown",
						width = "relative",
						relWidth = 0.5,
						hidden = not self.isStandard,
						disabled = BodyguardsDisabled,
						values = bodyguardZones,
						get = function(_, index) return db.profile.watchWoDBodyGuards[index] end,
						set = function(_, index, value)
							if BodyguardsDisabled() then return end
							db.profile.watchWoDBodyGuards[index] = value
							self:SwitchedZones()
						end,
					},
					defaultRep = {
						order = 110,
						name = L["Default watched faction"],
						desc = L["Defaults to your racial faction per character."],
						type = "select",
						width = "relative",
						relWidth = 0.5,
						values = function() return self:GetAllFactions() end,
						get = function()
							return db.char.watchedRepID == 0 and "0-none" or db.char.watchedRepID
						end,
						set = function(_, value)
							if IsDisabled() then return end
							db.char.watchedRepID = value
							self:SwitchedZones()
						end,
					},
				},
			},
		},
	}
	return options
end