-- Reputation mappings: numeric keys are area IDs; localize only after client overrides.
local addon = LibStub("AceAddon-3.0"):GetAddon("RepByZone")
-- Retain the runtime guard for clients that do not recognize every TOC game type.
if not (addon.isMists or addon.isStandard) then return end


-- Different area IDs can share a localized name. Preserve the release's overwrite order,
-- including conditional nil values, after applying the numeric inheritance overrides.
local areaOrder
if addon.isStandard then
	areaOrder = {
		35, 36, 43, 91, 100, 133, 150, 152, 193, 196, 197, 199, 201, 202, 204, 233,
		250, 279, 280, 288, 297, 299, 313, 315, 317, 320, 321, 324, 327, 328, 330, 350,
		359, 367, 368, 385, 392, 393, 401, 439, 484, 501, 517, 596, 603, 604, 606, 608,
		609, 657, 702, 721, 813, 880, 881, 896, 978, 987, 989, 990, 1016, 1025, 1057, 1216,
		1220, 1336, 1446, 1658, 1677, 1678, 1679, 1680, 1739, 1741, 1757, 1758, 1759, 1761, 1762, 1769,
		1778, 1797, 1837, 1857, 1858, 1941, 1998, 2079, 2097, 2157, 2177, 2240, 2241, 2242, 2243, 2244,
		2246, 2248, 2253, 2257, 2276, 2300, 2379, 2404, 2406, 2407, 2408, 2539, 2597, 2617, 2738, 2839,
		2897, 3137, 3197, 3319, 3426, 3427, 3486, 4010, 4690, 4715, 4745, 4798, 4803, 4882, 4883, 4925,
		4927, 4933, 4934, 4940, 5011, 5028, 5041, 5044, 5048, 5083, 5117, 5121, 5150, 5169, 5171, 5305,
		5317, 5367, 5388, 5458, 5476, 5477, 5478, 5480, 5495, 5496, 5497, 5524, 5564, 5645, 5649, 5654,
		5675, 5687, 5705, 5706, 3482, 3514, 3530, 3547, 3552, 3554, 3555, 3569, 3573, 3590, 3591, 3596,
		3598, 3615, 3623, 3636, 3673, 3628, 3630, 3631, 3644, 3645, 3646, 3647, 3649, 3652, 3674, 3679,
		3680, 3681, 3683, 3684, 3690, 3691, 3718, 3719, 3744, 3745, 3754, 3758, 3759, 3766, 3778, 3769,
		3771, 3772, 3784, 3785, 3792, 3801, 3806, 3808, 3816, 3828, 3839, 3842, 3864, 3896, 3898, 3899,
		3901, 3902, 3918, 3936, 3937, 3938, 3951, 3952, 3958, 3965, 3966, 3964, 3973, 3974, 3975, 3976,
		3977, 3978, 5554, 5555, 5556, 3987, 3988, 3990, 3996, 3997, 3999, 4018, 4023, 4024, 4033, 4037,
		4040, 4041, 4097, 4099, 4113, 4120, 4121, 4151, 4152, 4155, 4158, 4165, 4169, 4170, 4171, 4172,
		4177, 4178, 4186, 4188, 4189, 4190, 4191, 4211, 4224, 4226, 4227, 4233, 4234, 4243, 4246, 4256,
		4261, 4281, 4284, 4286, 4287, 4288, 4291, 4292, 4297, 4303, 4306, 4308, 4312, 4369, 4342, 4392,
		4429, 4418, 4428, 4441, 4442, 4458, 4459, 4479, 4485, 4487, 4501, 4502, 4503, 4504, 4505, 4506,
		4507, 4511, 4512, 4516, 4522, 4536, 4541, 4558, 4559, 4580, 4593, 4616, 4646, 4658, 4666, 4667,
		4669, 4670, 4671, 4672, 4673, 4674, 4676, 4677, 4740, 4760, 5561, 3707, 3708, 3709, 4779, 4846,
		4851, 4856, 4857, 4860, 4872, 4912, 4946, 4947, 4948, 4949, 4969, 4970, 4975, 4976, 4986, 5050,
		5064, 5067, 5099, 5137, 5140, 5155, 5248, 5249, 5293, 5294, 5295, 5296, 5297, 5298, 5299, 5300,
		5302, 5338, 5408, 5437, 5438, 5439, 5461, 5462, 5470, 5595, 5660, 5664, 4081, 5876, 5931, 5974,
		5975, 5976, 6012, 6013, 6016, 6022, 6025, 6048, 6059, 6080, 6117, 6118, 6119, 6120, 6143, 6155,
		6160, 6161, 6162, 6174, 6182, 6213, 6295, 6368, 6371, 6393, 6394, 6395, 6401, 6402, 6433, 6482,
		6498, 6512, 6513, 6533, 6560, 6566, 6595, 6596, 6597, 6600, 6601, 6602, 6604, 6609, 6643, 6644,
		6701, 6702, 6771, 6926, 6933, 6999, 7032, 7060, 7061, 7063, 7072, 7074, 7081, 7139, 7141, 7156,
		7162, 7163, 7164, 7197, 7198, 7208, 7222, 7266, 7269, 7295, 7377, 7389, 7391, 7392, 7417, 7418,
		7419, 7420, 7421, 7422, 7433, 7453, 7454, 7455, 7480, 7484, 7536, 7641, 7655, 7739, 7342, 7542,
		7555, 7563, 7564, 7638, 7642, 7650, 7679, 7698, 7699, 7700, 7701, 7733, 7743, 7773, 7778, 7779,
		7787, 7789, 7813, 7814, 7836, 7849, 7850, 7879, 7903, 7904, 8051, 8078, 8147, 8237, 8270, 8273,
		8284, 8300, 8301, 8302, 8304, 8320, 8324, 8328, 8370, 8371, 8394, 8925, 9007, 9310, 9329, 9470,
		9473, 9474, 9494, 9556, 9667, 9693, 9714, 9735, 9747, 9749, 9750, 9755, 9756, 9758, 9759, 10006,
		10504, 12905, 13539, 10979, 10995, 11533, 12796, 12876, 12901, 13346, 13347, 13348, 13367, 13414, 13515, 13555,
		13625, 13652, 13691, 13692, 13587, 13710, 13725, 13729, 13732, 13733, 13739, 13766, 13767, 13782, 13801, 13802,
		13817, 13818, 13822, 13825, 13833, 13834, 13835, 13837, 13851, 13859, 13861, 13886, 13888, 13895, 13934, 13939,
		13941, 14017, 14020, 14079, 14089, 14155, 14429, 14430, 14432, 14437, 14438, 14758, 14774, 14766, 14945, 14958,
		15329, 15526, 15528, 15958, 15994, 15997, 16050, 16052, 16056, 16062, 16067, 16068, 16071, 16087, 16173, 16426,
	}
