-- Reputation mappings: numeric keys are UiMap IDs.
local addon = LibStub("AceAddon-3.0"):GetAddon("RepByZone")
-- Retain the runtime guard for clients that do not recognize every TOC game type.
if addon.isMists or addon.isStandard then return end

function addon:ZoneAndFactionList()
	local zonesAndFactions = {}

	-- Classic Era is the base for Era, Forever, TBC, and Wrath.
	zonesAndFactions[1411] = 76 -- Durotar/Orgrimmar
	zonesAndFactions[1454] = 76 -- Orgrimmar/Orgrimmar
	zonesAndFactions[1412] = 81 -- Mulgore/Thunder Bluff
	zonesAndFactions[1456] = 81 -- Thunder Bluff/Thunder Bluff
	zonesAndFactions[1421] = 68 -- Silverpine Forest/Undercity
	zonesAndFactions[1458] = 68 -- Undercity/Undercity
	zonesAndFactions[1420] = 68 -- Tirisfal Glades/Undercity
	zonesAndFactions[1453] = 72 -- Stormwind City/Stormwind
	zonesAndFactions[1429] = 72 -- Elwynn Forest/Stormwind
	zonesAndFactions[1436] = 72 -- Westfall/Stormwind
	zonesAndFactions[1433] = 72 -- Redridge Mountains/Stormwind
	zonesAndFactions[1437] = 47 -- Wetlands/Ironforge
	zonesAndFactions[1419] = 72 -- Blasted Lands/Stormwind
	zonesAndFactions[1426] = 47 -- Dun Morogh/Ironforge
	zonesAndFactions[1432] = 47 -- Loch Modan/Ironforge
	zonesAndFactions[1455] = 47 -- Ironforge/Ironforge
	zonesAndFactions[1457] = 69 -- Darnassus/Darnassus
	zonesAndFactions[1438] = 69 -- Teldrassil/Darnassus
	zonesAndFactions[1439] = 69 -- Darkshore/Darnassus
	zonesAndFactions[1450] = 609 -- Moonglade/Cenarion Circle
	zonesAndFactions[1422] = 529 -- Western Plaguelands/Argent Dawn
	zonesAndFactions[1423] = 529 -- Eastern Plaguelands/Argent Dawn
	zonesAndFactions[1427] = 59 -- Searing Gorge/Thorium Brotherhood
	zonesAndFactions[1446] = 369 -- Tanaris/Gadgetzan
	zonesAndFactions[1451] = 609 -- Silithus/Cenarion Circle
	zonesAndFactions[1452] = 577 -- Winterspring/Everlook
	zonesAndFactions[1425] = self:GetFactionID(471, 530) -- The Hinterlands/Wildhammer Clan or Darkspear Trolls
	zonesAndFactions[1431] = self:GetFactionID(72, 68) -- Duskwood/Stormwind or Undercity
	zonesAndFactions[1440] = self:GetFactionID(69, 76) -- Ashenvale/Darnassus or Orgrimmar
	zonesAndFactions[1444] = self:GetFactionID(69, 81) -- Feralas/Darnassus or Thunder Bluff
	zonesAndFactions[1413] = self:GetFactionID(470, 81) -- The Barrens/Ratchet or Thunder Bluff
	zonesAndFactions[1417] = self:GetFactionID(509, 68) -- Arathi Highlands/The League of Arathor or Undercity
	zonesAndFactions[1424] = self:GetFactionID(72, 68) -- Hillsbrad Foothills/Stormwind/Undercity
	zonesAndFactions[1416] = self:GetFactionID(72, 76) -- Alterac Mountains/Stormwind or Orgrimmar
	zonesAndFactions[1418] = self:GetFactionID(47, 76) -- Badlands/Ironforge or Orgrimmar
	zonesAndFactions[1428] = self:GetFactionID(47, 530) -- Burning Steppes/Ironforge or Darkspear Trolls
	zonesAndFactions[1434] = self:GetFactionID(72, 76) -- Stranglethorn Vale/Stormwind or Orgrimmar
	zonesAndFactions[1435] = self:GetFactionID(72, 76) -- Swamp of Sorrows/Stormwind or Orgrimmar
	zonesAndFactions[1441] = self:GetFactionID(69, 81) -- Thousand Needles/Darnassus or Thunder Bluff
	zonesAndFactions[1442] = self:GetFactionID(69, 81) -- Stonetalon Mountains/Darnassus or Thunder Bluff
	zonesAndFactions[1443] = self:GetFactionID(72, 81) -- Desolace/Stormwind or Thunder Bluff
	zonesAndFactions[1445] = self:GetFactionID(72, 76) -- Dustwallow Marsh/Stormwind or Orgrimmar
	zonesAndFactions[1447] = self:GetFactionID(69, 76) -- Azshara/Darnassus or Orgrimmar
	zonesAndFactions[1448] = self:GetFactionID(69, 68) -- Felwood/Darnassus or Undercity

	-- TBC additions and overrides; nil removes an inherited mapping.
	if self.isTBC or self.isWrath then
		zonesAndFactions[1941] = 911 -- Eversong Woods/Silvermoon City
		zonesAndFactions[1942] = 922 -- Ghostlands/Tranquillien
		zonesAndFactions[1943] = 930 -- Azuremyst Isle/Exodar
		zonesAndFactions[1944] = self:GetFactionID(946, 947) -- Hellfire Peninsula/Honor Hold or Thrallmar
		zonesAndFactions[1946] = 942 -- Zangarmarsh/Cenarion Expedition
		zonesAndFactions[1947] = 930 -- The Exodar/Exodar
		zonesAndFactions[1948] = 1012 -- Shadowmoon Valley/Ashtongue Deathsworn
		zonesAndFactions[1949] = 1038 -- Blade's Edge Mountains/Ogri'la
		zonesAndFactions[1950] = 930 -- Bloodmyst Isle/Exodar
		zonesAndFactions[1951] = self:GetFactionID(978, 941) -- Nagrand/Kurenai or The Mag'har
		zonesAndFactions[1952] = 1011 -- Terokkar Forest/Lower City
		zonesAndFactions[1953] = 933 -- Netherstorm/The Consortium
		zonesAndFactions[1954] = 911 -- Silvermoon City/Silvermoon City
		zonesAndFactions[1955] = 935 -- Shattrath City/The Sha'tar
		zonesAndFactions[1957] = 1077 -- Isle of Quel'Danas/Shattered Sun Offensive
	end

	-- Wrath additions and overrides; nil removes an inherited mapping.
	if self.isWrath then
		zonesAndFactions[114] = self:GetFactionID(1050, 1085) -- Borean Tundra/Valiance Expedition or Warsong Offensive
		zonesAndFactions[115] = 1091 -- Dragonblight/The Wyrmrest Accord
		zonesAndFactions[116] = self:GetFactionID(1050, 1085) -- Grizzly Hills/Valiance Expedition or Warsong Offensive
		zonesAndFactions[117] = self:GetFactionID(1050, 1067) -- Howling Fjord/Valiance Expedition or The Hand of Vengeance
		zonesAndFactions[118] = 1098 -- Icecrown/Knights of the Ebon Blade
		zonesAndFactions[120] = 1119 -- The Storm Peaks/The Sons of Hodir
		zonesAndFactions[121] = 1106 -- Zul'Drak/Argent Crusade
		zonesAndFactions[123] = self:GetFactionID(1050, 1052) -- Wintergrasp/Valiance Expedition or Horde Expedition
		zonesAndFactions[124] = self.racialRepID -- Plaguelands: The Scarlet Enclave (DK starting zone)/racial rep
		zonesAndFactions[125] = 1090 -- Dalaran City/Kirin Tor
		zonesAndFactions[126] = 1090 -- Dalaran City (The Underbelly)/Kirin Tor
		zonesAndFactions[127] = 1090 -- Crystalsong Forest/Kirin Tor
		zonesAndFactions[170] = 1106 -- Hrothgar's Landing/Argent Crusade
	end

	-- Forever currently inherits Era data; expansion-only mappings stay in their own blocks.
	return zonesAndFactions
end