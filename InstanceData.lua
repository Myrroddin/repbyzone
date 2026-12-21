-- Instance IDs are the eighth return value of GetInstanceInfo, not JournalInstance IDs.
local LibStub = LibStub
local addon = LibStub("AceAddon-3.0"):GetAddon("RepByZone")

-- Preserve the repository helpers' Horde default for neutral characters on these clients.
local useHordeForNeutral = addon.isTBC or addon.isWrath or addon.isStandard
local function GetFactionID(allianceFactionID, hordeFactionID)
	return addon:GetFactionID(allianceFactionID, hordeFactionID, useHordeForNeutral and hordeFactionID or nil)
end

function addon:InstancesAndFactionList()
	-- Rebuild faction-, race-, and covenant-dependent values when Core requests fresh data.
	local instancesAndFactions = {}
		instancesAndFactions[369]	= 72 -- Deeprun Tram/Stormwind

	-- Classic Era is the base; later blocks apply client-specific additions and replacements.
	instancesAndFactions[30]	= GetFactionID(730, 729) -- Alterac Valley/Stormpike Guard or Frostwolf Clan
	instancesAndFactions[33]	= GetFactionID(72, 68) -- Shadowfang Keep/Stormwind or Undercity
	instancesAndFactions[34]	= 72 -- The Stockades/Stormwind
	instancesAndFactions[36]	= 72 -- The Deadmines/Stormwind
	instancesAndFactions[43]	= 81 -- Wailing Caverns/Thunder Bluff
	instancesAndFactions[47]	= GetFactionID(69, 81) -- Razorfen Kraul/Darnassus or Thunderbluff
	instancesAndFactions[48]	= 69 -- Blackfathom Depths/Darnassus
	instancesAndFactions[70]	= GetFactionID(47, 530) -- Uldaman/Ironforge or Darkspear Trolls
	instancesAndFactions[90]	= 54 -- Gnomeregan/Gnomeregan
	instancesAndFactions[129]	= GetFactionID(72, 76) -- Razorfen Downs/Stormwind or Orgrimmar
	instancesAndFactions[189]	= 529 -- Scarlet Monastery/Argent Dawn
	instancesAndFactions[209]	= GetFactionID(471, 530) -- Zul'Farrak/Wildhammer Clan or Darkspear Trolls
	instancesAndFactions[229]	= GetFactionID(72, 76) -- Blackrock Spire/Stormwind or Orgrimmar
	instancesAndFactions[230]	= 59 -- Blackrock Depths/Thorium Brotherhood
	instancesAndFactions[249]	= GetFactionID(72, 76) -- Onyxia's Lair/Stormwind or Orgrimmar
	instancesAndFactions[289]	= 529 -- Scholomance/Argent Dawn
	instancesAndFactions[309]	= 270 -- Zul'Gurub/Zandalar Tribe
	instancesAndFactions[329]	= 529 -- Stratholme/Argent Dawn
	instancesAndFactions[349]	= 609 -- Maraudon/Cenarion Circle
	instancesAndFactions[389]	= 76 -- Ragefire Chasm/Orgrimmar
	instancesAndFactions[409]	= 749 -- Molten Core/Hydraxian Waterlords
	instancesAndFactions[429]	= 809 -- Dire Maul/Shen'dralar
	instancesAndFactions[469]	= GetFactionID(72, 76) -- Blackwing Lair/Stormwind or Orgrimmar
	instancesAndFactions[489]	= GetFactionID(890, 889) -- Warsong Gulch/Silverwing Sentinels or Warsong Outriders
	instancesAndFactions[509]	= 609 -- Ruins of Ahn'Qiraj/Cenarion Circle
	instancesAndFactions[529]	= GetFactionID(509, 510) -- Arathi Basin/The League of Arathor or The Defilers
	instancesAndFactions[531]	= 910 -- Temple of Ahn'Qiraj/Brood of Nozdormu
	instancesAndFactions[533]	= 529 -- Naxxramas/Argent Dawn

	-- WoW Forever.
	if self.isForever then
		-- These Era raids are not currently available in Forever; other clients retain their mappings.
		instancesAndFactions[309]	= nil -- Zul'Gurub
		instancesAndFactions[409]	= nil -- Molten Core
		instancesAndFactions[469]	= nil -- Blackwing Lair
		instancesAndFactions[509]	= nil -- Ruins of Ahn'Qiraj
		instancesAndFactions[531]	= nil -- Temple of Ahn'Qiraj
		instancesAndFactions[533]	= nil -- Naxxramas

		instancesAndFactions[2959]	= 2740 -- City of Dalaran/Kirin Tor (Forever)
		instancesAndFactions[2970]	= GetFactionID(72, 530) -- The Drowned City/Stormwind or Darkspear Trolls
		instancesAndFactions[2974]	= 576 -- Blackmaw Hold/Timbermaw Hold
		instancesAndFactions[2981]	= 2765 -- Hyjal Summit/Guardians of Hyjal
		instancesAndFactions[2994]	= GetFactionID(72, 76) -- Alcaz Prison/Stormwind or Orgrimmar
		-- Use the capital factions for Excavation Site rather than its mixed quest reputations.
		instancesAndFactions[2997]	= GetFactionID(2799, 2798) -- Darkspear Islands/Theramore Expeditionary Force or Darkspear Raiders
		instancesAndFactions[2998]	= GetFactionID(72, 76) -- Excavation Site: Wetlands/Stormwind or Orgrimmar
		instancesAndFactions[2999]	= GetFactionID(72, 68) -- Ruins of Lordaeron/Stormwind or Undercity
		instancesAndFactions[3001]	= GetFactionID(47, 68) -- Shaper's Terrace/Ironforge or Undercity
		instancesAndFactions[3039]	= 2826 -- Krol'dok Stronghold/Brotherhood of the Horse
		instancesAndFactions[3052]	= 2819 -- The Barrow Deeps/The Watchers
		instancesAndFactions[3065]	= 47 -- The Hall of Thanes/Ironforge
	end

	-- The Burning Crusade.
	if self.isTBC or self.isWrath or self.isMists or self.isStandard then
		instancesAndFactions[568]	= GetFactionID(72, 911) -- Zul'Aman/Stormwind or Silvermoon City
		instancesAndFactions[269]	= 989 -- The Black Morass/Keepers of Time
		instancesAndFactions[532]	= 967 -- Karazhan/The Violet Eye
		instancesAndFactions[534]	= 990 -- Hyjal Summit/The Scale of the Sands
		instancesAndFactions[540]	= GetFactionID(946, 947) -- The Shattered Halls/Honor Hold or Thrallmar
		instancesAndFactions[542]	= GetFactionID(946, 947) -- The Blood Furnace/Honor Hold or Thrallmar
		instancesAndFactions[543]	= GetFactionID(946, 947) -- Hellfire Ramparts/Honor Hold or Thrallmar
		instancesAndFactions[544]	= GetFactionID(946, 947) -- Magtheridon's Lair/Honor Hold or Thrallmar
		instancesAndFactions[545]	= 942 -- The Steamvault/Cenarion Expedition
		instancesAndFactions[546]	= 942 -- The Underbog/Cenarion Expedition
		instancesAndFactions[547]	= 942 -- The Slave Pens/Cenarion Expedition
		instancesAndFactions[548]	= 942 -- Serpentshrine Cavern/Cenarion Expedition
		instancesAndFactions[550]	= 935 -- Tempest Keep/The Sha'tar
		instancesAndFactions[552]	= 935 -- The Arcatraz/The Sha'tar
		instancesAndFactions[553]	= 935 -- The Botanica/The Sha'tar
		instancesAndFactions[554]	= 935 -- The Mechanar/The Sha'tar
		instancesAndFactions[555]	= 1011 -- Shadow Labyrinth/Lower City
		instancesAndFactions[556]	= 1011 -- Sethekk Halls/Lower City
		instancesAndFactions[557]	= 933 -- Mana-Tombs/The Consortium
		instancesAndFactions[558]	= 1011 -- Auchenai Crypts/Lower City
		instancesAndFactions[560]	= 989 -- Old Hillsbrad Foothills/Keepers of Time
		instancesAndFactions[564]	= 1012 -- Black Temple/Ashtongue Deathsworn
		instancesAndFactions[565]	= 1038 -- Gruul's Lair/Ogri'la
		instancesAndFactions[580]	= 1077 -- Sunwell Plateau/Shattered Sun Offensive
		instancesAndFactions[585]	= 1077 -- Magister's Terrace/Shattered Sun Offensive
	end

	-- Wrath of the Lich King.
	if self.isWrath or self.isMists or self.isStandard then
		instancesAndFactions[617]	= 1090 -- Dalaran Arena/Kirin Tor
		instancesAndFactions[189] 	= 1106 -- Scarlet Monastery/Argent Crusade
		instancesAndFactions[289]	= 1106 -- Scholomance/Argent Crusade
		instancesAndFactions[329]	= 1106 -- Stratholme/Argent Crusade
		instancesAndFactions[533]	= 1106 -- Naxxramas/Argent Crusade
		instancesAndFactions[574]	= GetFactionID(1050, 1067) -- Utgarde Keep/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[575]	= GetFactionID(1050, 1067) -- Utgarde Pinnacle/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[576]	= 1090 -- The Nexus/Kirin Tor
		instancesAndFactions[578]	= 1091 -- The Oculus/The Wyrmrest Accord
		instancesAndFactions[595]	= 989 -- The Culling of Stratholme/Keepers of Time
		instancesAndFactions[599]	= GetFactionID(1050, 1067) -- Halls of Stone/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[600]	= GetFactionID(1050, 1067) -- Drak'Tharon Keep/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[601]	= GetFactionID(1050, 1067) -- Azjol-Nerub/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[602]	= GetFactionID(1050, 1067) -- Halls of Lightning/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[603]	= 1119 -- Ulduar/The Sons of Hodir
		instancesAndFactions[604]	= GetFactionID(1050, 1067) -- Gundrak/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[607]	= GetFactionID(1050, 1085) -- Strand of the Ancients/Valiance Expedition or Warsong Offensive
		instancesAndFactions[608]	= 1090 -- The Violet Hold/Kirin Tor
		instancesAndFactions[615]	= 1091 -- The Obsidian Sanctum/The Wyrmrest Accord
		instancesAndFactions[616]	= 1091 -- The Eye of Eternity/The Wyrmrest Accord
		instancesAndFactions[618]	= 76 -- The Ring of Valor/Orgrimmar
		instancesAndFactions[619]	= GetFactionID(1050, 1067) -- Ahn'kahet: The Old Kingdom/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[624]	= GetFactionID(1037, 1052) -- Vault of Archavon/Alliance Vanguard or Horde Expedition
		instancesAndFactions[628]	= GetFactionID(1050, 1085) -- Isle of Conquest/Valiance Expedition or Warsong Offensive
		instancesAndFactions[631]	= 1156 -- Icecrown Citadel/The Ashen Verdict
		instancesAndFactions[632]	= 1156 -- Forge of Souls/The Ashen Verdict
		instancesAndFactions[649]	= 1106 -- Trial of the Crusader/Argent Crusade
		instancesAndFactions[650]	= 1106 -- Trial of the Champion/Argent Crusade
		instancesAndFactions[658]	= 1156 -- Pit of Saron/The Ashen Verdict
		instancesAndFactions[668]	= 1156 -- Halls of Reflection/The Ashen Verdict
		instancesAndFactions[724]	= 1091 -- The Ruby Sanctum/The Wyrmrest Accord
	end

	-- Mists Classic and Standard.
	if self.isMists or self.isStandard then
		instancesAndFactions[618]	= nil -- The Ring of Valor arena was retired in patch 5.1; Brawl'gar Arena uses map 1043.
		instancesAndFactions[727]	= GetFactionID(72, 1133) -- Silvershard Mines/Stormwind or Bilgewater Cartel
		instancesAndFactions[1043]	= 1374 -- Brawl'gar Arena/Brawl'gar Arena
		instancesAndFactions[1001]	= 1106 -- Scarlet Halls/Argent Crusade
		instancesAndFactions[1004]	= 1106 -- Scarlet Monastery/Argent Crusade
		instancesAndFactions[1007]	= 1106 -- Scholomance/Argent Crusade
		instancesAndFactions[309]	= nil -- Removed: Zul'Gurub/Zandalar Tribe
		instancesAndFactions[33]	= GetFactionID(1134, 68) -- Shadowfang Keep/Gilneas or Undercity
		instancesAndFactions[209]	= GetFactionID(1174, 530) -- Zul'Farrak/Wildhammer Clan or Darkspear Trolls
		instancesAndFactions[429]	= 69 -- Dire Maul/Darnassus
		instancesAndFactions[643]	= 1135 -- Throne of the Tides/The Earthen Ring
		instancesAndFactions[644]	= self.isStandard and 2164 or 1173 -- Halls of Origination/Champions of Azeroth (Standard) or Ramkahen (Mists)
		instancesAndFactions[645]	= 1158 -- Blackrock Caverns/Guardians of Hyjal
		instancesAndFactions[657]	= 1173 -- The Vortex Pinnacle/Ramkahen
		instancesAndFactions[669]	= 1158 -- Blackwing Descent/Guardians of Hyjal
		instancesAndFactions[670]	= GetFactionID(1174, 1172) -- Grim Batol/Wildhammer Clan or Dragonmaw Clan
		instancesAndFactions[671]	= GetFactionID(1174, 1172) -- The Bastion of Twilight/Wildhammer Clan or Dragonmaw Clan
		instancesAndFactions[720]	= 1204 -- Firelands/Avengers of Hyjal
		instancesAndFactions[725]	= 1135 -- The Stonecore/The Earthen Ring
		instancesAndFactions[726]	= GetFactionID(1174, 1172) -- Twin Peaks/Wildhammer Clan or Dragonmaw Clan
		instancesAndFactions[732]	= GetFactionID(1177, 1178) -- Tol Barad/Baradin's Wardens or Hellscream's Reach
		instancesAndFactions[754]	= 1173 -- Throne of the Four Winds/Ramkahen
		instancesAndFactions[755]	= 1173 -- Lost City of the Tol'vir/Ramkahen
		instancesAndFactions[757]	= GetFactionID(1177, 1178) -- Baradin Hold/Baradin's Wardens or Hellscream's Reach
		instancesAndFactions[761]	= GetFactionID(1134, 68) -- The Battle for Gilneas/Gilneas or Undercity
		instancesAndFactions[859]	= GetFactionID(72, 76) -- Zul'Gurub/Stormwind or Orgrimmar
		instancesAndFactions[938]	= 910 -- End Time/Brood of Nozdormu
		instancesAndFactions[939]	= 989 -- Well of Eternity/Keepers of Time
		instancesAndFactions[940]	= 1091 -- Hour of Twilight/The Wyrmrest Accord
		instancesAndFactions[959]	= 1270 -- Shado-Pan Monastery/Shado-Pan
		instancesAndFactions[960]	= 1341 -- Temple of the Jade Serpent/The August Celestials
		instancesAndFactions[961]	= 1272 -- Stormstout Brewery/The Tillers
		instancesAndFactions[962]	= 1270 -- Gate of the Setting Sun/Shado-Pan
		instancesAndFactions[967]	= 1091 -- Dragon Soul/The Wyrmrest Accord
		instancesAndFactions[974]	= 909 -- Darkmoon Island/Darkmoon Faire
		instancesAndFactions[994]	= 1341 -- Mogu'shan Palace/The August Celestials
		instancesAndFactions[996]	= 1492 -- Terrace of Endless Spring/Emperor Shaohao
		instancesAndFactions[998]	= GetFactionID(1353, 1352) -- Temple of Kotmogu/Tushui Pandaren or Huojin Pandaren
		instancesAndFactions[1005]	= GetFactionID(1353, 1352) -- A Brewing Storm/Tushui Pandaren or Huojin Pandaren
		instancesAndFactions[1008]	= 1341 -- Mogu'shan Vault/The August Celestials
		instancesAndFactions[1009]	= 1337 -- Heart of Fear/The Klaxxi
		instancesAndFactions[1011]	= 1341 -- Siege of Niuzao Temple/The August Celestials
		instancesAndFactions[1024]	= GetFactionID(1353, 1352) -- Greenstone Village/Tushui Pandaren or Huojin Pandaren
		instancesAndFactions[1030]	= 1270 -- Crypt of Forgotten Kings/Shado-Pan
		instancesAndFactions[1031]	= 1341 -- Arena of Annihilation/The August Celestials
		instancesAndFactions[1048]	= 1302 -- Unga Ingoo/The Anglers
		instancesAndFactions[1050]	= 1337 -- Assault on Zan'vess/The Klaxxi
		instancesAndFactions[1051]	= GetFactionID(1353, 1352) -- Brewmoon Festival/Tushui Pandaren or Huojin Pandaren
		instancesAndFactions[1095]	= 1345 -- Dagger in the Dark (Alliance)/The Lorewalkers
		instancesAndFactions[1098]	= 1270 -- Throne of Thunder/Shado-Pan
		instancesAndFactions[1102]	= 1375 -- Domination Point (Horde)/Dominance Offensive
		instancesAndFactions[1103]	= 1376 -- Lion's Landing/Operation: Shieldwall
		instancesAndFactions[1104]	= 1345 -- A Little Patience (Horde)/The Lorewalkers
		instancesAndFactions[1105]	= GetFactionID(1353, 1352) -- Deepwind Gorge/Tushui Pandaren or Huojin Pandaren
		instancesAndFactions[1112]	= 1012 -- Pursuing the Black Harvest (Warlock)/Ashtongue Deathsworn
		instancesAndFactions[1113]	= 909 -- Transport: Darkmoon Carousel/Darkmoon Faire
		instancesAndFactions[1126]	= GetFactionID(1387, 1388) -- Isle of Thunder progression scenarios/Kirin Tor Offensive or Sunreaver Onslaught
		instancesAndFactions[1130]	= GetFactionID(47, self.isStandard and 2103 or nil) -- Blood in the Snow/Ironforge or Zandalari Empire (Standard only; otherwise use the normal fallback)
		instancesAndFactions[1131]	= 76 -- The Secrets of Ragefire/Orgrimmar
		instancesAndFactions[1136]	= GetFactionID(72, 76) -- Siege of Orgrimmar/Stormwind or Orgrimmar
		instancesAndFactions[1148]	= self.racialRepID -- Proving Grounds/racial rep
		-- Stromgarde Keep (1155) was a development experiment, not the released Arathi warfront.
	end

	-- Standard: later expansions and changes to older instances.
	if self.isStandard then
		instancesAndFactions[2245]	= GetFactionID(1353, 1352) -- Deepwind Gorge/Tushui Pandaren or Huojin Pandaren
		instancesAndFactions[1175]	= 1711 -- Bloodmaul Slag Mines/Steamwheedle Preservation Society
		instancesAndFactions[1176]	= GetFactionID(1731, 1445) -- Shadowmoon Burial Grounds/Council of Exarchs or Frostwolf Orcs
		instancesAndFactions[1182]	= GetFactionID(1710, 1708) -- Auchindoun/Sha'tari Defense or Laughing Skull Orcs
		instancesAndFactions[1191]	= GetFactionID(1682, 1681) -- Ashran/Wrynn's Vanguard or Vol'jin's Spear
		instancesAndFactions[1195]	= GetFactionID(1731, 1445) -- Iron Docks/Council of Exarchs or Frostwolf Orcs
		instancesAndFactions[1205]	= GetFactionID(72, 76) -- Blackrock Foundry/Stormwind or Orgrimmar
		instancesAndFactions[1208]	= GetFactionID(1731, 1445) -- Grimrail Depot/Council of Exarchs or Frostwolf Orcs
		instancesAndFactions[1209]	= 1515 -- Skyreach/Arakkoa Outcasts
		instancesAndFactions[1228]	= GetFactionID(72, 76) -- Highmaul/Stormwind or Orgrimmar
		instancesAndFactions[1279]	= GetFactionID(1710, 1708) -- The Everbloom/Sha'tari Defense or Laughing Skull Orcs
		instancesAndFactions[1358]	= 1711 -- Upper Blackrock Spire/Steamwheedle Preservation Society
		instancesAndFactions[1448]	= GetFactionID(72, 76) -- Hellfire Citadel/Stormwind or Orgrimmar
		instancesAndFactions[1456]	= 1894 -- Eye of Azshara/The Wardens
		instancesAndFactions[1458]	= 1828 -- Neltharion's Lair/Highmountain Tribe
		instancesAndFactions[1466]	= 1883 -- Darkheart Thicket/Dreamweavers
		instancesAndFactions[1477]	= 1948 -- Halls of Valor/Valarjar
		instancesAndFactions[1492]	= 1948 -- Maw of Souls/Valarjar
		instancesAndFactions[1493]	= 1894 -- Vault of the Wardens/The Wardens
		instancesAndFactions[1501]	= 1883 -- Black Rook Hold/Dreamweavers
		instancesAndFactions[1516]	= 1859 -- The Arcway/The Nightfallen
		instancesAndFactions[1519]	= GetFactionID(69, 911) -- The Fel Hammer (Demon Hunter Class Hall)/Darnassus or Silvermoon City
		instancesAndFactions[1520]	= 1883 -- The Emerald Nightmare/Dreamweavers
		instancesAndFactions[1522]	= GetFactionID(72, 76) -- Dreadscar Rift (Warlock scenario)/Stormwind or Orgrimmar
		instancesAndFactions[1530]	= 1859 -- The Nighthold/The Nightfallen
		instancesAndFactions[1544]	= 1090 -- Assault on Violet Hold/Kirin Tor
		instancesAndFactions[1571]	= 1859 -- Court of Stars/The Nightfallen
		instancesAndFactions[1592]	= 2704 -- Sporefall/Hara'ti
		instancesAndFactions[1594]	= 1133 -- The MOTHERLODE!!/Bilgewater Cartel
		instancesAndFactions[1648]	= 1948 -- Trial of Valor/Valarjar
		instancesAndFactions[1651]	= 967 -- Return to Karazhan/The Violet Eye
		instancesAndFactions[1676]	= 2045 -- Tomb of Sargeras/Armies of Legionfall
		instancesAndFactions[1677]	= 2045 -- Cathedral of Eternal Night/Armies of Legionfall
		instancesAndFactions[1681]	= GetFactionID(509, 510) -- Arathi Basin (Winter)/The League of Arathor or The Defilers
		instancesAndFactions[1712]	= 2165 -- Antorus, The Burning Throne/Army of the Light
		instancesAndFactions[1753]	= 2170 -- The Seat of the Triumvirate/Argussian Reach
		instancesAndFactions[1754]	= 2160 -- Freehold/Proudmoore Admiralty
		instancesAndFactions[1762]	= 2103 -- King's Rest/Zandalari Empire
		instancesAndFactions[1763]	= 2103 -- Atal'Dazar/Zandalari Empire
		instancesAndFactions[1771]	= 2160 -- Tol Dagor/Proudmoore Admiralty
		instancesAndFactions[1803]	= GetFactionID(2160, 2157) -- Seething Shore/Proudmoore Admiralty or The Honorbound
		-- Active faction-specific warfronts replace the unused Stromgarde prototype (1804).
		instancesAndFactions[1876]	= GetFactionID(509, 510) -- The Battle for Stromgarde (Horde map)/The League of Arathor or The Defilers
		instancesAndFactions[1943]	= instancesAndFactions[1876] -- The Battle for Stromgarde (Alliance map)/same faction associations
		instancesAndFactions[1813]	= GetFactionID(69, 76) -- Un'gol Ruins/Darnassus or Orgrimmar
		instancesAndFactions[1814]	= GetFactionID(1134, 68) -- Havenswood/Gilneas or Undercity
		instancesAndFactions[1822]	= GetFactionID(2160, 2103) -- Siege of Boralus/Proudmoore Admiralty or Zandalari Empire
		instancesAndFactions[1841]	= 2103 -- The Underrot/Zandalari Empire
		instancesAndFactions[1861]	= 2164 -- Uldir/Champions of Azeroth
		instancesAndFactions[1862]	= 2161 -- Waycrest Manor/Order of Embers
		instancesAndFactions[1864]	= 2162 -- Shrine of the Storm/Storm's Wake
		instancesAndFactions[1877]	= 2158 -- Temple of Sethraliss/Voldunai
		instancesAndFactions[1882]	= 942 -- Verdant Wilds/Cenarion Expedition
		instancesAndFactions[1883]	= GetFactionID(69, 530) -- Whispering Reef/Darnassus or Darkspear Trolls
		instancesAndFactions[1892]	= 87 -- Rotting Mire/Bloodsail Buccaneers
		instancesAndFactions[1893]	= 1106 -- Dread Chain/Argent Crusade
		instancesAndFactions[1897]	= GetFactionID(1173, 2103) -- Molten Cay/Ramkahen or Zandalari Empire
		instancesAndFactions[1898]	= GetFactionID(1050, 1067) -- Skittering Hollow/Valiance Expedition or The Hand of Vengeance
		instancesAndFactions[1907]	= GetFactionID(1353, 1352) -- Snowblossom Village/Tushui Pandaren or Huojin Pandaren
		instancesAndFactions[1955]	= GetFactionID(2160, 2103) -- Uncharted Island/Proudmoore Admiralty or Zandalari Empire
		instancesAndFactions[1879]	= GetFactionID(1073, 1064) -- Jorundall/The Kalu'ak or The Taunka
		instancesAndFactions[2070]	= GetFactionID(2160, 2103) -- Battle of Dazara'lor/Proudmoore Admiralty or Zandalari Empire
		instancesAndFactions[2096]	= 2162 -- Crucible of Storms/Storm's Wake
		instancesAndFactions[2097]	= 2391 -- Operation: Mechagon/Rustbolt Resistance
		instancesAndFactions[2105]	= 69 -- Warfront: Darkshore (Alliance)/Darnassus
		instancesAndFactions[2106]	= GetFactionID(890, 889) -- Warsong Gulch/Silverwing Sentinels or Warsong Outriders
		instancesAndFactions[2107]	= GetFactionID(509, 510) -- Arathi Basin/The League of Arathor or The Defilers
		instancesAndFactions[2111]	= 68 -- Warfront: Darkshore (Horde)/Undercity
		instancesAndFactions[2118]	= GetFactionID(1037, 1052) -- Battle for Wintergrasp/Alliance Vanguard or Horde Expedition
		instancesAndFactions[2124]	= GetFactionID(2160, 76) -- Crestfall/Proudmoore Admiralty or Orgrimmar
		instancesAndFactions[2147]	= 1098 -- Icecrown Citadel (8.1)/Knights of the Ebon Blade
		instancesAndFactions[2164]	= GetFactionID(2400, 2373) -- The Eternal Palace/Waveblade Ankoan or The Unshackled
		instancesAndFactions[2177]	= GetFactionID(509, 510) -- Arathi Basin (Comp Stomp)/The League of Arathor or The Defilers
		instancesAndFactions[2209]	= 2574 -- Emerald Dream (Heart of Azeroth scenario)/Dream Wardens
		instancesAndFactions[2212]	= 76 -- Horrific Vision of Orgrimmar/Orgrimmar
		instancesAndFactions[2213]	= 72 -- Horrific Vision of Stormwind/Stormwind
		instancesAndFactions[2214]	= 1135 -- The Maelstrom - Heart of Azeroth/The Earthen Ring
		instancesAndFactions[2217]	= 2164 -- Ny'alotha: The Waking City/Champions of Azeroth
		instancesAndFactions[2268]	= 2391 -- Mechagon City/Rustbolt Resistance
		instancesAndFactions[2278]	= 2413 -- Revendreth scenario/Court of Harvesters
		instancesAndFactions[2284]	= 2413 -- Sanguine Depths/Court of Harvesters
		instancesAndFactions[2285]	= 2407 -- Spires of Ascension/The Ascended
		instancesAndFactions[2286]	= 2407 -- The Necrotic Wake/The Ascended
		instancesAndFactions[2287]	= 2439 -- Halls of Atonement/The Avowed
		instancesAndFactions[2289]	= 2410 -- Plaguefall/The Undying Army
		instancesAndFactions[2290]	= 2465 -- Mists of Tirna Scithe/The Wild Hunt
		instancesAndFactions[2291]	= 2465 -- De Other Side/The Wild Hunt
		-- Map 2292 was an unused Arathi PvP warfront development map; no current mapping applies.
		instancesAndFactions[2293]	= 2410 -- Theater of Pain/The Undying Army
		instancesAndFactions[2296]	= 2413 -- Castle Nathria/Court of Harvesters
		instancesAndFactions[2303]	= 2465 -- Ardenweald scenario/The Wild Hunt
		instancesAndFactions[2362]	= 2410 -- Maldraxxus covenant finale/The Undying Army
		instancesAndFactions[2371]	= 2465 -- Ardenweald covenant finale/The Wild Hunt
		instancesAndFactions[2441]	= 2432 -- Tazavesh, The Veiled Market/Ve'nari
		instancesAndFactions[2450]	= self.covenantRepID -- Sanctum of Domination/Covenant
		instancesAndFactions[2451]	= 2507 -- Uldaman: Legacy of Tyr/Dragonscale Expedition
		instancesAndFactions[2464]	= 2465 -- Battle of Ardenweald/The Wild Hunt
		instancesAndFactions[2481]	= 2478 -- Sepulcher of the First Ones/The Enlightened
		instancesAndFactions[2515]	= 2511 -- The Azure Vault/Iskaara Tuskarr
		instancesAndFactions[2516]	= 2520 -- The Nokhud Offensive/Clan Nokhud
		instancesAndFactions[2519]	= 2510 -- Neltharus/Valdrakken Accord
		instancesAndFactions[2520]	= 2511 -- Brackenhide Hollow/Iskaara Tuskarr
		instancesAndFactions[2521]	= 2510 -- Ruby Life Pools/Valdrakken Accord
		instancesAndFactions[2522]	= 2507 -- Vault of the Incarnates/Dragonscale Expedition
		instancesAndFactions[2526]	= 2510 -- Algeth'ar Academy/Valdrakken Accord
		instancesAndFactions[2527]	= 2510 -- Halls of Infusion/Valdrakken Accord
		instancesAndFactions[2549]	= 2574 -- Amirdrassil, the Dream's Hope/Dream Wardens
		instancesAndFactions[2556]	= 1883 -- Scenario: Emerald Dreamway/Dreamweavers
		instancesAndFactions[2569]	= 2564 -- Aberrus, the Shadowed Crucible/Loamm Niffen
		instancesAndFactions[2579]	= 989 -- Dawn of the Infinite/Keepers of Time
		instancesAndFactions[2648]	= 2594 -- The Rookery/The Assembly of the Deeps
		instancesAndFactions[2649]	= 2570 -- Priory of the Sacred Flame/Hallowfall Arathi
		instancesAndFactions[2651]	= 2594 -- Darkflame Cleft/The Assembly of the Deeps
		instancesAndFactions[2652]	= 2594 -- The Stonevault/The Assembly of the Deeps
		instancesAndFactions[2656]	= GetFactionID(2590, 2594) -- Deephaul Ravine/Council of Dornogal or The Assembly of the Deeps
		instancesAndFactions[2657]	= 2600 -- Nerub-ar Palace/The Severed Threads
		instancesAndFactions[2660]	= 2600 -- Ara-Kara, City of Echoes/The Severed Threads
		instancesAndFactions[2661]	= 2590 -- Cinderbrew Meadery/Council of Dornogal
		instancesAndFactions[2662]	= 2570 -- The Dawnbreaker/Hallowfall Arathi
		instancesAndFactions[2669]	= 2658 -- City of Threads/The K'aresh Trust
		instancesAndFactions[2710]	= 2594 -- Awakening the Machine/The Assembly of the Deeps
		instancesAndFactions[2769]	= 2653 -- Liberation of Undermine/Cartels of Undermine
		instancesAndFactions[2773]	= 2653 -- Operation: Floodgate/The Cartels of Undermine
		-- Keep the original dungeon's thematic reputation for its anniversary raid version.
		instancesAndFactions[2792]	= 59 -- Blackrock Depths (anniversary raid)/Thorium Brotherhood
		instancesAndFactions[2805]	= 2710 -- Windrunner Spire/Silvermoon Court
		instancesAndFactions[2810]	= 2658 -- Manaforge Omega/The K'aresh Trust
		instancesAndFactions[2811]	= 2710 -- Magisters' Terrace/Silvermoon Court
		instancesAndFactions[2813]	= 2714 -- Murder Row/Shades of the Row
		instancesAndFactions[2825]	= 2696 -- Den of Nalorakk/Amani Tribe
		-- Revisited visions retain the original visions' city-reputation associations.
		instancesAndFactions[2827]	= 72 -- Horrific Vision of Stormwind (revisited)/Stormwind
		instancesAndFactions[2828]	= 76 -- Horrific Vision of Orgrimmar (revisited)/Orgrimmar
		instancesAndFactions[2830]	= 2658 -- Eco-Dome Al'Dani/The K'aresh Trust
		instancesAndFactions[2859]	= 2704 -- The Blinding Vale/Hara'ti
		instancesAndFactions[2874]	= 2696 -- Maisara Caverns/Amani Tribe
		instancesAndFactions[2912]	= 2699 -- The Voidspire/The Singularity
		instancesAndFactions[2913]	= 2710 -- March on Quel'Danas/Silvermoon Court
		instancesAndFactions[2915]	= 2699 -- Nexus-Point Xenas/The Singularity
		instancesAndFactions[2923]	= 2770 -- Voidscar Arena/Slayer's Duellum
		instancesAndFactions[2939]	= 2770 -- The Dreamrift/Slayer's Duellum
		instancesAndFactions[2987]	= 2772 -- The Tidebound Grotto/Zul'jarra's Forces
		instancesAndFactions[2993]	= 2696 -- Altar of Fangs/Amani Tribe
		instancesAndFactions[3004]	= 2696 -- The Venomous Abyss/Amani Tribe
		instancesAndFactions[3095]	= 2772 -- The Unbinding of Kith'ix/Zul'jarra's Forces
	end

	return instancesAndFactions
