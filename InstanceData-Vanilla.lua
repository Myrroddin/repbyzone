-- Reputation mappings: numeric keys are map IDs returned by GetInstanceInfo, not JournalInstance IDs.
local addon = LibStub("AceAddon-3.0"):GetAddon("RepByZone")
-- Retain the runtime guard for clients that do not recognize every TOC game type.
if addon.isMists or addon.isStandard then return end

function addon:InstancesAndFactionList()
	local instancesAndFactions = {}

	-- Classic Era is the base for Era, Forever, TBC, and Wrath.
	instancesAndFactions[33] = self:GetFactionID(72, 68) -- Shadowfang Keep/Stormwind or Undercity
	instancesAndFactions[34] = 72 -- The Stockades/Stormwind
	instancesAndFactions[36] = 72 -- The Deadmines/Stormwind
	instancesAndFactions[43] = 81 -- Wailing Caverns/Thunder Bluff
	instancesAndFactions[47] = self:GetFactionID(69, 81) -- Razorfen Kraul/Darnassus or Thunderbluff
	instancesAndFactions[48] = 529 -- Blackfathom Depths/Argent Dawn
	instancesAndFactions[70] = self:GetFactionID(47, 530) -- Uldaman/Ironforge or Darkspear Trolls
	instancesAndFactions[90] = 54 -- Gnomeregan/Gnomeregan
	instancesAndFactions[129] = self:GetFactionID(72, 76) -- Razorfen Downs/Stormwind or Orgrimmar
	instancesAndFactions[189] = 529 -- Scarlet Monastery/Argent Dawn
	instancesAndFactions[209] = self:GetFactionID(471, 530) -- Zul'Farrak/Wildhammer Clan or Darkspear Trolls
	instancesAndFactions[229] = self:GetFactionID(72, 76) -- Blackrock Spire/Stormwind or Orgrimmar
	instancesAndFactions[230] = 59 -- Blackrock Depths/Thorium Brotherhood
	instancesAndFactions[289] = 529 -- Scholomance/Argent Dawn
	instancesAndFactions[329] = 529 -- Strathholme/Argent Dawn
	instancesAndFactions[349] = 609 -- Maraudon/Cenarion Circle
	instancesAndFactions[389] = 76 -- Ragefire Chasm/Orgrimmar
	instancesAndFactions[429] = 809 -- Dire Maul/Shen'dralar
	instancesAndFactions[30] = self:GetFactionID(730, 729) -- Alterac Valley/Stormpike Guard or Frostwolf Clan
	instancesAndFactions[489] = self:GetFactionID(890, 889) -- Warsong Gulch/Silverwing Sentinels or Warsong Outriders
	instancesAndFactions[529] = self:GetFactionID(509, 510) -- Arathi Basin/The Leage of Arathor or The Defilers
	instancesAndFactions[249] = self:GetFactionID(72, 76) -- Onyxia's Lair/Stormwind or Orgrimmar
	instancesAndFactions[309] = 270 -- Zul'Gurub/Zandalar Tribe
	instancesAndFactions[409] = 749 -- Molten Core/Hydraxian Waterlords
	instancesAndFactions[469] = self:GetFactionID(72, 76) -- Blackwing Lair/Stormwind or Orgrimmar
	instancesAndFactions[509] = 609 -- Ruins of Ahn'Qiraj/Cenarion Circle
	instancesAndFactions[531] = 910 -- Temple of Ahn'Qiraj/Brood of Nozdormu
	instancesAndFactions[533] = 529 -- Naxxramas/Argent Dawn

	-- TBC additions and overrides; nil removes an inherited mapping.
	if self.isTBC or self.isWrath then
		instancesAndFactions[533] = nil -- Naxxramas/Argent Dawn
		instancesAndFactions[269] = 989 -- The Black Morass/Keepers of Time
		instancesAndFactions[532] = 967 -- Karazhan/The Violet Eye
		instancesAndFactions[534] = 990 -- Hyjal Summit/The Scale of the Sands
		instancesAndFactions[540] = self:GetFactionID(946, 947) -- The Shattered Halls/Honor Hold or Thrallmar
		instancesAndFactions[542] = self:GetFactionID(946, 947) -- The Blood Furnace/Honor Hold or Thrallmar
		instancesAndFactions[543] = self:GetFactionID(946, 947) -- Hellfire Ramparts/Honor Hold or Thrallmar
		instancesAndFactions[544] = self:GetFactionID(946, 947) -- Magtheridon's Lair/Honor Hold or Thrallmar
		instancesAndFactions[545] = 942 -- The Steamvault/Cenarion Expedition
		instancesAndFactions[546] = 942 -- The Underbog/Cenarion Expedition
		instancesAndFactions[547] = 942 -- The Slave Pens/Cenarion Expedition
		instancesAndFactions[548] = 942 -- Serpentshrine Cavern/Cenarion Expedition
		instancesAndFactions[550] = 935 -- Tempest Keep/The Sha'tar
		instancesAndFactions[552] = 935 -- The Arcatraz/The Sha'tar
		instancesAndFactions[553] = 935 -- The Botanica/The Sha'tar
		instancesAndFactions[554] = 935 -- The Mechanar/The Sha'tar
		instancesAndFactions[555] = 1011 -- Shadow Labyrinth/Lower City
		instancesAndFactions[556] = 1011 -- Sethekk Halls/Lower City
		instancesAndFactions[557] = 933 -- Mana-Tombs/The Consortium
		instancesAndFactions[558] = 1011 -- Auchenai Crypts/Lower City
		instancesAndFactions[560] = 989 -- Old Hillsbrad Foothills/Keepers of Time
		instancesAndFactions[564] = 1012 -- Black Temple/Ashtongue Deathsworn
		instancesAndFactions[565] = 1038 -- Gruul's Lair/Ogri'la
		instancesAndFactions[580] = 1077 -- Sunwell Plateau/Shattered Sun Offensive
		instancesAndFactions[585] = 1077 -- Magister's Terrace/Shattered Sun Offensive
	end

	-- Wrath additions and overrides; nil removes an inherited mapping.
	if self.isWrath then
		instancesAndFactions[189] = nil -- Scarlet Monastery/Argent Dawn
		instancesAndFactions[289] = nil -- Scholomance/Argent Dawn
		instancesAndFactions[309] = nil -- Zul'Gurub/Zandalar Tribe
		instancesAndFactions[607] = self:GetFactionID(1050, 1085) -- Strand of the Ancients/Valiance Expedition or Warsong Offensive
		instancesAndFactions[628] = self:GetFactionID(1050, 1085) -- Isle of Conquest/Valiance Expedition or Warsong Offensive
		instancesAndFactions[48] = 1106 -- Blackfathom Depths/Argent Crusade
		instancesAndFactions[329] = 1106 -- Strathholme/Argent Crusade
		instancesAndFactions[1001] = 1106 -- Scarlet Halls/Argent Crusade
		instancesAndFactions[1004] = 1106 -- Scarlet Monastary/Argent Crusade
		instancesAndFactions[1007] = 1106 -- Scholomance/Argent Crusade
		instancesAndFactions[533] = 1106 -- Naxxramas/Argent Crusade
		instancesAndFactions[574] = self:GetFactionID(1050, 1067) -- Utgarde Keep/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[575] = self:GetFactionID(1050, 1067) -- Utgarde Pinnacle/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[576] = 1090 -- The Nexus/Kirin Tor
		instancesAndFactions[578] = 1091 -- The Oculus/The Wyrmrest Accord
		instancesAndFactions[595] = 989 -- The Culling of Stratholme/Keepers of Time
		instancesAndFactions[599] = self:GetFactionID(1050, 1067) -- Halls of Stone/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[600] = self:GetFactionID(1050, 1067) -- Drak'Tharon Keep/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[601] = self:GetFactionID(1050, 1067) -- Azjol-Nerub/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[602] = self:GetFactionID(1050, 1067) -- Halls of Lightning/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[603] = 1119 -- Ulduar/The Sons of Hodir
		instancesAndFactions[604] = self:GetFactionID(1050, 1067) -- Gundrak/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[608] = 1090 -- The Violet Hold/Kirin Tor
		instancesAndFactions[615] = 1091 -- The Obsidian Sanctum/The Wyrmrest Accord
		instancesAndFactions[616] = 1091 -- The Eye of Eternity/The Wyrmrest Accord
		instancesAndFactions[618] = 1374 -- The Ring of Valor/Brawl'gar Arena
		instancesAndFactions[619] = self:GetFactionID(1050, 1067) -- Ahn'kahet: The Old Kingdom/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[624] = self:GetFactionID(1037, 1052) -- Vault of Archavon/Alliance Vanguard or Horde Expedition
		instancesAndFactions[631] = 1156 -- Icecrown Citadel/The Ashen Verdict
		instancesAndFactions[632] = 1156 -- Forge of Souls/The Ashen Verdict
		instancesAndFactions[649] = 1106 -- Trial of the Crusader/Argent Crusade
		instancesAndFactions[650] = 1106 -- Trial of the Champion/Argent Crusade
		instancesAndFactions[658] = 1156 -- Pit of Saron/The Ashen Verdict
		instancesAndFactions[668] = 1156 -- Halls of Reflection/The Ashen Verdict
		instancesAndFactions[724] = 1091 -- The Ruby Sanctum/The Wyrmrest Accord
	end

	-- Forever currently inherits Era data; expansion-only mappings stay in their own blocks.
	return instancesAndFactions
end