else
	areaOrder = {
		35, 36, 43, 91, 100, 133, 150, 152, 193, 196, 197, 199, 201, 202, 204, 233,
		250, 279, 280, 288, 297, 299, 313, 315, 317, 320, 321, 324, 327, 328, 330, 350,
		359, 367, 368, 385, 392, 393, 401, 439, 484, 501, 517, 596, 603, 604, 606, 608,
		609, 657, 702, 721, 813, 880, 881, 896, 978, 987, 1016, 1025, 1057, 1216, 1220, 1336,
		1446, 1658, 1677, 1678, 1679, 1680, 1739, 1741, 1757, 1758, 1759, 1761, 1762, 1769, 1778, 1797,
		1837, 1857, 1858, 1941, 1998, 2079, 2097, 2157, 2177, 2240, 2241, 2242, 2243, 2244, 2246, 2248,
		2253, 2257, 2276, 2300, 2379, 2404, 2406, 2407, 2408, 2539, 2597, 2617, 2738, 2839, 2897, 3137,
		3197, 3319, 3426, 3427, 3486, 4010, 4690, 4715, 4745, 4798, 4803, 4882, 4883, 4925, 4927, 4933,
		4934, 4940, 5011, 5028, 5041, 5044, 5048, 5083, 5117, 5121, 5150, 5169, 5171, 5305, 5317, 5367,
		5388, 5458, 5476, 5477, 5478, 5480, 5495, 5496, 5497, 5524, 5564, 5645, 5649, 5654, 5675, 5687,
		5705, 5706, 3482, 3514, 3530, 3547, 3552, 3554, 3555, 3569, 3573, 3590, 3591, 3596, 3598, 3615,
		3623, 3636, 3673, 3628, 3630, 3631, 3644, 3645, 3646, 3647, 3649, 3652, 3674, 3679, 3680, 3681,
		3683, 3684, 3690, 3691, 3718, 3719, 3744, 3745, 3754, 3758, 3759, 3766, 3778, 3769, 3771, 3772,
		3784, 3785, 3792, 3801, 3806, 3808, 3816, 3828, 3839, 3842, 3864, 3896, 3898, 3899, 3901, 3902,
		3918, 3936, 3937, 3938, 3951, 3952, 3958, 3965, 3966, 3964, 3973, 3974, 3975, 3976, 3977, 3978,
		5554, 5555, 5556, 3987, 3988, 3990, 3996, 3997, 3999, 4018, 4023, 4024, 4033, 4037, 4040, 4041,
		4097, 4099, 4113, 4120, 4121, 4151, 4152, 4155, 4158, 4165, 4169, 4170, 4171, 4172, 4177, 4178,
		4186, 4188, 4189, 4190, 4191, 4211, 4224, 4226, 4227, 4233, 4234, 4243, 4246, 4256, 4261, 4281,
		4284, 4286, 4287, 4288, 4291, 4292, 4297, 4303, 4306, 4308, 4312, 4369, 4342, 4392, 4429, 4418,
		4428, 4441, 4442, 4458, 4459, 4479, 4485, 4487, 4501, 4502, 4503, 4504, 4505, 4506, 4507, 4511,
		4512, 4516, 4522, 4536, 4541, 4558, 4559, 4580, 4593, 4616, 4646, 4658, 4666, 4667, 4669, 4670,
		4671, 4672, 4673, 4674, 4676, 4677, 4740, 4760, 5561, 3707, 3708, 3709, 4779, 4846, 4851, 4856,
		4857, 4860, 4872, 4912, 4946, 4947, 4948, 4949, 4969, 4970, 4975, 4976, 4986, 5050, 5064, 5067,
		5099, 5137, 5140, 5155, 5248, 5249, 5293, 5294, 5295, 5296, 5297, 5298, 5299, 5300, 5302, 5338,
		5408, 5437, 5438, 5439, 5461, 5462, 5470, 5595, 5660, 5664, 4081, 5876, 5931, 5974, 5975, 5976,
		6012, 6013, 6016, 6022, 6025, 6048, 6059, 6080, 6117, 6118, 6119, 6120, 6143, 6155, 6160, 6161,
		6162, 6174, 6182, 6213, 6295, 6368, 6371, 6393, 6394, 6395, 6401, 6402, 6433, 6482, 6498, 6512,
		6513, 6533, 6560, 6566, 6595, 6596, 6597, 6600, 6601, 6602, 6604, 6609, 6643, 6644, 6701, 6702,
		6771,
	}
end

