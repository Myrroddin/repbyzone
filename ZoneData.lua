-- Reputation mappings use UiMap IDs returned by C_Map, not instance map IDs.
local LibStub = LibStub
local addon = LibStub("AceAddon-3.0"):GetAddon("RepByZone")

-- Era, Forever, TBC and Wrath use the older maps, including different TBC zone IDs.
local useEraMaps = not (addon.isMists or addon.isStandard)
-- Preserve the published client helpers: these clients default to Horde when neutral.
local useHordeForNeutral = addon.isTBC or addon.isWrath or addon.isStandard
local function GetFactionID(allianceFactionID, hordeFactionID, neutralFactionID)
	return addon:GetFactionID(allianceFactionID, hordeFactionID, neutralFactionID or (useHordeForNeutral and hordeFactionID or nil))
end

function addon:ZoneAndFactionList()
	-- Rebuild racial, covenant and faction-dependent values when Core refreshes its data.
	local zonesAndFactions = {}

	if useEraMaps then
		-- Classic Era is the base for Era, Forever, TBC and Wrath.
		zonesAndFactions[1411]	= 76 -- Durotar/Orgrimmar
		zonesAndFactions[1412]	= 81 -- Mulgore/Thunder Bluff
		zonesAndFactions[1413]	= GetFactionID(470, 81) -- The Barrens/Ratchet or Thunder Bluff
		zonesAndFactions[1416]	= GetFactionID(72, 76) -- Alterac Mountains/Stormwind or Orgrimmar
		zonesAndFactions[1417]	= GetFactionID(509, 68) -- Arathi Highlands/The League of Arathor or Undercity
		zonesAndFactions[1418]	= GetFactionID(47, 76) -- Badlands/Ironforge or Orgrimmar
		zonesAndFactions[1419]	= 72 -- Blasted Lands/Stormwind
		zonesAndFactions[1420]	= 68 -- Tirisfal Glades/Undercity
		zonesAndFactions[1421]	= 68 -- Silverpine Forest/Undercity
		zonesAndFactions[1422]	= 529 -- Western Plaguelands/Argent Dawn
		zonesAndFactions[1423]	= 529 -- Eastern Plaguelands/Argent Dawn
		zonesAndFactions[1424]	= GetFactionID(72, 68) -- Hillsbrad Foothills/Stormwind/Undercity
		zonesAndFactions[1425]	= GetFactionID(471, 530) -- The Hinterlands/Wildhammer Clan or Darkspear Trolls
		zonesAndFactions[1426]	= 47 -- Dun Morogh/Ironforge
		zonesAndFactions[1427]	= 59 -- Searing Gorge/Thorium Brotherhood
		zonesAndFactions[1428]	= GetFactionID(47, 530) -- Burning Steppes/Ironforge or Darkspear Trolls
		zonesAndFactions[1429]	= 72 -- Elwynn Forest/Stormwind
		zonesAndFactions[1431]	= GetFactionID(72, 68) -- Duskwood/Stormwind or Undercity
		zonesAndFactions[1432]	= 47 -- Loch Modan/Ironforge
		zonesAndFactions[1433]	= 72 -- Redridge Mountains/Stormwind
		zonesAndFactions[1434]	= GetFactionID(72, 76) -- Stranglethorn Vale/Stormwind or Orgrimmar
		zonesAndFactions[1435]	= GetFactionID(72, 76) -- Swamp of Sorrows/Stormwind or Orgrimmar
		zonesAndFactions[1436]	= 72 -- Westfall/Stormwind
		zonesAndFactions[1437]	= 47 -- Wetlands/Ironforge
		zonesAndFactions[1438]	= 69 -- Teldrassil/Darnassus
		zonesAndFactions[1439]	= 69 -- Darkshore/Darnassus
		zonesAndFactions[1440]	= GetFactionID(69, 76) -- Ashenvale/Darnassus or Orgrimmar
		zonesAndFactions[1441]	= GetFactionID(69, 81) -- Thousand Needles/Darnassus or Thunder Bluff
		zonesAndFactions[1442]	= GetFactionID(69, 81) -- Stonetalon Mountains/Darnassus or Thunder Bluff
		zonesAndFactions[1443]	= GetFactionID(72, 81) -- Desolace/Stormwind or Thunder Bluff
		zonesAndFactions[1444]	= GetFactionID(69, 81) -- Feralas/Darnassus or Thunder Bluff
		zonesAndFactions[1445]	= GetFactionID(72, 76) -- Dustwallow Marsh/Stormwind or Orgrimmar
		zonesAndFactions[1446]	= 369 -- Tanaris/Gadgetzan
		zonesAndFactions[1447]	= GetFactionID(69, 76) -- Azshara/Darnassus or Orgrimmar
		zonesAndFactions[1448]	= GetFactionID(69, 68) -- Felwood/Darnassus or Undercity
		zonesAndFactions[1450]	= 609 -- Moonglade/Cenarion Circle
		zonesAndFactions[1451]	= 609 -- Silithus/Cenarion Circle
		zonesAndFactions[1452]	= 577 -- Winterspring/Everlook
		zonesAndFactions[1453]	= 72 -- Stormwind City/Stormwind
		zonesAndFactions[1454]	= 76 -- Orgrimmar/Orgrimmar
		zonesAndFactions[1455]	= 47 -- Ironforge/Ironforge
		zonesAndFactions[1456]	= 81 -- Thunder Bluff/Thunder Bluff
		zonesAndFactions[1457]	= 69 -- Darnassus/Darnassus
		zonesAndFactions[1458]	= 68 -- Undercity/Undercity
	else
		-- Mists supplies the modern vanilla maps and their changed reputations.
		zonesAndFactions[1]		= 76 -- Durotar/Orgrimmar
		zonesAndFactions[7]		= 81 -- Mulgore/Thunder Bluff
		zonesAndFactions[10]	= GetFactionID(470, 76) -- Northern Barrens/Ratchet or Orgrimmar
		zonesAndFactions[14]	= GetFactionID(509, 510) -- Arathi Highlands/The League of Arathor or The Defilers
		zonesAndFactions[15]	= GetFactionID(47, 76) -- Badlands/Ironforge or Orgrimmar
		zonesAndFactions[17]	= GetFactionID(72, 76) -- Blasted Lands/Stormwind or Orgrimmar
		zonesAndFactions[18]	= 68 -- Tirisfal Glades/Undercity
		zonesAndFactions[21]	= GetFactionID(1134, 68) -- Silverpine Forest/Gilneas or Undercity
		zonesAndFactions[22]	= 1106 -- Western Plaguelands/Argent Crusade
		zonesAndFactions[23]	= 1106 -- Eastern Plaguelands/Argent Crusade
		zonesAndFactions[25]	= 68 -- Hillsbrad Foothills/Undercity
		zonesAndFactions[26]	= GetFactionID(1174, 530) -- Hinterlands/Wildhammer Clan or Darkspear Trolls
		zonesAndFactions[27]	= 47 -- Dun Morogh/Ironforge
		zonesAndFactions[32]	= 59 -- Searing Gorge/Thorium Brotherhood
		zonesAndFactions[36]	= GetFactionID(72, 76) -- Burning Steppes/Stormwind or Orgrimmar
		zonesAndFactions[37]	= 72 -- Elwynn Forest/Stormwind
		zonesAndFactions[42]	= 967 -- Deadwind Pass/The Violet Eye
		zonesAndFactions[47]	= GetFactionID(72, 68) -- Duskwood/Stormwind or Undercity
		zonesAndFactions[48]	= 47 -- Loch Modan/Ironforge
		zonesAndFactions[49]	= 72 -- Redridge Mountains/Stormwind
		zonesAndFactions[50]	= GetFactionID(72, 76) -- Northern Stranglethorn/Stormwind or Orgrimmar
		zonesAndFactions[51]	= 76 -- Swamp of Sorrows/Orgrimmar
		zonesAndFactions[52]	= 72 -- Westfall/Stormwind
		zonesAndFactions[56]	= 47 -- Wetlands/Ironforge
		zonesAndFactions[57]	= 69 -- Teldrassil/Darnassus
		zonesAndFactions[62]	= 69 -- Darkshore/Darnassus
		zonesAndFactions[63]	= GetFactionID(69, 1085) -- Ashenvale/Darnassus or Warsong Offensive
		zonesAndFactions[64]	= GetFactionID(54, 1133) -- Thousand Needles/Gnomeregan or Bilgewater Cartel
		zonesAndFactions[65]	= GetFactionID(69, 81) -- Stonetalon Mountains/Darnassus or Thunder Bluff
		zonesAndFactions[66]	= 609 -- Desolace/Cenarion Circle
		zonesAndFactions[69]	= GetFactionID(69, 81) -- Feralas/Darnassus or Thunder Bluff
		zonesAndFactions[70]	= GetFactionID(72, 76) -- Dustwallow Marsh/Stormwind or Orgrimmar
		zonesAndFactions[71]	= 369 -- Tanaris/Gadgetzan
		zonesAndFactions[76]	= 1133 -- Azshara/Bilgewater Cartel
		zonesAndFactions[77]	= GetFactionID(69, 1133) -- Felwood/Darnassus or Bilgewater Cartel
		zonesAndFactions[80]	= 609 -- Moonglade/Cenarion Circle
		zonesAndFactions[81]	= 609 -- Silithus/Cenarion Circle
		zonesAndFactions[83]	= 577 -- Winterspring/Everlook
		zonesAndFactions[84]	= 72 -- Stormwind City/Stormwind
		zonesAndFactions[85]	= 76 -- Orgrimmar/Orgrimmar
		zonesAndFactions[87]	= 47 -- Ironforge/Ironforge
		zonesAndFactions[88]	= 81 -- Thunder Bluff/Thunder Bluff
		zonesAndFactions[89]	= 69 -- Darnassus/Darnassus
		zonesAndFactions[self.isMists and 998 or 90]	= 68 -- Undercity/Undercity
	end

	-- Forever retains every Era UiMap ID; apply its new zone mappings after the base.
	if self.isForever then
		zonesAndFactions[2482]	= 2765 -- Mount Hyjal/Guardians of Hyjal (Forever)
		zonesAndFactions[2521]	= GetFactionID(2779, 2778) -- Zephras Isle/High Order or Windshapers
		zonesAndFactions[2548]	= GetFactionID(2826, 2782) -- Riverglades/Brotherhood of the Horse or Bolder'ok Clan
		zonesAndFactions[2652]	= 809 -- Shen'dralas/Shen'dralar
	end

	-- Shared TBC reputations use each branch's published UiMap IDs.
	if self.isTBC or self.isWrath or self.isMists or self.isStandard then
		zonesAndFactions[useEraMaps and 1941 or 94]		= 911 -- Eversong Woods/Silvermoon City
		zonesAndFactions[useEraMaps and 1942 or 95]		= 922 -- Ghostlands/Tranquillien
		zonesAndFactions[useEraMaps and 1943 or 97]		= 930 -- Azuremyst Isle/Exodar
		zonesAndFactions[useEraMaps and 1944 or 100]	= GetFactionID(946, 947) -- Hellfire Peninsula/Honor Hold or Thrallmar
		zonesAndFactions[useEraMaps and 1946 or 102]	= 942 -- Zangarmarsh/Cenarion Expedition
		zonesAndFactions[useEraMaps and 1947 or 103]	= 930 -- The Exodar/Exodar
		zonesAndFactions[useEraMaps and 1948 or 104]	= 1012 -- Shadowmoon Valley/Ashtongue Deathsworn
		zonesAndFactions[useEraMaps and 1949 or 105]	= 1038 -- Blade's Edge Mountains/Ogri'la
		zonesAndFactions[useEraMaps and 1950 or 106]	= 930 -- Bloodmyst Isle/Exodar
		zonesAndFactions[useEraMaps and 1951 or 107]	= GetFactionID(978, 941) -- Nagrand/Kurenai or The Mag'har
		zonesAndFactions[useEraMaps and 1952 or 108]	= 1011 -- Terokkar Forest/Lower City
		zonesAndFactions[useEraMaps and 1953 or 109]	= 933 -- Netherstorm/The Consortium
		zonesAndFactions[useEraMaps and 1954 or 110]	= 911 -- Silvermoon City/Silvermoon City
		zonesAndFactions[useEraMaps and 1955 or 111]	= 935 -- Shattrath City/The Sha'tar
		zonesAndFactions[useEraMaps and 1957 or 122]	= 1077 -- Isle of Quel'Danas/Shattered Sun Offensive
	end

	-- Wrath maps have matching IDs and reputations in both branches.
	if self.isWrath or self.isMists or self.isStandard then
		zonesAndFactions[114]	= GetFactionID(1050, 1085) -- Borean Tundra/Valiance Expedition or Warsong Offensive
		zonesAndFactions[115]	= 1091 -- Dragonblight/The Wyrmrest Accord
		zonesAndFactions[116]	= GetFactionID(1050, 1085) -- Grizzly Hills/Valiance Expedition or Warsong Offensive
		zonesAndFactions[117]	= GetFactionID(1050, 1067) -- Howling Fjord/Valiance Expedition or The Hand of Vengeance
		zonesAndFactions[118]	= 1098 -- Icecrown/Knights of the Ebon Blade
		zonesAndFactions[120]	= 1119 -- The Storm Peaks/The Sons of Hodir
		zonesAndFactions[121]	= 1106 -- Zul'Drak/Argent Crusade
		zonesAndFactions[123]	= GetFactionID(1050, 1052) -- Wintergrasp/Valiance Expedition or Horde Expedition
		zonesAndFactions[124]	= self.racialRepID -- Plaguelands: The Scarlet Enclave (DK starting zone)/racial rep
		zonesAndFactions[125]	= 1090 -- Dalaran City/Kirin Tor
		zonesAndFactions[126]	= 1090 -- Dalaran City (The Underbelly)/Kirin Tor
		zonesAndFactions[127]	= 1090 -- Crystalsong Forest/Kirin Tor
		zonesAndFactions[170]	= 1106 -- Hrothgar's Landing/Argent Crusade
	end

	-- Cataclysm additions and changed zones, shared by Mists Classic and Standard.
	if self.isMists or self.isStandard then
		zonesAndFactions[174]	= 1133 -- The Lost Isles/Bilgewater Cartel
		zonesAndFactions[179]	= 1134 -- Gilneas/Gilneas
		zonesAndFactions[194]	= 1133 -- Kezan/Bilgewater Cartel
		zonesAndFactions[198]	= 1158 -- Mount Hyjal/Guardians of Hyjal
		zonesAndFactions[199]	= GetFactionID(72, 76) -- Southern Barrens/Stormwind or Orgrimmar
		zonesAndFactions[201]	= 1135 -- Kelp'thar Forest/The Earthen Ring
		zonesAndFactions[202]	= 1134 -- Gilneas City/Gilneas
		zonesAndFactions[203]	= 1135 -- Vashj'ir/The Earthen Ring
		zonesAndFactions[204]	= 1135 -- Abyssal Depths/The Earthen Ring
		zonesAndFactions[205]	= 1135 -- Shimmering Expanse/The Earthen Ring
		zonesAndFactions[207]	= 1135 -- Deepholm/The Earthen Ring
		zonesAndFactions[210]	= GetFactionID(72, 76) -- The Cape of Stranglethorn/Stormwind or Orgrimmar
		zonesAndFactions[217]	= GetFactionID(1134, 68) -- Ruins of Gilneas/Gilneas or Undercity
		zonesAndFactions[218]	= 1134 -- Ruins of Gilneas City/Gilneas
		zonesAndFactions[224]	= GetFactionID(72, 76) -- Stranglethorn Vale/Stormwind or Orgrimmar
		zonesAndFactions[241]	= GetFactionID(1174, 1172) -- Twilight Highlands/Wildhammer Clan or Dragonmaw Clan
		zonesAndFactions[244]	= GetFactionID(1177, 1178) -- Tol Barad/Baradin's Wardens or Hellscream's Reach
		zonesAndFactions[245]	= GetFactionID(1177, 1178) -- Tol Barad Peninsula/Baradin's Wardens or Hellscream's Reach
		zonesAndFactions[249]	= 1173 -- Uldum/Ramkahen
		zonesAndFactions[276]	= 1135 -- The Maelstrom/The Earthen Ring
		zonesAndFactions[371]	= GetFactionID(1242, 1228) -- Jade Forest/Pearlfin Jinyu or Forest Hozen
		zonesAndFactions[376]	= 1272 -- Valley of the Four Winds/The Tillers
		zonesAndFactions[378]	= GetFactionID(1353, 1352, 1216) -- The Wandering Isle/Tushui Pandaren or Huojin Pandaren or Shang Xi's Academy
		zonesAndFactions[379]	= 1270 -- Kun-Lai Summit/Shado-Pan
		zonesAndFactions[388]	= 1270 -- Townlong Steppes/Shado-Pan
		zonesAndFactions[390]	= 1269 -- Vale of Eternal Blossoms/Golden Lotus
		zonesAndFactions[407]	= 909 -- Darkmoon Island (outdoor map)/Darkmoon Faire
		zonesAndFactions[418]	= 1302 -- Krasarang Wilds/The Anglers
		zonesAndFactions[422]	= 1337 -- Dread Wastes/The Klaxxi
		zonesAndFactions[425]	= 72 -- Northshire/Stormwind
		zonesAndFactions[433]	= 1359 -- The Veiled Stair/The Black Prince
		zonesAndFactions[504]	= GetFactionID(1387, 1388) -- Isle of Thunder/Kirin Tor Offensive or Sunreaver Onslaught
		zonesAndFactions[507]	= GetFactionID(72, 76) -- Isle of Giants/Stormwind or Orgrimmar
		zonesAndFactions[554]	= 1492 -- Timeless Isle/Emperor Shaohao
	end

	-- Standard adds later expansions and applies replacements after the Mists base.
	if self.isStandard then
		zonesAndFactions[408]	= 909 -- Darkmoon Island (alternate outdoor map)/Darkmoon Faire
		zonesAndFactions[738]	= 1204 -- Firelands/Avengers of Hyjal
		zonesAndFactions[525]	= 1445 -- Frostfire Ridge/Frostwolf Orcs
		zonesAndFactions[534]	= GetFactionID(1847, 1848) -- Tanaan Jungle/Hand of the Prophet or Vol'jin's Headhunters
		zonesAndFactions[535]	= GetFactionID(1731, 1445) -- Talador/Council of Exarchs or Frostwolf Orcs
		zonesAndFactions[539]	= 1731 -- Shadowmoon Valley/Council of Exarchs
		zonesAndFactions[542]	= 1515 -- Spires of Arak/Arakkoa Outcasts
		zonesAndFactions[543]	= GetFactionID(930, 1708) -- Gorgrond/Exodar or Laughing Skull Orcs
		zonesAndFactions[550]	= 1711 -- Nagrand/Steamwheedle Preservation Society
		zonesAndFactions[582]	= 72 -- Lunarfall/Stormwind
		zonesAndFactions[588]	= GetFactionID(1682, 1681) -- Ashran/Wrynn's Vanguard or Vol'jin's Spear
		zonesAndFactions[590]	= 76 -- Frostwall/Orgrimmar
		zonesAndFactions[622]	= GetFactionID(1682, 1681) -- Stormshield/Wrynn's Vanguard or Vol'jin's Spear
		zonesAndFactions[626]	= 349 -- Dalaran: Hall of Shadows (Rogue Class Hall)/Ravenholdt
		zonesAndFactions[627]	= 1090 -- Dalaran City/Kirin Tor
		zonesAndFactions[628]	= 1090 -- Dalaran: The Underbelly/Kirin Tor
		zonesAndFactions[629]	= 1090 -- Dalaran: Aegwynn's Gallery/Kirin Tor
		zonesAndFactions[630]	= 1900 -- Azsuna/Court of Farondis
		zonesAndFactions[634]	= 1948 -- Stormheim/Valarjar
		zonesAndFactions[641]	= 1883 -- Val'sharah/Dreamweavers
		zonesAndFactions[646]	= 2045 -- Broken Shore/Armies of Legionfall
		zonesAndFactions[650]	= 1828 -- Highmountain/Highmountain Tribe
		zonesAndFactions[680]	= 1859 -- Suramar/The Nightfallen
		zonesAndFactions[695]	= 1948 -- Skyhold (Warrior Class Hall)/Valarjar
		zonesAndFactions[702]	= GetFactionID(930, 68) -- Netherlight Temple (Priest Class Hall)/Exodar or Undercity
		zonesAndFactions[709]	= 1341 -- The Wandering Isle (Monk Class Hall)/The August Celestials
		zonesAndFactions[715]	= 609 -- Emerald Dreamway/Cenarion Circle
		zonesAndFactions[717]	= GetFactionID(72, 76) -- Dreadscar Rift (Warlock Class Hall)/Stormwind or Orgrimmar
		zonesAndFactions[726]	= 1135 -- The Maelstrom/The Earthen Ring
		zonesAndFactions[734]	= 1090 -- Hall of the Guardian (Mage Class Hall)/Kirin Tor
		zonesAndFactions[735]	= 1090 -- The Guardian's Library (Mage Class Hall)/Kirin Tor
		zonesAndFactions[739]	= GetFactionID(69, 1828) -- Trueshot Lodge (Hunter Class Hall)/Darnassus or Highmountain Tribe
		zonesAndFactions[747]	= 609 -- The Dreamgrove/Cenarion Circle
		zonesAndFactions[750]	= 1828 -- Thunder Totem/Highmountain Tribe
		zonesAndFactions[790]	= 1894 -- Eye of Azshara/The Wardens
		zonesAndFactions[830]	= 2170 -- Krokuun/Argussian Reach
		zonesAndFactions[862]	= GetFactionID(2159, 2103) -- Zuldazar/7th Legion or Zandalari Empire
		zonesAndFactions[863]	= GetFactionID(2159, 2156) -- Nazmir/7th Legion or Talanji's Expedition
		zonesAndFactions[864]	= GetFactionID(2159, 2158) -- Vol'dun/7th Legion or Voldunai
		zonesAndFactions[882]	= 2170 -- Eredath (formerly Mac'Aree)/Argussian Reach
		zonesAndFactions[895]	= GetFactionID(2160, 2157) -- Tiragarde Sound/Proudmoore Admiralty or The Honorbound
		zonesAndFactions[896]	= GetFactionID(2161, 2157) -- Drustvar/Order of Embers or The Honorbound
		zonesAndFactions[942]	= GetFactionID(2162, 2157) -- Stormsong Valley/Storm's Wake or The Honorbound
		zonesAndFactions[1161]	= GetFactionID(2160, 2157) -- Boralus/Proudmoore Admiralty or The Honorbound
		zonesAndFactions[1165]	= GetFactionID(2159, 2103) -- Dazar'alor/7th Legion or Zandalari Empire
		zonesAndFactions[1355]	= GetFactionID(2400, 2373) -- Nazjatar/Waveblade Ankoan or The Unshackled
		zonesAndFactions[1462]	= 2391 -- Mechagon Island/Rustbolt Resistance
		zonesAndFactions[1525]	= 2413 -- Revendreth/Court of Harvesters
		zonesAndFactions[1527]	= 2417 -- Uldum/Uldum Accord
		zonesAndFactions[1530]	= 2415 -- Vale of Eternal Blossoms/Rajani
		zonesAndFactions[1533]	= 2407 -- Bastion/The Ascended
		zonesAndFactions[1536]	= 2410 -- Maldraxxus/The Undying Army
		zonesAndFactions[1543]	= 2432 -- The Maw/Ve'nari
		zonesAndFactions[1565]	= 2465 -- Ardenweald/The Wild Hunt
		zonesAndFactions[1570]	= 2415 -- Vale of Eternal Blossoms/Rajani
		zonesAndFactions[1571]	= 2417 -- Uldum/Uldum Accord
		zonesAndFactions[1573]	= 2391 -- Mechagon City/Rustbolt Resistance
		zonesAndFactions[1574]	= 2391 -- Mechagon City/Rustbolt Resistance
		zonesAndFactions[1648]	= 2432 -- The Maw/Ve'nari
		zonesAndFactions[1670]	= self.covenantRepID -- Oribos: Ring of Fates/Covenant
		zonesAndFactions[1671]	= self.covenantRepID -- Oribos: Ring of Transference/Covenant
		zonesAndFactions[1672]	= self.covenantRepID -- Oribos: The Broker's Den/Covenant
		zonesAndFactions[1673]	= self.covenantRepID -- Oribos: The Crucible/Covenant
		zonesAndFactions[1701]	= 2465 -- Heart of the Forest/The Wild Hunt
		zonesAndFactions[1702]	= 2465 -- Heart of the Forest/The Wild Hunt
		zonesAndFactions[1703]	= 2465 -- Heart of the Forest/The Wild Hunt
		zonesAndFactions[1707]	= 2407 -- Elysian Hold/The Ascended
		zonesAndFactions[1708]	= 2407 -- Sanctum of Binding/The Ascended
		zonesAndFactions[1960]	= 2432 -- The Maw/Ve'nari
		zonesAndFactions[1961]	= 2470 -- Korthia/Death's Advance
		zonesAndFactions[1970]	= 2478 -- Zereth Mortis/The Enlightened
		zonesAndFactions[1971]	= 1948 -- Skyhold/Valarjar
		zonesAndFactions[2022]	= 2507 -- The Waking Shores/Dragonscale Expedition
		zonesAndFactions[2023]	= 2503 -- Ohn'ahran Plains/Maruuk Centaur
		zonesAndFactions[2024]	= 2511 -- The Azure Span/Iskaara Tuskarr
		zonesAndFactions[2025]	= 2510 -- Thaldraszus/Valdrakken Accord
		zonesAndFactions[2107]	= GetFactionID(2524, 2523) -- The Forbidden Reach/Obsidian Warders or Dark Talons
		zonesAndFactions[2112]	= 2510 -- Valdrakken/Valdrakken Accord
		zonesAndFactions[2118]	= GetFactionID(2524, 2523) -- The Forbidden Reach/Obsidian Warders or Dark Talons
		zonesAndFactions[2133]	= 2564 -- Zaralek Cavern/Loamm Niffen
		zonesAndFactions[2151]	= GetFactionID(2524, 2523) -- The Forbidden Reach/Obsidian Warders or Dark Talons
		zonesAndFactions[2200]	= 2574 -- Emerald Dream/Dream Wardens
		zonesAndFactions[2214]	= 2594 -- The Ringing Deeps/The Assembly of the Deeps
		zonesAndFactions[2215]	= 2570 -- Hallowfall/Hallowfall Arathi
		zonesAndFactions[2239]	= 2574 -- Amirdrassil/Dream Wardens
		zonesAndFactions[2248]	= 2590 -- Isle of Dorn/Council of Dornogal
		zonesAndFactions[2255]	= 2600 -- Azj-Kahet/The Severed Threads
		zonesAndFactions[2339]	= 2590 -- Dornogal/ Council of Dornogal
		zonesAndFactions[2346]	= 2653 -- Undermine/The Cartels of Undermine
		zonesAndFactions[2369]	= 2570 -- Siren Isle/Hallowfall Arathi
		zonesAndFactions[2371]	= 2658 -- K'aresh/The K'aresh Trust
		zonesAndFactions[2372]	= GetFactionID(509, 510) -- Arathi Highlands/The League of Arathor or The Defilers
		zonesAndFactions[2393]	= 2710 -- Silvermoon City/Silvermoon Court
		zonesAndFactions[2395]	= 2710 -- Eversong Woods/Silvermoon Court
		zonesAndFactions[2405]	= 2699 -- Voidstorm/The Singularity
		zonesAndFactions[2413]	= 2704 -- Harandar/Hara'ti
		zonesAndFactions[2424]	= 2710 -- Isle of Quel'Danas/Silvermoon Court
		zonesAndFactions[2437]	= 2696 -- Zul'Aman/Amani Tribe
		zonesAndFactions[2444]	= 2770 -- Slayer's Rise/Slayer's Duellum
		zonesAndFactions[2472]	= 2658 -- Tazavesh/The K'aresh Trust
		zonesAndFactions[2509]	= 2772 -- Vaults of Atal'Utek/Zul'jarra's Forces
		zonesAndFactions[2512]	= 2772 -- The Coiled Isle/Zul'jarra's Forces
	end

	return zonesAndFactions
end