end

-- Standard dungeons which do not award faction-tabard reputation.
if addon.isStandard then
	addon.tabardExemptDungeons = {
		---------- Shadowlands ----------
		[2284] = true, -- Sanguine Depths
		[2285] = true, -- Spires of Ascension
		[2286] = true, -- The Necrotic Wake
		[2287] = true, -- Halls of Atonement
		[2289] = true, -- Plaguefall
		[2290] = true, -- Mists of Tirna Scithe
		[2291] = true, -- De Other Side
		[2293] = true, -- Theater of Pain
		[2441] = true, -- Tazavesh, The Veiled Market

		---------- Dragonflight ----------
		[2451] = true, -- Uldaman: Legacy of Tyr
		[2515] = true, -- The Azure Vault
		[2516] = true, -- The Nokhud Offensive
		[2520] = true, -- Brackenhide Hollow
		[2521] = true, -- Ruby Life Pools
		[2526] = true, -- Algeth'ar Academy
		[2527] = true, -- Halls of Infusion
		[2579] = true, -- Dawn of the Infinite

		---------- TWW ----------
		[2648] = true, -- The Rookery
		[2649] = true, -- Priory of the Sacred Flame
		[2651] = true, -- Darkflame Cleft
		[2652] = true, -- The Stonevault
		[2660] = true, -- Ara-Kara, City of Echoes
		[2661] = true, -- Cinderbrew Meadery
		[2662] = true, -- The Dawnbreaker
		[2669] = true, -- City of Threads
		[2773] = true, -- Operation: Floodgate
		[2830] = true, -- Eco-Dome Al'Dani

		---------- Midnight ----------
		[2805] = true, -- Windrunner Spire
		[2811] = true, -- Magisters' Terrace
		[2813] = true, -- Murder Row
		[2825] = true, -- Den of Nalorakk
		[2859] = true, -- The Blinding Vale
		[2874] = true, -- Maisara Caverns
		[2915] = true, -- Nexus-Point Xenas
		[2923] = true, -- Voidscar Arena
		[2993] = true, -- Altar of Fangs
	}
end