function addon:SubZonesAndFactionsList()
	local subZonesAndFactions = {}

	-- Mists Classic is the base; Standard adds and overrides later content.
	subZonesAndFactions[35] = 21 -- Booty Bay/Booty Bay
	subZonesAndFactions[36] = self:GetFactionID(730, 729) -- Alterac Mountains/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[43] = 87 -- Wild Shore/Bloodsail Buccaneers
	subZonesAndFactions[91] = 54 -- Tower of Azora/Gnomeregan
	subZonesAndFactions[100] = 47 -- Nesingwary's Expedition/Ironforge
	subZonesAndFactions[133] = 54 -- New Tinkertown/Gnomeregan
	subZonesAndFactions[150] = 72 -- Menethil Harbor/Stormwind
	subZonesAndFactions[152] = 1106 -- The Bulwark/Argent Crusade
	subZonesAndFactions[193] = self:GetFactionID(72, 68) -- Ruins of Andorhal/Stormwind or Undercity
	subZonesAndFactions[196] = 72 -- Uthor's Tomb/Stormwind
	subZonesAndFactions[197] = 72 -- Sorrow Hill/Stormwind
	subZonesAndFactions[199] = 72 -- Felstone Field/Stormwind
	subZonesAndFactions[201] = 68 -- Gahrron's Withering/Undercity
	subZonesAndFactions[202] = 68 -- Writhing Haunt/Undercity
	subZonesAndFactions[204] = 1134 -- Pyrewood Village/Gilneas
	subZonesAndFactions[233] = 1134 -- Ambermill/Gilneas
	subZonesAndFactions[250] = 59 -- Ruins of Thaurissan/Thorium Brotherhood
	subZonesAndFactions[279] = 1090 -- Dalaran Crater/Kirin Tor
	subZonesAndFactions[280] = 349 -- Strahnbrad/Ravenholdt
	subZonesAndFactions[288] = 72 -- Azurelode Mine/Stormwind
	subZonesAndFactions[297] = 81 -- Jaguero Isle/Thunder Bluff
	subZonesAndFactions[299] = 72 -- Menethil Bay/Stormwind
	subZonesAndFactions[313] = 349 -- Northfold Manor/Ravenholdt
	subZonesAndFactions[315] = 72 -- Dabyrie's Farmstead/Stormwind
	subZonesAndFactions[317] = self:GetFactionID(1174, 530) -- Witherbark Village/Wildhammer Clan or Darkspear Trolls
	subZonesAndFactions[320] = 72 -- Refuge Pointe/Stormwind
	subZonesAndFactions[321] = 68 -- Hammerfall/Undercity
	subZonesAndFactions[324] = 349 -- Stromgarde Keep/Ravenholdt
	subZonesAndFactions[327] = 21 -- Faldir's Cove/Booty Bay
	subZonesAndFactions[328] = 21 -- The Drowned Reef/Booty Bay
	subZonesAndFactions[330] = 47 -- Thandol Span/Ironforge
	subZonesAndFactions[350] = 69 -- Quel'Danil Lodge/Darnassus
	subZonesAndFactions[359] = self:GetFactionID(47, 81) -- Bael Modan/Ironforge or Thunder Bluff
	subZonesAndFactions[367] = 530 -- Sen'jen Village/Darkspear Trolls
	subZonesAndFactions[368] = 530 -- Echo Isles/Darkspear Trolls
	subZonesAndFactions[385] = 72 -- Northwatch Hold/Stormwind
	subZonesAndFactions[392] = 470 -- Ratchet/Ratchet
	subZonesAndFactions[393] = 530 -- Darkspear Strand/Darkspear Trolls
	subZonesAndFactions[401] = self:GetClassFactionID("Horde", "SHAMAN", 1135) -- The Tidus Stair/The Earthen Ring (only for Horde shamans)
	subZonesAndFactions[439] = self:GetFactionID(54, 76) -- The Shimmering Flats/Gnomeregan or Orgrimmar
	subZonesAndFactions[484] = self:GetFactionID(69, 81) -- Freewind Post/Darnassus or Thunder Bluff
	subZonesAndFactions[501] = 369 -- Beezil's Wreck/Gadgetzan
	subZonesAndFactions[517] = 1358 -- Tidefury Cove/Nat Pagle
	subZonesAndFactions[596] = 470 -- Kodo Graveyard/Ratchet
	subZonesAndFactions[603] = 69 -- Sargeron/Darnassus
	subZonesAndFactions[604] = 93 -- Magram Village (Shok'Thokar)/Magram Clan Centaur
	subZonesAndFactions[606] = 92 -- Gelkis Village/Gelkis Clan Centaur
	subZonesAndFactions[608] = 69 -- Nijel's Point/Darnassus
	subZonesAndFactions[609] = 93 -- Kolkar Village/Magram Clan Centaur
	subZonesAndFactions[657] = 930 -- The Harborage/Exodar
	subZonesAndFactions[702] = 69 -- Rut'theran Village/Darnassus
	subZonesAndFactions[721] = 54 -- Gnomeregan/Gnomeregan
	subZonesAndFactions[813] = 1106 -- The Bulwark/Argent Crusade
	subZonesAndFactions[880] = 1174 -- Thandol Span (Arathi Highlands)/Wildhammer Clan
	subZonesAndFactions[881] = 47 -- Thandol Span (Wetlands)/Ironforge
	subZonesAndFactions[896] = self:GetFactionID(730, 729) -- Purgation Isle/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[978] = self:GetFactionID(1174, 530) -- Zul'Farrak/Wildhammer Clan or Darkspear Trolls
	subZonesAndFactions[987] = 1133 -- Land's End Beach/Bilgewater Cartel
	subZonesAndFactions[1016] = 69 -- Direforge Hill/Darnassus
	subZonesAndFactions[1025] = 69 -- The Green Belt/Darnassus
	subZonesAndFactions[1057] = self:GetFactionID(47, 68) -- Thoradin's Wall (Hillsbrad Foothills)/Ironforge or Undercity
	subZonesAndFactions[1216] = 579 -- Timbermaw Hold/Timbermaw Hold
	subZonesAndFactions[1220] = 69 -- Darnassian Base Camp/Darnassus
	subZonesAndFactions[1336] = self:GetFactionID(54, 1133) -- Lost Rigger Cove/Gnomeregan or Bilgewater Cartel
	subZonesAndFactions[1446] = 59 -- Thorium Point/Thorium Brotherhood
	subZonesAndFactions[1658] = 609 -- Cenarion Enclave/Cenarion Circle
	subZonesAndFactions[1677] = self:GetFactionID(730, 729) -- Gavin's Naze/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[1678] = 72 -- Sofera's Naze/Stormwind
	subZonesAndFactions[1679] = self:GetFactionID(730, 729) -- Corrahn's Dagger/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[1680] = self:GetFactionID(730, 729) -- The Headland/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[1739] = 1133 -- Hardwrench Hideaway/Bilgewater Cartel
	subZonesAndFactions[1741] = 87 -- Gurubashi Arena/Bloodsail Buccaneers
	subZonesAndFactions[1757] = 87 -- The Crimson Veil/Bloodsail Buccaneers
	subZonesAndFactions[1758] = 87 -- The Riptide/Bloodsail Buccaneers
	subZonesAndFactions[1759] = 87 -- The Damsel's Luck/Bloodsail Buccaneers
	subZonesAndFactions[1761] = 579 -- Deadwood Village/Timbermaw Hold
	subZonesAndFactions[1762] = 579 -- Felpaw Village/Timbermaw Hold
	subZonesAndFactions[1769] = 579 -- Timbermaw Hold/Timbermaw Hold
	subZonesAndFactions[1778] = 369 -- Sorrowmurk/Gadgetzan
	subZonesAndFactions[1797] = 1133 -- Stagalbog/Bilgewater Cartel
	subZonesAndFactions[1837] = self:GetFactionID(1174, 530) -- Witherbark Caverns/Wildhammer Clan or Darkspear Trolls
	subZonesAndFactions[1857] = self:GetFactionID(47, 68) -- Thoradin's Wall (Arathi Highlands)/Ironforge or Undercity
	subZonesAndFactions[1858] = 1174 -- Boulder'gor/Wildhammer Clan
	subZonesAndFactions[1941] = 989 -- Caverns of Time/Keepers of Time
	subZonesAndFactions[1998] = 1134 -- Talonbranch Glade/Gilneas
	subZonesAndFactions[2079] = self:GetFactionID(54, 68) -- Alcaz Island/Gnomeregan or Undercity
	subZonesAndFactions[2097] = self:GetFactionID(69, 81) -- Darkcloud Pinnacle/Darnassus or Thunder Bluff
	subZonesAndFactions[2157] = self:GetFactionID(47, 81) -- Bael'dun Keep/Ironforge or Thunder Bluff
	subZonesAndFactions[2177] = 87 -- Battle Ring/Bloodsail Buccaneers
	subZonesAndFactions[2240] = self:GetFactionID(54, 1133) -- Mirage Raceway/Gnomeregan or Bilgewater Cartel
	subZonesAndFactions[2241] = 589 -- Frostsaber Rock/Wintersaber Trainers
	subZonesAndFactions[2242] = 69 -- The Hidden Grove/Darnassus
	subZonesAndFactions[2243] = 579 -- Timbermaw Post/Timbermaw Hold
	subZonesAndFactions[2244] = 579 -- Winterfall Village/Timbermaw Hold
	subZonesAndFactions[2246] = 579 -- Frostfire Hot Springs/Timbermaw Hold
	subZonesAndFactions[2248] = 47 -- Dun Mandarr/Ironforge
	subZonesAndFactions[2253] = 69 -- Starfall Village/Darnassus
	subZonesAndFactions[2257] = 72 -- Deeprun Tram/Stormwind
	subZonesAndFactions[2276] = 69 -- Quel'Lithien Lodge/Darnassus
	subZonesAndFactions[2300] = 989 -- Caverns of Time/Keepers of Time
	subZonesAndFactions[2379] = 72 -- Azurelode Mine/Stormwind
	subZonesAndFactions[2404] = 69 -- Tethris Aran/Darnassus
	subZonesAndFactions[2406] = 69 -- Ranazjar Isle/Darnassus
	subZonesAndFactions[2407] = 470 -- Kormek's Hut/Ratchet
	subZonesAndFactions[2408] = 530 -- Shadowprey Village/Darkspear Trolls
	subZonesAndFactions[2539] = 530 -- Malaka'jin/Darkspear Trolls
	subZonesAndFactions[2597] = self:GetFactionID(730, 729) -- Alterac Valley/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[2617] = 470 -- Scrabblescrew's Camp/Ratchet
	subZonesAndFactions[2738] = 69 -- Southwind Village/Darnassus
	subZonesAndFactions[2839] = self:GetFactionID(730, 729) -- Alterac Valley/Stormpike Guard or Frostwolf Clan
	subZonesAndFactions[2897] = 530 -- Zoram'gar Outpost/Darkspear Trolls
	subZonesAndFactions[3137] = 69 -- Talrendis Point/Darnassus
	subZonesAndFactions[3197] = 72 -- Chillwind Camp/Stormwind
	subZonesAndFactions[3319] = 890 -- Silverwing Grove/Silverwing Sentinels
	subZonesAndFactions[3426] = 69 -- Staghelm Point/Darnassus
	subZonesAndFactions[3427] = 47 -- Bronzebeard Encampment/Ironforge
	subZonesAndFactions[3486] = 349 -- Ravenholdt Manor/Ravenholdt
	subZonesAndFactions[4010] = 369 -- Mudsprocket/Gadgetzan
	subZonesAndFactions[4690] = 1135 -- Thunder Peak/The Earthen Ring
	subZonesAndFactions[4715] = 1133 -- The Skunkworks/Bilgewater Cartel
	subZonesAndFactions[4745] = 76 -- Orgrimmar Rear Gate/Orgrimmar
	subZonesAndFactions[4798] = 1068 -- Thoargad's Camp/Explorer's League
	subZonesAndFactions[4803] = 911 -- Furien's Post/Silvermoon City
	subZonesAndFactions[4882] = 369 -- Marshal's Stand/Gadgetzan
	subZonesAndFactions[4883] = 369 -- Mossy Pile/Gadgetzan
	subZonesAndFactions[4925] = 609 -- Thunk's Abode/Cenarion Circle
	subZonesAndFactions[4927] = 76 -- The Fold/Orgrimmar
	subZonesAndFactions[4933] = 76 -- Krom'gar Fortress/Orgrimmar
	subZonesAndFactions[4934] = 1133 -- The Sludgewerks/Bilgewater Cartel
	subZonesAndFactions[4940] = 1068 -- Northwatch Expedition Base Camp/Explorer's League
	subZonesAndFactions[5011] = 81 -- Westreach Summit/Thunder Bluff
	subZonesAndFactions[5028] = 87 -- Southsea Holdfast/Bloodsail Buccaneers
	subZonesAndFactions[5041] = self:GetFactionID(54, 1133) -- Fizzle & Pozzik's Speedbarge/Gnomeregan or Bilgewater Cartel
	subZonesAndFactions[5044] = 609 -- The Tainted Forest/Cenarion Circle
	subZonesAndFactions[5048] = self:GetFactionID(54, 1133) -- Raceway Ruins/Gnomeregan or Bilgewater Cartel
	subZonesAndFactions[5083] = 911 -- Sunveil Excursion/Silvermoon City
	subZonesAndFactions[5117] = 1133 -- Nozzlepot's Outpost/Bilgewater Cartel
	subZonesAndFactions[5121] = 68 -- Galen's Fall/Undercity
	subZonesAndFactions[5150] = 47 -- Dwarven District/Ironforge
	subZonesAndFactions[5169] = 530 -- Valley of Spirits/Darkspear Trolls
	subZonesAndFactions[5171] = 81 -- Valley of Wisdom/Thunder Bluff
	subZonesAndFactions[5305] = 69 -- Greenwarden's Grove/Darnassus
	subZonesAndFactions[5317] = 530 -- Bambala/Darkspear Trolls
	subZonesAndFactions[5367] = 942 -- The Mender's Stead/Cenarion Circle
	subZonesAndFactions[5388] = 911 -- Dawnrise Expedition/Silvermoon City
	subZonesAndFactions[5458] = 369 -- Bogpaddle/Gadgetzan
	subZonesAndFactions[5476] = 1134 -- Pyrewood Chapel/Gilneas
	subZonesAndFactions[5477] = 1134 -- Pyrewood Inn/Gilneas
	subZonesAndFactions[5478] = 1134 -- Pyrewood Town Hall/Gilneas
	subZonesAndFactions[5480] = 1134 -- Gilneas Liberation Base Camp/Gilneas
	subZonesAndFactions[5495] = 54 -- Gnomeregan/Gnomeregan
	subZonesAndFactions[5496] = 369 -- Fuselight/Gadgetzan
	subZonesAndFactions[5497] = 369 -- Fuselight-by-the-Sea/Gadgetzan
	subZonesAndFactions[5524] = 911 -- Bloodwatcher Point/Silvermoon City
	subZonesAndFactions[5564] = 72 -- Dragon's Mouth/Stormwind
	subZonesAndFactions[5645] = 609 -- Whisperwind Grove/Cenarion Circle
	subZonesAndFactions[5649] = 609 -- Wildheart Point/Cenarion Circle
	subZonesAndFactions[5654] = 59 -- Chiselgrip/Thorium Brotherhood
	subZonesAndFactions[5675] = self:GetFactionID(69, 81) -- Arikara's Needle/Darnassus or Thunder Bluff
	subZonesAndFactions[5687] = 1134 -- Darnassus: The Howling Oak/Gilneas
	subZonesAndFactions[5705] = self:GetFactionID(47, 530) -- Snowden Chalet/Ironforge or Darkspear Trolls
	subZonesAndFactions[5706] = 369 -- The Steam Pools/Gadgetzan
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
	subZonesAndFactions[3596] = self:GetClassFactionID("Alliance", "SHAMAN", 1135) -- The Hidden Reef/The Earthen Ring (only for Alliance shamans)
	subZonesAndFactions[3598] = 69 -- Wyrmscar Island/Darnassus
	subZonesAndFactions[3615] = 1135 -- Throne of the Elements/The Earthen Ring
	subZonesAndFactions[3623] = 933 -- Aeris Landing/The Consortium
	subZonesAndFactions[3636] = 1135 -- Elemental Plateau/The Earthen Ring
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
	subZonesAndFactions[3745] = 1174 -- Wildhammer Stronghold/Wildhammer Clan
	subZonesAndFactions[3754] = 932 -- Altar of Sha'tar/The Aldor
	subZonesAndFactions[3758] = 1015 -- Netherwing Fields/Netherwing
	subZonesAndFactions[3759] = 1015 -- Netherwing Ledge/Netherwing
	subZonesAndFactions[3766] = 978 -- Orebor Harborage/Kurenai
	subZonesAndFactions[3778] = 1068 -- Draenethyst Mine/Explorer's League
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
	subZonesAndFactions[3936] = 1174 -- Deathforge Tower/Wildhammer Clan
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
	subZonesAndFactions[5561] = 1090 -- The Nexus Entrance/Kirin Tor
	subZonesAndFactions[3707] = 72 -- Alliance Base/Stormwind
	subZonesAndFactions[3708] = 76 -- Horde Encampment/Orgrimmar
	subZonesAndFactions[3709] = 69 -- Night Elf Village/Darnassus
	subZonesAndFactions[4779] = 76 -- Horde Base Camp/Orgrimmar
	subZonesAndFactions[4846] = 81 -- Camp Una'fe/Thunder Bluff
	subZonesAndFactions[4851] = 81 -- Ruins of Taurajo/Thunder Bluff
	subZonesAndFactions[4856] = self:GetFactionID(47, 81) -- Bael Modan/Ironforge or Thunder Bluff
	subZonesAndFactions[4857] = 1135 -- Firestone Point/The Earthen Ring
	subZonesAndFactions[4860] = 81 -- Overgrown Camp/Thunder Bluff
	subZonesAndFactions[4872] = self:GetFactionID(47, 81) -- Bael'dun Keep/Ironforge or Thunder Bluff
	subZonesAndFactions[4912] = 76 -- Warchief's Lookout/Orgrimmar
	subZonesAndFactions[4946] = self:GetFactionID(47, 81) -- Bael Modan Excavation/Ironforge or Thunder Bluff
	subZonesAndFactions[4947] = 47 -- Twinbraid's Patrol/Ironforge
	subZonesAndFactions[4948] = self:GetFactionID(47, 1133) -- Frazzlecraz Motherlode/Ironforge or Bilgewater Cartel
	subZonesAndFactions[4949] = 81 -- Spearhead/Thunder Bluff
	subZonesAndFactions[4969] = 72 -- Tranquil Wash/Stormwind
	subZonesAndFactions[4970] = 76 -- Legion's Rest/Orgrimmar
	subZonesAndFactions[4975] = 76 -- Tenebrous Cavern/Orgrimmar
	subZonesAndFactions[4976] = 72 -- Darkbreak Cove/Stormwind
	subZonesAndFactions[4986] = 81 -- Vendetta Point/Thunder Bluff
	subZonesAndFactions[5050] = 1204 -- Firelands Hatchery (The Hatchery)/Avengers of Hyjal
	subZonesAndFactions[5064] = 1204 -- Firelands Forgeworks (The Anvil of Flame)/Avengers of Hyjal
	subZonesAndFactions[5067] = 1204 -- The Inner Spire/Avengers of Hyjal
	subZonesAndFactions[5099] = 1204 -- The Crucible of Flame (The Crucible)/Avengers of Hyjal
	subZonesAndFactions[5137] = 1133 -- The Krazzworks/Bilgewater Cartel
	subZonesAndFactions[5140] = self:GetFactionID(72, 1133) -- Highbank/Stormwind or Bilgewater Cartel
	subZonesAndFactions[5155] = 1091 -- Vermillion Redoubt/The Wyrmrest Accord
	subZonesAndFactions[5248] = 72 -- Voldrin's Hold/Stormwind
	subZonesAndFactions[5249] = 76 -- Stygian Bounty/Orgrimmar
	subZonesAndFactions[5293] = 1171 -- Crumbling Depths/Therazane
	subZonesAndFactions[5294] = 1171 -- Shuddering Spires/Therazane
	subZonesAndFactions[5295] = 1171 -- The Pale Roost/Therazane
	subZonesAndFactions[5296] = 1171 -- Therazane's Throne/Therazane
	subZonesAndFactions[5297] = 1171 -- Halcyon Egress/Therazane
	subZonesAndFactions[5298] = 1171 -- Twilight Precipice/Therazane
	subZonesAndFactions[5299] = 1171 -- Lorthuna's Gate/Therazane
	subZonesAndFactions[5300] = 1171 -- Verlok Stand/Therazane
	subZonesAndFactions[5302] = 1171 -- Crimson Expanse/Therazane
	subZonesAndFactions[5338] = 1171 -- Fungal Deep/Therazane
	subZonesAndFactions[5408] = 1068 -- Explorer's League Digsite/Explorer's League
	subZonesAndFactions[5437] = 1135 -- Ring of the Elements/The Earthen Ring
	subZonesAndFactions[5438] = 1135 -- The Maw of Madness/The Earthen Ring
	subZonesAndFactions[5439] = 1135 -- Ruins of Drakgor/The Earthen Ring
	subZonesAndFactions[5461] = self:GetFactionID(72, 1133) -- Dragonmaw Pass/Stormwind or Bilgewater Cartel
	subZonesAndFactions[5462] = self:GetFactionID(72, 1133) -- Wyrms' Bend/Stormwind or Bilgewater Cartel
	subZonesAndFactions[5470] = self:GetFactionID(72, 1133) -- Victor's Point/Stormwind or Bilgewater Cartel
	subZonesAndFactions[5595] = 1091 -- Obsidian Forest/The Wyrmrest Accord
	subZonesAndFactions[5660] = 1091 -- Obsidian Lair/The Wyrmrest Accord
	subZonesAndFactions[5664] = 1135 -- Iso'rath/The Earthen Ring
	subZonesAndFactions[4081] = 81 -- The Dawnchaser/Thunder Bluff
	subZonesAndFactions[5876] = 1271 -- Serpent's Heart/Order of the Cloud Serpent
	subZonesAndFactions[5931] = 1271 -- The Arboretum/Order of the Cloud Serpent
	subZonesAndFactions[5974] = 1341 -- Jade Temple Grounds/The August Celestials
	subZonesAndFactions[5975] = 1341 -- Temple of the Jade Serpent/The August Celestials
	subZonesAndFactions[5976] = 1270 -- Gate of the Setting Sun/Shado-Pan
	subZonesAndFactions[6012] = 1271 -- Windward Isle/Order of the Cloud Serpent
	subZonesAndFactions[6013] = self:GetFactionID(1376, 1375) -- The Dawnchaser (Retreat)/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6016] = 69 -- Sentinel Basecamp/Darnassus
	subZonesAndFactions[6022] = 1271 -- Mistveil Sea/Order of the Cloud Serpent
	subZonesAndFactions[6025] = 47 -- Nesingwary's Safari/Ironforge
	subZonesAndFactions[6048] = 1341 -- Temple of the Red Crane/The August Celestials
	subZonesAndFactions[6059] = self:GetFactionID(1353, 1352) -- Binan Village/Tushui Pandaren or Huojin Pandaren
	subZonesAndFactions[6080] = 1271 -- Serpent's Overlook/Order of the Cloud Serpent
	subZonesAndFactions[6117] = 1341 -- Fountain of the Everseeing/The August Celestials
	subZonesAndFactions[6118] = 1341 -- The Scrollkeeper's Sanctum/The August Celestials
	subZonesAndFactions[6119] = 1341 -- Terrace of the Twin Dragons/The August Celestials
	subZonesAndFactions[6120] = 1341 -- The Heart of Jade/The August Celestials
	subZonesAndFactions[6143] = 1341 -- Mogu'shan Palace1/The August Celestials
	subZonesAndFactions[6155] = 1341 -- Cradle of Chi-Ji/The August Celestials
	subZonesAndFactions[6160] = 1341 -- Angkhal Pavilion/The August Celestials
	subZonesAndFactions[6161] = 1341 -- Pedestal of Hope/The August Celestials
	subZonesAndFactions[6162] = 1341 -- Dome Balrissa/The August Celestials
	subZonesAndFactions[6174] = 1341 -- Temple of the White Tiger/The August Celestials
	subZonesAndFactions[6182] = 1341 -- Mogu'shan Palace2/The August Celestials
	subZonesAndFactions[6213] = 1341 -- Niuzao Temple/The August Celestials
	subZonesAndFactions[6295] = 1345 -- Seat of Knowledge/The Lorewalkers
	subZonesAndFactions[6368] = 1302 -- Soggy's Gamble/The Anglers
	subZonesAndFactions[6371] = self:GetFactionID(1376, 1375) -- The Southern Isles/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6393] = 1270 -- Serpent's Spine (Valley of the Four Winds)/Shado-Pan
	subZonesAndFactions[6394] = 1270 -- Serpent's Spine (Vale of Eternal Blossoms)/Shado-Pan
	subZonesAndFactions[6395] = 1270 -- Serpent's Spine (Kun-Lai Summit)/Shado-Pan
	subZonesAndFactions[6401] = 1302 -- Shelf of Mazu/The Anglers
	subZonesAndFactions[6402] = 1302 -- Wreck of the Mist-Hopper/The Anglers
	subZonesAndFactions[6433] = 1302 -- Lonesome Cove/The Anglers
	subZonesAndFactions[6482] = self:GetSingleFactionID("Alliance", 1341) -- The Summer Terrace/The August Celestials
	subZonesAndFactions[6498] = 1341 -- Gate of the August Celestials/The August Celestials
	subZonesAndFactions[6512] = 1271 -- The Widow's Wail/Order of the Cloud Serpent
	subZonesAndFactions[6513] = 1271 -- Oona Kagu/Order of the Cloud Serpent
	subZonesAndFactions[6533] = 72 -- The Skyfire (Jade Forest)/Stormwind
	subZonesAndFactions[6560] = self:GetSingleFactionID("Horde", 1341) -- The Golden Terrace/The August Celestials
	subZonesAndFactions[6566] = self:GetFactionID(1376, 1375) -- Domination Point/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6595] = self:GetFactionID(1376, 1375) -- The Skyfire/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6596] = self:GetFactionID(1376, 1375) -- Lion's Landing/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6597] = self:GetFactionID(1376, 1375) -- Sparkrocket Outpost/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6600] = self:GetFactionID(1376, 1375) -- Blacksand Spillway/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6601] = self:GetFactionID(1376, 1375) -- Bilgewater Beach/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6602] = self:GetFactionID(1376, 1375) -- The Boiling Crustacean/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6604] = self:GetFactionID(1376, 1375) -- Quickchop's Lumber Farm/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6609] = self:GetFactionID(1376, 1375) -- Ruins of Ogudei/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6643] = self:GetFactionID(1376, 1375) -- Lion's Landing (Scenario)/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6644] = self:GetFactionID(1376, 1375) -- Domination Point (Horde)/Operation: Shieldwall or Dominance Offensive
	subZonesAndFactions[6701] = 54 -- Beeble's Wreck/Gnomeregan
	subZonesAndFactions[6702] = 1133 -- Bozzle's Wreck/Bilgewater Cartel
	subZonesAndFactions[6771] = 1341 -- Celestial Tournament/The August Celestials

	-- Mainline additions and overrides; nil removes an inherited mapping.
	if self.isStandard then
		subZonesAndFactions[989] = 1173 -- Ruins of Uldum/Ramkahen
		subZonesAndFactions[990] = 1173 -- Valley of the Watchers/Ramkahen
		subZonesAndFactions[6926] = 1515 -- Veil Shadar/Arakkoa Outcasts
		subZonesAndFactions[6933] = 1515 -- Terokkar Refuge/Arakkoa Outcasts
		subZonesAndFactions[6999] = 946 -- Admiral Taylor's Garrison/Honor Hold
		subZonesAndFactions[7032] = 1710 -- Garden of K'ure/Sha'tari Defense
		subZonesAndFactions[7060] = 47 -- Hemet's Happy Hunting Grounds/Ironforge
		subZonesAndFactions[7061] = 930 -- Yrel's Watch/Exodar
		subZonesAndFactions[7063] = 81 -- Riverside Post/Thunder Bluff
		subZonesAndFactions[7072] = 889 -- Ancestral Grounds/Warsong Outriders
		subZonesAndFactions[7074] = 930 -- Telaar/Exodar
		subZonesAndFactions[7081] = 930 -- Telaari Station/Exodar
		subZonesAndFactions[7139] = 1135 -- Elemental Plateau/The Earthen Ring
		subZonesAndFactions[7141] = 1710 -- Arch of Sha'tar/Sha'tari Defense
		subZonesAndFactions[7156] = 889 -- Anguish Point/Warsong Outriders
		subZonesAndFactions[7162] = 1711 -- Pinchwhistle Gearworks/Steamwheedle Preservation Society
		subZonesAndFactions[7163] = 1711 -- Pinchwhistle Point/Steamwheedle Preservation Society
		subZonesAndFactions[7164] = 1711 -- Wreck of the Mother Lode/Steamwheedle Preservation Society
		subZonesAndFactions[7197] = 76 -- Axefall/Orgrimmar
		subZonesAndFactions[7198] = 72 -- Southport/Stormwind
		subZonesAndFactions[7208] = 946 -- The Briny Barnacle/Honor Hold
		subZonesAndFactions[7222] = 946 -- Admiral Taylor's Farm/Honor Hold
		subZonesAndFactions[7266] = 1711 -- The Rusty Cylinder/Steamwheedle Preservation Society
		subZonesAndFactions[7269] = 1710 -- Spire of Light/Sha'tari Defense
		subZonesAndFactions[7295] = 930 -- Telaari Tankworks/Exodar
		subZonesAndFactions[7377] = 2135 -- Time-Lost Glade/Chromie
		subZonesAndFactions[7389] = 1710 -- Bladefury's Command/Sha'tari Defense
		subZonesAndFactions[7391] = 1710 -- The Path of Glory/Sha'tari Defense
		subZonesAndFactions[7392] = 1731 -- Pillars of Fate/Council of Exarchs
		subZonesAndFactions[7417] = 1710 -- Sha'tari Anchorage/Sha'tari Defense
		subZonesAndFactions[7418] = 1710 -- Shattrath Port Authority/Sha'tari Defense
		subZonesAndFactions[7419] = 1710 -- Beacon of Sha'tar/Sha'tari Defense
		subZonesAndFactions[7420] = 1710 -- Shattrath City/Sha'tari Defense
		subZonesAndFactions[7421] = 1710 -- Shattrath Commons/Sha'tari Defense
		subZonesAndFactions[7422] = 1710 -- Sha'tari Market District/Sha'tari Defense
		subZonesAndFactions[7433] = 930 -- Telaari Worksite/Exodar
		subZonesAndFactions[7453] = 1710 -- Sha'tar Way Station/Sha'tari Defense
		subZonesAndFactions[7454] = 1710 -- Sha'tari Skymesa/Sha'tari Defense
		subZonesAndFactions[7455] = 1710 -- Shattrath Residential District/Sha'tari Defense
		subZonesAndFactions[7480] = 1710 -- Shattrath Overlook/Sha'tari Defense
		subZonesAndFactions[7484] = 72 -- Southport Worksite/Stormwind
		subZonesAndFactions[7536] = 1515 -- Aktar's Post/Arakkoa Outcasts
		subZonesAndFactions[7641] = 1850 -- Fang'rila/The Saberstalkers
		subZonesAndFactions[7655] = self:GetFactionID(1710, 1708) -- Rangari Refuge/Sha'tari Defense or Laughing Skull Orcs
		subZonesAndFactions[7739] = 1850 -- Blackfang Challenge Arena/The Saberstalkers
		subZonesAndFactions[7342] = 68 -- Queen's Reprisal/Undercity
		subZonesAndFactions[7542] = self:GetFactionID(1134, 68) -- Weeping Bluffs/Gilneas or Undercity
		subZonesAndFactions[7555] = self:GetFactionID(1134, 68) -- Skyfire Triage Camp/Gilneas or Undercity
		subZonesAndFactions[7563] = self:GetFactionID(1134, 68) -- Cove of Nashal/Gilneas or Undercity
		subZonesAndFactions[7564] = self:GetFactionID(1134, 68) -- Forsaken Foothold/Gilneas or Undercity
		subZonesAndFactions[7638] = 1106 -- Sanctum of Light (Paladin Class Hall)/Argent Crusade
		subZonesAndFactions[7642] = 1134 -- Bradensbrook/Gilneas
		subZonesAndFactions[7650] = 1134 -- Marl's Stead/Gilneas
		subZonesAndFactions[7679] = 1098 -- Acherus: The Ebon Hold (Broken Isles)/Knights of the Ebon Blade
		subZonesAndFactions[7698] = self:GetFactionID(1134, 68) -- Dreadwake's Landing/Gilneas or Undercity
		subZonesAndFactions[7699] = self:GetFactionID(1134, 68) -- Greywatch/Gilneas or Undercity
		subZonesAndFactions[7700] = self:GetFactionID(1134, 68) -- Ranger's Foothold/Gilneas or Undercity
		subZonesAndFactions[7701] = 1134 -- Crowley's Overlook/Gilneas
		subZonesAndFactions[7733] = 47 -- Nesingwary's Retreat/Ironforge
		subZonesAndFactions[7743] = 1098 -- Acherus: The Ebon Hold (Icecrown)/Knights of the Ebon Blade
		subZonesAndFactions[7773] = self:GetFactionID(1134, 68) -- Greymane's Offensive/Gilneas or Undercity
		subZonesAndFactions[7778] = 1134 -- Heathrow Manor/Gilneas
		subZonesAndFactions[7779] = 1134 -- Radcliffe Landing/Gilneas
		subZonesAndFactions[7787] = 1894 -- Vault of the Wardens/The Wardens
		subZonesAndFactions[7789] = self:GetFactionID(1134, 68) -- Bronzeleaf Thicket/Gilneas or Undercity
		subZonesAndFactions[7813] = 1948 -- Skyhold (Warrior)/Valarjar
		subZonesAndFactions[7814] = 1894 -- Vault of the Wardens (Demon Hunter)/The Wardens
		subZonesAndFactions[7836] = 1828 -- Mucksnout Den/Highmountain Tribe
		subZonesAndFactions[7849] = self:GetFactionID(1134, 68) -- Cullen's Post/Gilneas or Undercity
		subZonesAndFactions[7850] = self:GetFactionID(1134, 68) -- Lorna's Watch/Gilneas or Undercity
		subZonesAndFactions[7879] = 1090 -- Hall of the Guardian (Mage Class Hall)/Kirin Tor
		subZonesAndFactions[7903] = 1341 -- Temple of Five Dawns (Monk)/The August Celestials
		subZonesAndFactions[7904] = 1341 -- Shrine of Five Dawns (Monk)/The August Celestials
		subZonesAndFactions[8051] = self:GetFactionID(1134, 68) -- Cordana's Apex/Gilneas or Undercity
		subZonesAndFactions[8078] = self:GetFactionID(1134, 68) -- Nightwatcher's Perch/Gilneas or Undercity
		subZonesAndFactions[8147] = 1894 -- Isle of the Watchers/The Wardens
		subZonesAndFactions[8237] = UnitClassBase("player") == "SHAMAN" and 1135 -- Alluvanon's Delta/The Earthen Ring
		subZonesAndFactions[8270] = 1975 -- Margoss's Retreat/Conjurer Margoss
		subZonesAndFactions[8273] = 1134 -- Thorton's Cottage/Gilneas
		subZonesAndFactions[8284] = self:GetFactionID(69, 911) -- Illidari Redoubt/Darnassus or Silvermoon City
		subZonesAndFactions[8300] = self:GetFactionID(1134, 68) -- Theodric's Lodge/Gilneas or Undercity
		subZonesAndFactions[8301] = self:GetFactionID(1134, 68) -- Greywatch Barracks/Gilneas or Undercity
		subZonesAndFactions[8302] = self:GetFactionID(1134, 68) -- The Oblivion/Gilneas or Undercity
		subZonesAndFactions[8304] = self:GetFactionID(1134, 68) -- Starstalker's Point/Gilneas or Undercity
		subZonesAndFactions[8320] = self:GetFactionID(1134, 68) -- Darkfollow's Spire/Gilneas or Undercity
		subZonesAndFactions[8324] = self:GetFactionID(1134, 68) -- Whisperwind's Citadel/Gilneas or Undercity
		subZonesAndFactions[8328] = self:GetFactionID(1134, 68) -- Blackhawk's Bulwark/Gilneas or Undercity
		subZonesAndFactions[8370] = 1894 -- Watchers' Aerie/The Wardens
		subZonesAndFactions[8371] = 1894 -- Wardens' Redoubt/The Wardens
		subZonesAndFactions[8394] = 1134 -- Carlisle Cottage/Gilneas
		subZonesAndFactions[8925] = 47 -- Nesingwary's Trek/Ironforge
		subZonesAndFactions[9007] = 1068 -- Explorer's League Campsite/Explorer's League
		subZonesAndFactions[9310] = 2164 -- The Wound/Champions of Azeroth
		subZonesAndFactions[9329] = 2163 -- Seeker's Outpost/Tortollan Seekers
		subZonesAndFactions[9470] = 2395 -- Mildenhall Brewery/Honeyback Hive
		subZonesAndFactions[9473] = 69 -- Staghelm Point/Darnassus
		subZonesAndFactions[9474] = 1133 -- Southwind Village/Bilgewater Cartel
		subZonesAndFactions[9494] = 1133 -- Warfront: The Battle for Stromgarde (Ar'gorok)/Bilgewater Cartel
		subZonesAndFactions[9556] = 2163 -- Tortaka Refuge/Tortollan Seekers
		subZonesAndFactions[9667] = 2164 -- Chamber of Heart (Destroyed)/Champions of Azeroth
		subZonesAndFactions[9693] = 2163 -- Seeker's Vista/Tortollan Seekers
		subZonesAndFactions[9714] = 2163 -- Seeker's Expedition/Tortollan Seekers
		subZonesAndFactions[9735] = 1133 -- Ar'gorok/Bilgewater Cartel
		subZonesAndFactions[9747] = 72 -- Warfront: The Battle for Stromgarde (Refuge Pointe)/Stormwind
		subZonesAndFactions[9749] = 70 -- Dabyrie's Farmstead/The Syndicate
		subZonesAndFactions[9750] = 68 -- Hammerfall/Undercity
		subZonesAndFactions[9755] = 47 -- Thandol Span/Ironforge
		subZonesAndFactions[9756] = 68 -- Thoradin's Wall (Horde Warfront)/Undercity
		subZonesAndFactions[9758] = 47 -- Thoradin's Wall (Alliance Warfront)/Ironforge
		subZonesAndFactions[9759] = self:GetFactionID(47, 68) -- Thoradin's Wall/Ironforge or Undercity
		subZonesAndFactions[10006] = 2163 -- House of Jol/Tortollan Seekers
		subZonesAndFactions[10504] = 2164 -- Chamber of Heart (rebuilt)/Champions of Azeroth
		subZonesAndFactions[12905] = 2164 -- Chamber of Heart (scenario)/Champions of Azeroth
		subZonesAndFactions[13539] = 1098 -- Acherus: The Ebon Hold (Class Hall)/Knights of the Ebon Blade
		subZonesAndFactions[10979] = 2413 -- Darkhaven/Court of Harvesters
		subZonesAndFactions[10995] = 2439 -- Halls of Atonement/The Avowed
		subZonesAndFactions[11533] = self.covenantRepID == 2422 and 2422 or 2465 -- Tirna Noch/Night Fae or The Wild Hunt
		subZonesAndFactions[12796] = 2462 -- The Stitchyard/Stitchmasters
		subZonesAndFactions[12876] = 2410 -- Seat of the Primus/The Undying Army
		subZonesAndFactions[12901] = 2462 -- Etheric Vault/Stitchmasters
		subZonesAndFactions[13346] = 2462 -- Body Banks/Stitchmasters
		subZonesAndFactions[13347] = 2462 -- Thread House/Stitchmasters
		subZonesAndFactions[13348] = 2462 -- Amputory/Stitchmasters
		subZonesAndFactions[13367] = self.covenantRepID == 2422 and 2422 or 2465 -- Queen's Conservatory/Night Fae or The Wild Hunt
		subZonesAndFactions[13414] = 2413 -- The Sinposium/Court of Harvesters
		subZonesAndFactions[13515] = 2407 -- Seat of the Archon: Font of Fealty/The Ascended
		subZonesAndFactions[13555] = 2462 -- Sixfold Recluse/Stitchmasters
		subZonesAndFactions[13625] = 2472 -- Keeper's Respite/The Archivists' Codex
		subZonesAndFactions[13652] = 2472 -- Reliquarty of Rememberance/The Archivists' Codex
		subZonesAndFactions[13691] = 2472 -- Chamber of Knowledge/The Archivists' Codex
		subZonesAndFactions[13692] = 2472 -- Chamber of Wisdom/The Archivists' Codex
		subZonesAndFactions[13587] = 2526 -- Winterpelt Hollow/Winterpelt Furbolg
		subZonesAndFactions[13710] = 2511 -- Uktulut Backwater/Iskaara Tuskarr
		subZonesAndFactions[13725] = 2507 -- Life Vault Ruins/Dragonscale Expedition
		subZonesAndFactions[13729] = 2507 -- Crumbling Life Archway/Dragonscale Expedition
		subZonesAndFactions[13732] = 2507 -- Dragonscale Basecamp/Dragonscale Expedition
		subZonesAndFactions[13733] = 2507 -- Wild Preserve/Dragonscale Expedition
		subZonesAndFactions[13739] = 2517 -- Obsidian Bulwark/Wrathion
		subZonesAndFactions[13766] = 2507 -- Nelthazan Ruins/Dragonscale Expedition
		subZonesAndFactions[13767] = 2507 -- Emberwatch/Dragonscale Expedition
		subZonesAndFactions[13782] = 2520 -- Nokhudon Hold/Clan Nokhud
		subZonesAndFactions[13801] = 2507 -- Tyrhold/Dragonscale Expedition
		subZonesAndFactions[13802] = 2507 -- Tyrhold Reservoir/Dragonscale Expedition
		subZonesAndFactions[13817] = 989 -- Shifting Sands/Keepers of Time
		subZonesAndFactions[13818] = 989 -- Temporal Conflux/Keepers of Time
		subZonesAndFactions[13822] = 989 -- The Flowing Forest/Keepers of Time
		subZonesAndFactions[13825] = 1090 -- Azure Archives/Kirin Tor
		subZonesAndFactions[13833] = 2507 -- Shiverweb Vale/Dragonscale Expedition
		subZonesAndFactions[13834] = 1090 -- Camp Antonidas/Kirin Tor
		subZonesAndFactions[13835] = 2550 -- Cobalt Assembly/Cobalt Assembly
		subZonesAndFactions[13837] = 2511 -- Iskaara/Iskaara Tuskarr
		subZonesAndFactions[13851] = 2550 -- Cobalt Library/Cobalt Assembly
		subZonesAndFactions[13859] = 2507 -- Camp Nowhere/Dragonscale Expedition
		subZonesAndFactions[13861] = 2507 -- Bluefeather Cliffs/Dragonscale Expedition
		subZonesAndFactions[13886] = 2507 -- Whaler's Nook/Dragonscale Expedition
		subZonesAndFactions[13888] = 2507 -- Three-Falls Lookout/Dragonscale Expedition
		subZonesAndFactions[13895] = 2507 -- Theron's Watch/Dragonscale Expedition
		subZonesAndFactions[13934] = 1090 -- Rhonin's Shield/Kirin Tor
		subZonesAndFactions[13939] = 2507 -- Wingrest Embassy/Dragonscale Expedition
		subZonesAndFactions[13941] = 2518 -- Obsidian Throne/Sabellian
		subZonesAndFactions[14017] = 2510 -- Vakthros Summit/Valdrakken Accord
		subZonesAndFactions[14020] = 2510 -- Lundedane/Valdrakken Accord
		subZonesAndFactions[14079] = 2510 -- Lilac Ramble/Valdrakken Accord
		subZonesAndFactions[14089] = 2510 -- Vakthros/Valdrakken Accord
		subZonesAndFactions[14155] = 2511 -- Morqut Islet/Iskaara Tuskarr
		subZonesAndFactions[14429] = 2511 -- The Filled Bowl/Iskaara Tuskarr
		subZonesAndFactions[14430] = 1090 -- Camp Antonidas: Mage's Rest/Kirin Tor
		subZonesAndFactions[14432] = 2507 -- The Missing Hinge Inn/Dragonscale Expedition
		subZonesAndFactions[14437] = 2550 -- Training Grounds/Cobalt Assembly
		subZonesAndFactions[14438] = 2544 -- Khadin's Cave/Artisan's Consortium
		subZonesAndFactions[14758] = 2570 -- Arathi's End/Hallowfall Arathi
		subZonesAndFactions[14774] = 1090 -- Tranquil Strand/Kirin Tor
		subZonesAndFactions[14766] = 2570 -- Wildcamp Ul'ar/Hallowfall Arathi
		subZonesAndFactions[14945] = 1090 -- Faerin's Advance/Kirin Tor
		subZonesAndFactions[14958] = 2570 -- Wildcamp Or'lay/Hallowfall Arathi
		subZonesAndFactions[15329] = 2640 -- Delver's Headquarters/Brann Bronzebeard
		subZonesAndFactions[15526] = 2653 -- Sanity's Rest/The Cartels of Undermine
		subZonesAndFactions[15528] = 2653 -- Gutterville/The Cartels of Undermine
		subZonesAndFactions[15958] = 2770 -- Masters' Perch/Slayer's Duellum
		subZonesAndFactions[15994] = 2712 -- Sunsail Anchorage/Blood Knights
		subZonesAndFactions[15997] = 2714 -- Saltheril's Haven/Saints of the Row
		subZonesAndFactions[16050] = 2713 -- Farstrider Enclave/Farstriders
		subZonesAndFactions[16052] = 2696 -- Amani Pass/Amani Tribe
		subZonesAndFactions[16056] = 68 -- Ruins of Deathholme/Undercity
		subZonesAndFactions[16062] = 2713 -- Lake Elrendar/Farstriders
		subZonesAndFactions[16067] = 2713 -- Farstrider Hold/Farstriders
		subZonesAndFactions[16068] = 2711 -- Stillwhisper Pond/Magisters
		subZonesAndFactions[16071] = 2711 -- Goldenbough Pass/Magisters
		subZonesAndFactions[16087] = 2713 -- Farstrider Square/Farstriders
		subZonesAndFactions[16173] = 911 -- Sunstrider Isle/Silvermoon City
		subZonesAndFactions[16426] = 1094 -- Silverglade/The Silver Covenant
	end

	-- Unknown area IDs are omitted safely; ordered localization preserves duplicate-name precedence.
	local localized = {}
	for _, areaID in ipairs(areaOrder) do
		local name = C_Map.GetAreaInfo(areaID)
		if name then localized[name] = subZonesAndFactions[areaID] end
	end
	return localized
end