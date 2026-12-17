-- Reputation mappings: numeric keys are area IDs; localize only after client overrides.
local addon = LibStub("AceAddon-3.0"):GetAddon("RepByZone")
-- Retain the runtime guard for clients that do not recognize every TOC game type.
if addon.isMists or addon.isStandard then return end


-- Different area IDs can share a localized name. Preserve the release's overwrite order,
-- including conditional nil values, after applying the numeric inheritance overrides.
local areaOrder
if addon.isWrath then
	areaOrder = {
		35, 36, 43, 91, 100, 133, 150, 152, 193, 196, 197, 199, 201, 202, 250, 279,
		280, 288, 297, 299, 313, 315, 317, 320, 321, 324, 327, 328, 330, 350, 359, 367,
		368, 385, 392, 393, 439, 484, 501, 517, 596, 603, 604, 606, 608, 609, 657, 702,
		721, 813, 880, 881, 896, 978, 1016, 1025, 1057, 1216, 1220, 1446, 1658, 1677, 1678, 1679,
		1680, 1741, 1757, 1758, 1759, 1761, 1762, 1769, 1778, 1837, 1857, 1858, 1941, 2079, 2097, 2157,
		2177, 2240, 2241, 2242, 2243, 2244, 2246, 2248, 2253, 2257, 2276, 2300, 2379, 2404, 2406, 2407,
		2408, 2539, 2597, 2617, 2738, 2839, 2897, 3137, 3197, 3319, 3426, 3427, 3486, 4010, 3482, 3514,
		3530, 3547, 3552, 3554, 3555, 3569, 3573, 3590, 3591, 3598, 3623, 3673, 3628, 3630, 3631, 3644,
		3645, 3646, 3647, 3649, 3652, 3674, 3679, 3680, 3681, 3683, 3684, 3690, 3691, 3718, 3719, 3744,
		3745, 3754, 3758, 3759, 3766, 3778, 3769, 3771, 3772, 3784, 3785, 3792, 3801, 3806, 3808, 3816,
		3828, 3839, 3842, 3864, 3896, 3898, 3899, 3901, 3902, 3918, 3936, 3937, 3938, 3951, 3952, 3958,
		3965, 3966, 3964, 3973, 3974, 3975, 3976, 3977, 3978, 5554, 5555, 5556, 3987, 3988, 3990, 3996,
		3997, 3999, 4018, 4023, 4024, 4033, 4037, 4040, 4041, 4097, 4099, 4113, 4120, 4121, 4151, 4152,
		4155, 4158, 4165, 4169, 4170, 4171, 4172, 4177, 4178, 4186, 4188, 4189, 4190, 4191, 4211, 4224,
		4226, 4227, 4233, 4234, 4243, 4246, 4256, 4261, 4281, 4284, 4286, 4287, 4288, 4291, 4292, 4297,
		4303, 4306, 4308, 4312, 4369, 4342, 4392, 4429, 4418, 4428, 4441, 4442, 4458, 4459, 4479, 4485,
		4487, 4501, 4502, 4503, 4504, 4505, 4506, 4507, 4511, 4512, 4516, 4522, 4536, 4541, 4558, 4559,
		4580, 4593, 4616, 4646, 4658, 4666, 4667, 4669, 4670, 4671, 4672, 4673, 4674, 4676, 4677, 4740,
		4760,
	}
elseif addon.isTBC then
	areaOrder = {
		19, 35, 36, 91, 100, 122, 125, 128, 133, 150, 193, 196, 197, 250, 280, 288,
		297, 299, 311, 313, 314, 315, 317, 320, 321, 327, 328, 350, 359, 367, 368, 385,
		392, 393, 439, 477, 484, 596, 604, 606, 702, 813, 880, 881, 896, 978, 1016, 1025,
		1057, 1216, 1446, 1658, 1677, 1679, 1680, 1678, 1739, 1741, 1761, 1762, 1837, 1857, 1858, 1977,
		2097, 2157, 2240, 2241, 2243, 2244, 2246, 2257, 2276, 2405, 2406, 2407, 2408, 2597, 2617, 2897,
		3197, 3357, 3456, 3486, 3482, 3514, 3530, 3547, 3552, 3554, 3555, 3569, 3573, 3590, 3591, 3598,
		3623, 3673, 3628, 3630, 3631, 3644, 3645, 3646, 3647, 3649, 3652, 3674, 3679, 3680, 3681, 3683,
		3684, 3690, 3691, 3718, 3719, 3744, 3745, 3754, 3758, 3759, 3766, 3769, 3771, 3772, 3784, 3785,
		3792, 3801, 3806, 3808, 3816, 3828, 3839, 3842, 3864, 3896, 3898, 3899, 3901, 3902, 3918, 3936,
		3937, 3938, 3951, 3952, 3958, 3965, 3966, 3964, 3973, 3974, 3975, 3976, 3977, 3978,
	}
else
	areaOrder = {
		19, 35, 36, 91, 100, 122, 125, 128, 133, 150, 193, 196, 197, 250, 280, 288,
		297, 299, 311, 313, 314, 315, 317, 320, 321, 327, 328, 350, 359, 367, 368, 385,
		392, 393, 439, 477, 484, 596, 604, 606, 702, 813, 880, 881, 896, 978, 1016, 1025,
		1057, 1216, 1446, 1658, 1677, 1679, 1680, 1678, 1739, 1741, 1761, 1762, 1837, 1857, 1858, 1977,
		2097, 2157, 2240, 2241, 2243, 2244, 2246, 2257, 2276, 2405, 2406, 2407, 2408, 2597, 2617, 2897,
		3197, 3357, 3456, 3486,
	}
end

function addon:SubZonesAndFactionsList()
	local subZonesAndFactions = {}

	-- Classic Era is the base for Era, Forever, TBC, and Wrath.
	subZonesAndFactions[19] = 270 -- Zul'Gurub/Zandalar Tribe
	subZonesAndFactions[35] = 21 -- Booty Bay/Booty Bay
	subZonesAndFactions[36] = self:GetFactionID(730, 729) -- Alterac Mountains/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[91] = 54 -- Tower of Azora/Gnomeregan Exiles
	subZonesAndFactions[100] = 47 -- Nesingwary's Expedition/Ironforge
	subZonesAndFactions[122] = 270 -- Zuuldaia Ruins/Zandalar Tribe
	subZonesAndFactions[125] = 270 -- Kal'ai Ruins/Zandalar Tribe
	subZonesAndFactions[128] = 270 -- Ziata'jai Ruins/Zandalar Tribe
	subZonesAndFactions[133] = 54 -- Gnomeregan/Gnomeregan Exiles
	subZonesAndFactions[150] = 72 -- Menethil Harbor/Stormwind
	subZonesAndFactions[193] = self:GetFactionID(72, 68) -- Ruins of Andorhal/Stormwind or Undercity
	subZonesAndFactions[196] = 72 -- Uthor's Tomb/Stormwind
	subZonesAndFactions[197] = 72 -- Sorrow Hill/Stormwind
	subZonesAndFactions[250] = 59 -- Ruins of Thaurissan/Thorium Brotherhood
	subZonesAndFactions[280] = 349 -- Strahnbrad/Ravenholdt
	subZonesAndFactions[288] = 72 -- Azurelode Mine/Stormwind
	subZonesAndFactions[297] = 81 -- Jaguero Isle/Thunder Bluff
	subZonesAndFactions[299] = 72 -- Menethil Bay/Stormwind
	subZonesAndFactions[311] = 270 -- Ruins of Aboraz/Zandalar Tribe
	subZonesAndFactions[313] = 349 -- Northfold Manor/Ravenholdt
	subZonesAndFactions[314] = self:GetFactionID(72, 68) -- Go'Shek Farm/Stormwind or Undercity
	subZonesAndFactions[315] = 72 -- Dabyrie's Farmstead/Stormwind
	subZonesAndFactions[317] = self:GetFactionID(471, 530) -- Witherbark Village/Wildhammer Clan or Darkspear Trolls
	subZonesAndFactions[320] = 72 -- Refuge Pointe/Stormwind
	subZonesAndFactions[321] = 68 -- Hammerfall/Undercity
	subZonesAndFactions[327] = 21 -- Faldir's Cove/Booty Bay
	subZonesAndFactions[328] = 21 -- The Drowned Reef/Booty Bay
	subZonesAndFactions[350] = 69 -- Quel'Danil Lodge/Darnassus
	subZonesAndFactions[359] = self:GetFactionID(47, 81) -- Bael Modan/Ironforge or Thunder Bluff
	subZonesAndFactions[367] = 530 -- Sen'jen Village/Darkspear Trolls
	subZonesAndFactions[368] = 530 -- Echo Isles/Darkspear Trolls
	subZonesAndFactions[385] = 72 -- Northwatch Hold/Stormwind
	subZonesAndFactions[392] = 470 -- Ratchet/Ratchet
	subZonesAndFactions[393] = 530 -- Darkspear Strand/Darkspear Trolls
	subZonesAndFactions[439] = self:GetFactionID(54, 76) -- The Shimmering Flats/Gnomeregan Exiles or Orgrimmar
	subZonesAndFactions[477] = 270 -- Ruins of Jubuwal/Zandalar Tribe
	subZonesAndFactions[484] = self:GetFactionID(69, 81) -- Freewind Post/Darnassus or Thunder Bluff
	subZonesAndFactions[596] = 470 -- Kodo Graveyard/Ratchet
	subZonesAndFactions[604] = 93 -- Magram Village/Magram Clan Centaur
	subZonesAndFactions[606] = 92 -- Gelkis Village/Gelkis Clan Centaur
	subZonesAndFactions[702] = 69 -- Rut'theran Village/Darnassus
	subZonesAndFactions[813] = 529 -- The Bulwark/Argent Dawn
	subZonesAndFactions[880] = 471 -- Thandol Span (Arathi Highlands)/Wildhammer Clan
	subZonesAndFactions[881] = 47 -- Thandol Span (Wetlands)/Ironforge
	subZonesAndFactions[896] = self:GetFactionID(730, 729) -- Purgation Isle/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[978] = self:GetFactionID(471, 530) -- Zul'Farrak/Wildhammer Clan or Darkspear Trolls
	subZonesAndFactions[1016] = 69 -- Direforge Hill/Darnassus
	subZonesAndFactions[1025] = 69 -- The Green Belt/Darnassus
	subZonesAndFactions[1057] = self:GetFactionID(47, 68) -- Thoradin's Wall (Hillsbrad Foothills)/Ironforge or Undercity
	subZonesAndFactions[1216] = 579 -- Timbermaw Hold/Timbermaw Hold
	subZonesAndFactions[1446] = 59 -- Thorium Point/Thorium Brotherhood
	subZonesAndFactions[1658] = 609 -- Cenarion Enclave/Cenarion Circle
	subZonesAndFactions[1677] = self:GetFactionID(730, 729) -- Gavin's Naze/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[1679] = self:GetFactionID(730, 729) -- Corrahn's Dagger/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[1680] = self:GetFactionID(730, 729) -- The Headland/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[1678] = 72 -- Sofera's Naze/Stormwind
	subZonesAndFactions[1739] = 87 -- Bloodsail Compound/Bloodsail Buccaneers
	subZonesAndFactions[1741] = 87 -- Gurubashi Arena/Bloodsail Buccaneers
	subZonesAndFactions[1761] = 579 -- Deadwood Village/Timbermaw Hold
	subZonesAndFactions[1762] = 579 -- Felpaw Village/Timbermaw Hold
	subZonesAndFactions[1837] = self:GetFactionID(471, 530) -- Witherbark Caverns/Wildhammer Clan or Darkspear Trolls
	subZonesAndFactions[1857] = self:GetFactionID(47, 68) -- Thoradin's Wall (Arathi Highlands)/Ironforge or Undercity
	subZonesAndFactions[1858] = self:GetFactionID(471, 530) -- Boulder'gor/Wildhammer Clan or Darkspear Trolls
	subZonesAndFactions[1977] = 309 -- Zul'Gurub/Zandalar Tribe
	subZonesAndFactions[2097] = self:GetFactionID(69, 81) -- Darkcloud Pinnacle/Darnassus or Thunder Bluff
	subZonesAndFactions[2157] = self:GetFactionID(47, 81) -- Bael'dun Keep/Ironforge or Thunder Bluff
	subZonesAndFactions[2240] = 21 -- Mirage Raceway/Booty Bay
	subZonesAndFactions[2241] = 589 -- Frostsaber Rock/Wintersaber Trainers
	subZonesAndFactions[2243] = 579 -- Timbermaw Post/Timbermaw Hold
	subZonesAndFactions[2244] = 579 -- Winterfall Village/Timbermaw Hold
	subZonesAndFactions[2246] = 579 -- Frostfire Hot Springs/Timbermaw Hold
	subZonesAndFactions[2257] = 72 -- Deeprun Tram/Stormwind
	subZonesAndFactions[2276] = 69 -- Quel'Lithien Lodge/Darnassus
	subZonesAndFactions[2405] = 529 -- Ethel Rethor/Argent Dawn
	subZonesAndFactions[2406] = 69 -- Ranazjar Isle/Darnassus
	subZonesAndFactions[2407] = 470 -- Kormek's Hut/Ratchet
	subZonesAndFactions[2408] = 530 -- Shadowprey Village/Darkspear Trolls
	subZonesAndFactions[2597] = self:GetFactionID(730, 729) -- Alterac Valley/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[2617] = 470 -- Scrabblescrew's Camp/Ratchet
	subZonesAndFactions[2897] = 530 -- Zoram'gar Outpost/Darkspear Trolls
	subZonesAndFactions[3197] = 72 -- Chillwind Camp/Stormwind
	subZonesAndFactions[3357] = 270 -- Yojamba Isle/Zandalar Tribe
	subZonesAndFactions[3456] = 529 -- Naxxramas/Argent Dawn
	subZonesAndFactions[3486] = 349 -- Ravenholdt Manor/Ravenholdt

	-- TBC additions and overrides; nil removes an inherited mapping.
	if self.isTBC or self.isWrath then
		subZonesAndFactions[3482] = 922 -- The Dead Scar (Eversong Woods)/Tranquillien
		subZonesAndFactions[3514] = 922 -- The Dead Scar (Ghostlands)/Tranquillien
		subZonesAndFactions[3530] = self:GetFactionID(930, 911) -- Shadow Ridge/Exodar or Silvermoon City
		subZonesAndFactions[3547] = 1077 -- Throne of Kil'jaeden/Shattered Sun Offensive
		subZonesAndFactions[3552] = 978 -- Temple of Telhamat/Kurenai
		subZonesAndFactions[3554] = 911 -- Falcon Watch/Silvermoon City
		subZonesAndFactions[3555] = 941 -- Mag'har Post/The Mag'har
		subZonesAndFactions[3569] = 69 -- Tides' Hollow/Darnassus
		subZonesAndFactions[3573] = 72 -- Odesyus' Landing/Stormwind
		subZonesAndFactions[3590] = 69 -- Wrathscale Lair/Darnassus
		subZonesAndFactions[3591] = 69 -- Ruins of Loreth'Aran/Darnassus
		subZonesAndFactions[3598] = 69 -- Wyrmscar Island/Darnassus
		subZonesAndFactions[3623] = 933 -- Aeris Landing/The Consortium
		subZonesAndFactions[3673] = 47 -- Nesingwary Safari/Ironforge
		subZonesAndFactions[3628] = self:GetFactionID(930, 911) -- Halaa/Exodar or Silvermoon City
		subZonesAndFactions[3630] = 933 -- Oshu'gun/The Consortium
		subZonesAndFactions[3631] = 933 -- Spirit Fields/The Consortium
		subZonesAndFactions[3644] = 930 -- Telredor/Exodar
		subZonesAndFactions[3645] = 530 -- Zabra'jin/Darkspear Trolls
		subZonesAndFactions[3646] = 970 -- Quagg Ridge/Sporeggar
		subZonesAndFactions[3647] = 970 -- The Spawning Glen/Sporeggar
		subZonesAndFactions[3649] = 970 -- Sporeggar/Sporeggar
		subZonesAndFactions[3652] = 970 -- Funggor Cavern/Sporeggar
		subZonesAndFactions[3674] = 942 -- Cenarion Thicket/Cenarion Expedition
		subZonesAndFactions[3679] = 1031 -- Skettis/Sha'tari Skyguard
		subZonesAndFactions[3680] = 1031 -- Blackwind Valley/Sha'tari Skyguard
		subZonesAndFactions[3681] = 934 -- Firewing Point/The Scryers
		subZonesAndFactions[3683] = 941 -- Stonebreaker Hold/The Mag'har
		subZonesAndFactions[3684] = 69 -- Allerian Stronghold/Darnassus
		subZonesAndFactions[3690] = 1031 -- Blackwind Lake/Sha'tari Skyguard
		subZonesAndFactions[3691] = 1031 -- Lake Ere'Noru/Sha'tari Skyguard
		subZonesAndFactions[3718] = 530 -- Swamprat Post/Darkspear Trolls
		subZonesAndFactions[3719] = 941 -- Bleeding Hollow Ruins/The Mag'har
		subZonesAndFactions[3744] = 76 -- Shadowmoon Village/Orgrimmar
		subZonesAndFactions[3745] = 471 -- Wildhammer Stronghold/Wildhammer Clan
		subZonesAndFactions[3754] = 932 -- Altar of Sha'tar/The Aldor
		subZonesAndFactions[3758] = 1015 -- Netherwing Fields/Netherwing
		subZonesAndFactions[3759] = 1015 -- Netherwing Ledge/Netherwing
		subZonesAndFactions[3766] = 978 -- Orebor Harborage/Kurenai
		subZonesAndFactions[3769] = 941 -- Thunderlord Stronghold/The Mag'har
		subZonesAndFactions[3771] = 69 -- The Living Grove/Darnassus
		subZonesAndFactions[3772] = 69 -- Sylvanaar/Darnassus
		subZonesAndFactions[3784] = 1031 -- Forge Camp: Terror/Sha'tari Skyguard
		subZonesAndFactions[3785] = 1031 -- Forge Camp: Wrath/Sha'tari Skyguard
		subZonesAndFactions[3792] = 933 -- Mana-Tombs/The Consortium
		subZonesAndFactions[3801] = 941 -- Mag'har Grounds/The Mag'har
		subZonesAndFactions[3806] = 911 -- Supply Caravan/Silvermoon City
		subZonesAndFactions[3808] = 942 -- Cenarion Post/Cenarion Expedition
		subZonesAndFactions[3816] = 21 -- Zeppelin Crash/Booty Bay
		subZonesAndFactions[3828] = 942 -- Ruuan Weald/Cenarion Expedition
		subZonesAndFactions[3839] = 1011 -- Abandoned Armory/Lower City
		subZonesAndFactions[3842] = 935 -- Tempest Keep (Netherstorm)/The Sha'tar
		subZonesAndFactions[3864] = 1031 -- Bash'ir Landing/Sha'tari Skyguard
		subZonesAndFactions[3896] = 932 -- Aldor Rise/The Aldor
		subZonesAndFactions[3898] = 934 -- Scryer's Tier/The Scryers
		subZonesAndFactions[3899] = 1011 -- Lower City/Lower City
		subZonesAndFactions[3901] = 69 -- Allerian Post/Darnassus
		subZonesAndFactions[3902] = 941 -- Stonebreaker Camp/The Mag'har
		subZonesAndFactions[3918] = 54 -- Toshley's Station/Gnomeregan
		subZonesAndFactions[3936] = 471 -- Deathforge Tower/Wildhammer Clan
		subZonesAndFactions[3937] = 76 -- Slag Watch/Orgrimmar
		subZonesAndFactions[3938] = 934 -- Sanctum of the Stars/The Scryers
		subZonesAndFactions[3951] = 942 -- Evergrove/Cenarion Expedition
		subZonesAndFactions[3952] = 942 -- Wyrmskull Bridge/Cenarion Expedition
		subZonesAndFactions[3958] = 1031 -- Sha'tari Base Camp/Sha'tari Skyguard
		subZonesAndFactions[3965] = 1015 -- Netherwing Mines/Netherwing
		subZonesAndFactions[3966] = 1015 -- Dragonmaw Base Camp/Netherwing
		subZonesAndFactions[3964] = 1031 -- Skyguard Outpost/Sha'tari Skyguard
		subZonesAndFactions[3973] = 1031 -- Blackwind Landing/Sha'tari Skyguard
		subZonesAndFactions[3974] = 1031 -- Veil Harr'ik/Sha'tari Skyguard
		subZonesAndFactions[3975] = 1031 -- Terokk's Rest/Sha'tari Skyguard
		subZonesAndFactions[3976] = 1031 -- Veil Ala'rak/Sha'tari Skyguard
		subZonesAndFactions[3977] = 1031 -- Upper Veil Shil'ak/Sha'tari Skyguard
		subZonesAndFactions[3978] = 1031 -- Lower Veil Shil'ak/Sha'tari Skyguard
	end

	-- Wrath additions and overrides; nil removes an inherited mapping.
	if self.isWrath then
		subZonesAndFactions[19] = nil -- Zul'Gurub/Zandalar Tribe
		subZonesAndFactions[122] = nil -- Zuuldaia Ruins/Zandalar Tribe
		subZonesAndFactions[125] = nil -- Kal'ai Ruins/Zandalar Tribe
		subZonesAndFactions[128] = nil -- Ziata'jai Ruins/Zandalar Tribe
		subZonesAndFactions[311] = nil -- Ruins of Aboraz/Zandalar Tribe
		subZonesAndFactions[314] = nil -- Go'Shek Farm/Stormwind or Undercity
		subZonesAndFactions[477] = nil -- Ruins of Jubuwal/Zandalar Tribe
		subZonesAndFactions[1739] = nil -- Bloodsail Compound/Bloodsail Buccaneers
		subZonesAndFactions[1977] = nil -- Zul'Gurub/Zandalar Tribe
		subZonesAndFactions[2405] = nil -- Ethel Rethor/Argent Dawn
		subZonesAndFactions[3357] = nil -- Yojamba Isle/Zandalar Tribe
		subZonesAndFactions[3456] = nil -- Naxxramas/Argent Dawn
		subZonesAndFactions[43] = 87 -- Wild Shore/Bloodsail Buccaneers
		subZonesAndFactions[152] = 1106 -- The Bulwark/Argent Crusade
		subZonesAndFactions[199] = 72 -- Felstone Field/Stormwind
		subZonesAndFactions[201] = 68 -- Gahrron's Withering/Undercity
		subZonesAndFactions[202] = 68 -- Writhing Haunt/Undercity
		subZonesAndFactions[279] = 1090 -- Dalaran Crater/Kirin Tor
		subZonesAndFactions[324] = 349 -- Stromgarde Keep/Ravenholdt
		subZonesAndFactions[330] = 47 -- Thandol Span/Ironforge
		subZonesAndFactions[501] = 369 -- Beezil's Wreck/Gadgetzan
		subZonesAndFactions[517] = 1358 -- Tidefury Cove/Nat Pagle
		subZonesAndFactions[603] = 69 -- Sargeron/Darnassus
		subZonesAndFactions[608] = 69 -- Nijel's Point/Darnassus
		subZonesAndFactions[609] = 93 -- Kolkar Village/Magram Clan Centaur
		subZonesAndFactions[657] = 930 -- The Harborage/Exodar
		subZonesAndFactions[721] = 54 -- Gnomeregan/Gnomeregan
		subZonesAndFactions[813] = 1106 -- The Bulwark/Argent Crusade
		subZonesAndFactions[1220] = 69 -- Darnassian Base Camp/Darnassus
		subZonesAndFactions[1757] = 87 -- The Crimson Veil/Bloodsail Buccaneers
		subZonesAndFactions[1758] = 87 -- The Riptide/Bloodsail Buccaneers
		subZonesAndFactions[1759] = 87 -- The Damsel's Luck/Bloodsail Buccaneers
		subZonesAndFactions[1769] = 579 -- Timbermaw Hold/Timbermaw Hold
		subZonesAndFactions[1778] = 369 -- Sorrowmurk/Gadgetzan
		subZonesAndFactions[1858] = 471 -- Boulder'gor/Wildhammer Clan
		subZonesAndFactions[1941] = 989 -- Caverns of Time/Keepers of Time
		subZonesAndFactions[2079] = self:GetFactionID(54, 68) -- Alcaz Island/Gnomeregan or Undercity
		subZonesAndFactions[2177] = 87 -- Battle Ring/Bloodsail Buccaneers
		subZonesAndFactions[2240] = 369 -- Mirage Raceway/Gadgetzan
		subZonesAndFactions[2242] = 69 -- The Hidden Grove/Darnassus
		subZonesAndFactions[2248] = 47 -- Dun Mandarr/Ironforge
		subZonesAndFactions[2253] = 69 -- Starfall Village/Darnassus
		subZonesAndFactions[2300] = 989 -- Caverns of Time/Keepers of Time
		subZonesAndFactions[2379] = 72 -- Azurelode Mine/Stormwind
		subZonesAndFactions[2404] = 69 -- Tethris Aran/Darnassus
		subZonesAndFactions[2539] = 530 -- Malaka'jin/Darkspear Trolls
		subZonesAndFactions[2738] = 69 -- Southwind Village/Darnassus
		subZonesAndFactions[2839] = self:GetFactionID(730, 729) -- Alterac Valley/Stormpike Guard or Frostwolf Clan
		subZonesAndFactions[3137] = 69 -- Talrendis Point/Darnassus
		subZonesAndFactions[3319] = 890 -- Silverwing Grove/Silverwing Sentinels
		subZonesAndFactions[3426] = 69 -- Staghelm Point/Darnassus
		subZonesAndFactions[3427] = 47 -- Bronzebeard Encampment/Ironforge
		subZonesAndFactions[4010] = 369 -- Mudsprocket/Gadgetzan
		subZonesAndFactions[3778] = 1068 -- Draenethyst Mine/Explorer's League
		subZonesAndFactions[5554] = 935 -- The Mechanar Entrance/The Sha'tar
		subZonesAndFactions[5555] = 935 -- The Botanica Entrance/The Sha'tar
		subZonesAndFactions[5556] = 935 -- The Arcatraz Entrance/The Sha'tar
		subZonesAndFactions[3987] = 1073 -- The Isle of Spears/The Kalu'ak
		subZonesAndFactions[3988] = 1073 -- Kamagua/The Kalu'ak
		subZonesAndFactions[3990] = 1073 -- Scalawag Point/The Kalu'ak
		subZonesAndFactions[3996] = 1068 -- Baelgun's Excavation Site/Explorer's League
		subZonesAndFactions[3997] = 1068 -- Explorers' League Outpost/Explorers' League
		subZonesAndFactions[3999] = 1068 -- Steel Gate/Explorers' League
		subZonesAndFactions[4018] = 1064 -- Camp Winterhoof/The Taunka
		subZonesAndFactions[4023] = 1090 -- Amber Ledge/Kirin Tor
		subZonesAndFactions[4024] = 1090 -- Coldarra/Kirin Tor
		subZonesAndFactions[4033] = 942 -- Winterfin Village/Cenarion Expedition
		subZonesAndFactions[4037] = 1064 -- Taunka'le Village/The Taunka
		subZonesAndFactions[4040] = 1073 -- Njord's Breath Bay/The Kalu'ak
		subZonesAndFactions[4041] = 1073 -- Kaskala/The Kalu'ak
		subZonesAndFactions[4097] = 942 -- Winterfin Caverns/Cenarion Expedition
		subZonesAndFactions[4099] = 942 -- Winterfin Retreat/Cenarion Expedition
		subZonesAndFactions[4113] = 1073 -- Unu'pe/The Kalu'ak
		subZonesAndFactions[4120] = 1090 -- The Nexus/Kirin Tor
		subZonesAndFactions[4121] = 1090 -- Transitus Shield/Kirin Tor
		subZonesAndFactions[4151] = 1064 -- Westwind Refuge Camp/The Taunka
		subZonesAndFactions[4152] = 1073 -- Moa'ki Harbor/The Kalu'ak
		subZonesAndFactions[4155] = 1073 -- The Half Shell/The Kalu'ak
		subZonesAndFactions[4158] = 1037 -- Stars' Rest/Alliance Vanguard
		subZonesAndFactions[4165] = 1052 -- Agmar's Hammer/Horde Expedition
		subZonesAndFactions[4169] = 1037 -- Fordragon Hold/Alliance Vanguard
		subZonesAndFactions[4170] = 1052 -- Kor'kron Vanguard/Horde Expedition
		subZonesAndFactions[4171] = self:GetFactionID(1037, 1052) -- The Court of Skulls/Alliance Vanguard or Horde Expedition
		subZonesAndFactions[4172] = self:GetFactionID(1037, 1052) -- Angrathar the Wrathgate/Alliance Vanguard or Horde Expedition
		subZonesAndFactions[4177] = 1037 -- Wintergarde Keep/Alliance Vanguard
		subZonesAndFactions[4178] = 1037 -- Wintergarde Mine/Alliance Vanguarde
		subZonesAndFactions[4186] = 1067 -- Venomspite/The Hand of Vengeance
		subZonesAndFactions[4188] = 1037 -- The Carrion Fields/Alliance Vanguard
		subZonesAndFactions[4189] = 942 -- D.E.H.T.A Encampment/Cenarion Expedition
		subZonesAndFactions[4190] = 1037 -- Thorson's Post/Alliance Vanguard
		subZonesAndFactions[4191] = 1106 -- Light's Trust/Argent Crusade
		subZonesAndFactions[4211] = 1064 -- Camp Oneqwah/The Taunka
		subZonesAndFactions[4224] = 1073 -- The Briny Pinnacle/The Kalu'ak
		subZonesAndFactions[4226] = 1073 -- Iskaal/The Kalu'ak
		subZonesAndFactions[4227] = 530 -- Dragon's Fall/Darkspear Trolls
		subZonesAndFactions[4233] = 1106 -- Dawn's Reach/Argent Crusade
		subZonesAndFactions[4234] = 1106 -- Naxxramas/Argent Crusade
		subZonesAndFactions[4243] = 1037 -- Wintergarde Crypt/Alliance Vanguard
		subZonesAndFactions[4246] = 1037 -- Wintergarde Mausoleum/Alliance Vanguard
		subZonesAndFactions[4256] = self:GetFactionID(1094, 1124) -- Drak'mar Lake/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4261] = 68 -- Ghostblade Point/Undercity
		subZonesAndFactions[4281] = 1098 -- Acherus: The Ebon Hold (Eastern Kingdoms)/Knights of the Ebon Blade
		subZonesAndFactions[4284] = 47 -- Nesingwary Base Camp/Ironforge
		subZonesAndFactions[4286] = 1105 -- The Bones of Nozronn/The Oracles
		subZonesAndFactions[4287] = 1104 -- Kartak's Hold/Frenzyheart Tribe
		subZonesAndFactions[4288] = 1105 -- Sparktouched Haven/The Oracles
		subZonesAndFactions[4291] = 1105 -- Rainspeaker Canopy/The Oracles
		subZonesAndFactions[4292] = 1104 -- Frenzyheart Hill/Frenzyheart Tribe
		subZonesAndFactions[4297] = 1105 -- Mosswalker Village/The Oracles
		subZonesAndFactions[4303] = 1104 -- Hardknuckle Clearing/Frenzyheart Tribe
		subZonesAndFactions[4306] = 1105 -- Mistwhisper Village/The Oracles
		subZonesAndFactions[4308] = 1104 -- Spearborn Encampment/Frenzyheart Tribe
		subZonesAndFactions[4312] = 1098 -- Ebon Watch/Knights of the Ebon Blade
		subZonesAndFactions[4369] = 47 -- Dorian's Outpost/Ironforge
		subZonesAndFactions[4342] = 1098 -- Acherus: The Ebon Hold (Death Knight start)/Knights of the Ebon Blade
		subZonesAndFactions[4392] = 1105 -- The Stormwright's Shelf/The Oracles
		subZonesAndFactions[4429] = 1085 -- Grom'arsh Crash-Site/Warsong Offensive
		subZonesAndFactions[4418] = 21 -- K3/Booty Bay
		subZonesAndFactions[4428] = 1126 -- Frosthold/The Frostborn
		subZonesAndFactions[4441] = 1064 -- Camp Tunka'lo/The Taunka
		subZonesAndFactions[4442] = 1068 -- Brann's Base-Camp/Explorers' League
		subZonesAndFactions[4458] = 21 -- Sparksocket Minefield/Booty Bay
		subZonesAndFactions[4459] = 21 -- Ricket's Folly/Booty Bay
		subZonesAndFactions[4479] = self:GetFactionID(1094, 1124) -- Winter's Breath Lake/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4485] = 1126 -- The Inventor's Library/The Frostborn
		subZonesAndFactions[4487] = 1085 -- Frostfloe Deep/Warsong Offensive
		subZonesAndFactions[4501] = 1106 -- The Argent Vanguard/Argent Crusade
		subZonesAndFactions[4502] = 1126 -- Mimir's Workshop/The Frostborn
		subZonesAndFactions[4503] = self:GetFactionID(1094, 1124) -- Ironwall Dam/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4504] = 1106 -- Valley of Echoes/Argent Crusade
		subZonesAndFactions[4505] = 1106 -- The Breach/Argent Crusade
		subZonesAndFactions[4506] = 1106 -- Scourgeholme/Argent Crusade
		subZonesAndFactions[4507] = self:GetFactionID(1037, 1052) -- The Broken Front/Alliance Vanguard or Horde Expedition
		subZonesAndFactions[4511] = self:GetFactionID(1037, 1052) -- The Skybreaker/Alliance Vanguard or Horde Expedition
		subZonesAndFactions[4512] = self:GetFactionID(1037, 1052) -- Orgrim's Hammer/Alliance Vanguard or Horde Expedition
		subZonesAndFactions[4516] = 1106 -- Ironwall Rampart/Argent Crusade
		subZonesAndFactions[4522] = 1156 -- Icecrown Citadel/The Ashen Verdict
		subZonesAndFactions[4536] = self:GetFactionID(1068, 1085) -- Frosthowl Cavern/Explorers' League or Warsong Offensive
		subZonesAndFactions[4541] = 1106 -- Vanguard Infirmary/Argent Crusade
		subZonesAndFactions[4558] = self:GetFactionID(1094, 1124) -- Sunreaver's Command/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4559] = self:GetFactionID(1094, 1124) -- Windrunner's Overlook/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4580] = 1106 -- Crusaders' Pinnacle/Argent Crusade
		subZonesAndFactions[4593] = 1106 -- The Pit of Fiends/Argent Crusade
		subZonesAndFactions[4616] = self:GetFactionID(1094, 1124) -- Sunreaver's Sanctuary/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4646] = self:GetFactionID(1094, 1124) -- Ashwood Lake/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4658] = 1106 -- Argent Tournament Grounds/Argent Crusade
		subZonesAndFactions[4666] = self:GetFactionID(1094, 1124) -- Sunreaver Pavilion/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4667] = self:GetFactionID(1094, 1124) -- Silver Covenant Pavilion/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4669] = 1106 -- The Ring of Champions/Argent Crusade
		subZonesAndFactions[4670] = 1106 -- The Aspirants' Ring/Argent Crusade
		subZonesAndFactions[4671] = 1106 -- The Argent Valiants' Ring/Argent Crusade
		subZonesAndFactions[4672] = self:GetFactionID(1094, 1124) -- The Alliance Valiants' Ring/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4673] = self:GetFactionID(1094, 1124) -- The Horde Valiants' Ring/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4674] = 1106 -- Argent Pavilion/Argent Crusade
		subZonesAndFactions[4676] = self:GetFactionID(1094, 1124) -- Sunreaver Pavilion (Outside)/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4677] = self:GetFactionID(1094, 1124) -- Silver Covenant Pavilion (Outside)/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4740] = self:GetFactionID(1094, 1124) -- The Silver Enclave/The Silver Covenant or The Sunreavers
		subZonesAndFactions[4760] = self:GetFactionID(1094, 1124) -- The Sea Reaver's Run/The Silver Covenant or The Sunreavers
	end

	-- Forever currently inherits Era data; expansion-only mappings stay in their own blocks.

	-- Unknown area IDs are omitted safely; ordered localization preserves duplicate-name precedence.
	local localized = {}
	for _, areaID in ipairs(areaOrder) do
		local name = C_Map.GetAreaInfo(areaID)
		if name then localized[name] = subZonesAndFactions[areaID] end
	end
	return localized
end