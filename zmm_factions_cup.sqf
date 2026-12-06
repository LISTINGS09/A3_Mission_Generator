/*
ZMM_<side>_FactionName = "";
ZMM_<side>_Flag = ["FlagCarrierRU", "\\ca\data\flag_rus_co.paa"];
ZMM_<side>_Man = [""];
ZMM_<side>_Man_SF = [""];
ZMM_<side>_Truck = [""];
ZMM_<side>_Util = [""];
ZMM_<side>_Light = [""];
ZMM_<side>_Medium = [""];
ZMM_<side>_Heavy = [""];
ZMM_<side>_Boat = [""];
ZMM_<side>_Air = [""];
ZMM_<side>_Para = [""];
ZMM_<side>_CasH = [""];
ZMM_<side>_CasP = [""];
ZMM_<side>_Convoy = ["","",""];
ZMM_<side>_Static = [""];
ZMM_<side>_Mortar = [""];
*/

// Choose West Faction
// ZMM_WEST_Flag = ["Flag_Blue_F", "\A3\Data_F\Flags\Flag_blue_CO.paa"];
switch (missionNamespace getVariable ["f_param_factionWest",-1]) do {
	case 1: {
		// WEST - Ukraine - AFU
		ZMM_WEST_FactionName = "Ukraine (AFU)";
		ZMM_WEST_Flag = ["FlagCarrierCDFEnsign_EP1", "\ca\Ca_E\data\flag_cdf_co.paa"];
		ZMM_WEST_Man = ["CUP_B_AFU_Soldier_Rifleman","CUP_B_AFU_Soldier_Medic","CUP_B_AFU_Soldier_Rifleman","CUP_B_AFU_Soldier_Autorifleman","CUP_B_AFU_Soldier_Rifleman","CUP_B_AFU_Soldier_ATSpecialist","CUP_B_AFU_Soldier_Rifleman","CUP_B_AFU_Soldier_Rifleman_AT","CUP_B_AFU_Soldier_Rifleman","CUP_B_AFU_Soldier_Machinegunner","CUP_B_AFU_Soldier_Rifleman","CUP_B_AFU_Soldier_Grenadier"];
		ZMM_WEST_Truck = ["CUP_B_Ural_AFU"];
		ZMM_WEST_Util = ["CUP_B_Ural_Reammo_AFU","CUP_B_Ural_Refuel_AFU","CUP_B_Ural_Repair_AFU"];
		ZMM_WEST_Light = ["CUP_B_nM1151_ogpk_m240_AFU","CUP_B_nM1151_ogpk_mk19_AFU"];
		ZMM_WEST_Medium = ["CUP_B_BTR60_AFU"];
		ZMM_WEST_Heavy = ["CUP_B_M1A1_TUSK_AFU"];
		ZMM_WEST_Air = ["CUP_B_Mi24_D_Dynamic_AFU","CUP_B_Mi17_AFU"];
		ZMM_WEST_CasH = ["CUP_B_Mi24_D_Dynamic_AFU"];
		ZMM_WEST_CasP = ["CUP_B_L39_CZ"];
		ZMM_WEST_Convoy = ["CUP_B_nM1151_ogpk_m240_AFU","CUP_B_nM1151_Unarmed_AFU","CUP_B_BTR60_AFU"];
		ZMM_WEST_Static = ["CUP_B_M2StaticMG_AFU"];
	};
	case 2: {
		// WEST - Ukraine - IDLU
		ZMM_WEST_FactionName = "Ukraine (IDLU)";
		ZMM_WEST_Flag = ["FlagCarrierCDFEnsign_EP1", "\ca\Ca_E\data\flag_cdf_co.paa"];
		ZMM_WEST_Man = ["CUP_B_ILDU_Soldier_RiflemanFR","CUP_B_ILDU_Soldier_ATSpecialistUSA","CUP_B_ILDU_Soldier_RiflemanUS","CUP_B_ILDU_Soldier_MedicGB","CUP_B_ILDU_Soldier_ARUS","CUP_B_ILDU_Soldier_MarksmanDE","CUP_B_ILDU_Soldier_MachinegunnerCZ","CUP_B_ILDU_Soldier_TeamleaderUS"];
		ZMM_WEST_Truck = ["CUP_B_Ural_AFU"];
		ZMM_WEST_Util = ["CUP_B_Ural_Reammo_AFU","CUP_B_Ural_Refuel_AFU","CUP_B_Ural_Repair_AFU"];
		ZMM_WEST_Light = [["CUP_M1240_OGPK_M2_AFU","[_grpVeh,['Ukraine_Green',1]] call BIS_fnc_initVehicle;"],["CUP_M1240_OGPK_M240_AFU","[_grpVeh,['Ukraine_Green',1]] call BIS_fnc_initVehicle;"],["CUP_M1240_OGPK_Mk19_AFU","[_grpVeh,['Ukraine_Green',1]] call BIS_fnc_initVehicle;"]];
		ZMM_WEST_Medium = ["CUP_B_M2Bradley_AFU"];
		ZMM_WEST_Heavy = ["CUP_B_M1A1_TUSK_AFU"];
		ZMM_WEST_Air = ["CUP_B_Mi24_D_Dynamic_AFU","CUP_B_Mi17_AFU"];
		ZMM_WEST_CasH = ["CUP_B_Mi24_D_Dynamic_AFU"];
		ZMM_WEST_CasP = ["CUP_B_L39_CZ"];
		ZMM_WEST_Convoy = ["CUP_M1240_OGPK_M2_AFU","CUP_M1240_AFU","CUP_B_Leopard2A6Green_UA"];
		ZMM_WEST_Static = ["CUP_B_M2StaticMG_AFU"];
	};
	case 3: {
		// WEST - Ukraine - TDF
		ZMM_WEST_FactionName = "Ukraine (TDF)";
		ZMM_WEST_Flag = ["FlagCarrierCDFEnsign_EP1", "\ca\Ca_E\data\flag_cdf_co.paa"];
		ZMM_WEST_Man = ["CUP_B_TDF_Soldier_Rifleman_AKM","CUP_B_TDF_Soldier_Medic","CUP_B_TDF_Soldier_Rifleman_PSO","CUP_B_TDF_Soldier_ATSpecialist","CUP_B_TDF_Soldier_Grenadier","CUP_B_TDF_Soldier_Rifleman_AKM","CUP_B_TDF_Soldier_Rifleman_AT","CUP_B_TDF_Solider_TeamLeader"];
		ZMM_WEST_Truck = ["CUP_B_Ural_AFU"];
		ZMM_WEST_Util = ["CUP_B_Ural_Reammo_AFU","CUP_B_Ural_Refuel_AFU","CUP_B_Ural_Repair_AFU"];
		ZMM_WEST_Light = ["CUP_B_UAZ_MG_AFU","CUP_B_UAZ_AGS30_AFU","CUP_B_UAZ_SPG9_AFU"];
		ZMM_WEST_Medium = ["CUP_B_BTR60_AFU"];
		ZMM_WEST_Heavy = ["CUP_B_M1A1_TUSK_AFU"];
		ZMM_WEST_Air = ["CUP_B_Mi24_D_Dynamic_AFU","CUP_B_Mi17_AFU"];
		ZMM_WEST_CasH = ["CUP_B_Mi24_D_Dynamic_AFU"];
		ZMM_WEST_CasP = ["CUP_B_L39_CZ"];
		ZMM_WEST_Convoy = ["CUP_B_nM1151_ogpk_m240_AFU","CUP_B_nM1151_Unarmed_AFU","CUP_B_BTR60_AFU"];
		ZMM_WEST_Static = ["CUP_B_M2StaticMG_AFU"];
	};
	case 4: {
		// WEST - Czech - Woodland
		ZMM_WEST_FactionName = "Czech (Woodland)";
		ZMM_WEST_Flag = ["FlagCarrierCzechRepublic_EP1", "\ca\Ca_E\data\flag_cz_co.paa"];
		ZMM_WEST_Man = ["CUP_B_CZ_Soldier_AR_WDL","CUP_B_CZ_Soldier_805_WDL","CUP_B_CZ_Soldier_AT_WDL","CUP_B_CZ_Soldier_805_WDL","CUP_B_CZ_Soldier_RPG_WDL","CUP_B_CZ_Soldier_805_WDL","CUP_B_CZ_Soldier_SL_WDL","CUP_B_CZ_Soldier_805_WDL","CUP_B_CZ_Engineer_WDL","CUP_B_CZ_Soldier_805_WDL","CUP_B_CZ_Soldier_805_GL_WDL","CUP_B_CZ_Soldier_MG_WDL"];
		ZMM_WEST_Truck = ["CUP_B_T810_Armed_CZ_WDL"];
		ZMM_WEST_Util = ["CUP_B_T810_Reammo_CZ_WDL","CUP_B_T810_Refuel_CZ_WDL","CUP_B_T810_Repair_CZ_WDL"];
		ZMM_WEST_Light = ["CUP_B_Dingo_GL_CZ_Wdl","CUP_B_Dingo_CZ_Wdl"];
		ZMM_WEST_Medium = ["CUP_B_BRDM2_CZ","CUP_B_BMP2_CZ"];
		ZMM_WEST_Heavy = ["CUP_B_T72_CZ"];
		ZMM_WEST_Air = ["CUP_B_Mi35_Dynamic_CZ_Dark","CUP_B_Mi171Sh_Unarmed_ACR"];
		ZMM_WEST_CasH = ["CUP_B_Mi35_Dynamic_CZ_Dark"];
		ZMM_WEST_CasP = ["CUP_B_L39_CZ"];
		ZMM_WEST_Convoy = ["CUP_B_Dingo_GL_CZ_Wdl","CUP_B_T810_Unarmed_CZ_WDL","CUP_B_BTR60_AFU"];
		ZMM_WEST_Static = ["CUP_B_DSHKM_ACR"];
	};
	case 5: {
		// WEST - Czech - Desert
		ZMM_WEST_FactionName = "Czech (Desert)";
		ZMM_WEST_Flag = ["FlagCarrierCzechRepublic_EP1", "\ca\Ca_E\data\flag_cz_co.paa"];
		ZMM_WEST_Man = ["CUP_B_CZ_Soldier_AT_DES","CUP_B_CZ_Soldier_DES","CUP_B_CZ_Soldier_SL_DES","CUP_B_CZ_Soldier_DES","CUP_B_CZ_Soldier_805_GL_DES","CUP_B_CZ_Soldier_DES","CUP_B_CZ_Soldier_Marksman_DES","CUP_B_CZ_Soldier_DES","CUP_B_CZ_Soldier_MG_DES"];
		ZMM_WEST_Truck = ["CUP_B_T810_Armed_CZ_DES"];
		ZMM_WEST_Util = ["CUP_B_T810_Reammo_CZ_DES","CUP_B_T810_Refuel_CZ_DES","CUP_B_T810_Repair_CZ_DES"];
		ZMM_WEST_Light = ["CUP_B_Dingo_GL_CZ_Des","CUP_B_Dingo_CZ_Des"];
		ZMM_WEST_Medium = ["CUP_B_BRDM2_CZ_Des","CUP_B_BMP2_CZ_Des"];
		ZMM_WEST_Heavy = [["CUP_B_T72_CDF","[_grpVeh,['TKA',1]] call BIS_fnc_initVehicle;"]];
		ZMM_WEST_Air = ["CUP_B_Mi35_Dynamic_CZ_Des","CUP_B_Mi171Sh_Unarmed_ACR"];
		ZMM_WEST_CasH = ["CUP_B_Mi35_Dynamic_CZ_Des"];
		ZMM_WEST_CasP = ["CUP_B_L39_CZ_GREY"];
		ZMM_WEST_Convoy = ["CUP_B_Dingo_GL_CZ_Des","CUP_B_T810_Unarmed_CZ_DES","CUP_B_BTR60_AFU"];
		ZMM_WEST_Static = ["CUP_B_DSHKM_ACR"];
	};
	case 6: {
		// WEST - BAF - Woodland
		ZMM_WEST_FactionName = "BAF (Woodland)";
		ZMM_WEST_Flag = ["Flag_UK_F", "\A3\Data_F\Flags\Flag_uk_CO.paa"];
		ZMM_WEST_Man = ["CUP_B_BAF_Soldier_Rifleman_DPM","CUP_B_BAF_Soldier_Marksman_DPM","CUP_B_BAF_Soldier_Rifleman_DPM","CUP_B_BAF_Soldier_AA_DPM","CUP_B_BAF_Soldier_Rifleman_DPM","CUP_B_BAF_Soldier_RiflemanAT_DPM","CUP_B_BAF_Soldier_Rifleman_DPM","CUP_B_BAF_Soldier_RiflemanLAT_DPM","CUP_B_BAF_Soldier_Rifleman_DPM","CUP_B_BAF_Soldier_HeavyGunner_DPM","CUP_B_BAF_Soldier_Rifleman_DPM","CUP_B_BAF_Soldier_Engineer_DPM"];
		ZMM_WEST_Truck = ["CUP_B_MTVR_BAF_WOOD"];
		ZMM_WEST_Util = ["CUP_B_MTVR_Repair_BAF_WOOD","CUP_B_MTVR_Refuel_BAF_WOOD","CUP_B_MTVR_Ammo_BAF_WOOD"];
		ZMM_WEST_Light = ["CUP_B_Jackal2_L2A1_GB_W","CUP_B_Mastiff_HMG_GB_W","CUP_B_Ridgback_GMG_GB_W","CUP_B_Ridgback_HMG_GB_W"];
		ZMM_WEST_Medium = ["CUP_B_MCV80_GB_W","CUP_B_FV510_GB_W"];
		ZMM_WEST_Heavy = ["CUP_B_Challenger2_Woodland_BAF"];
		ZMM_WEST_Air = ["CUP_B_SA330_Puma_HC1_BAF","CUP_B_MH47E_GB"];
		ZMM_WEST_Para = ["CUP_B_C130J_GB"];
		ZMM_WEST_CasH = ["CUP_B_AH1_DL_BAF"];
		ZMM_WEST_CasP = ["CUP_B_F35B_BAF","CUP_B_GR9_DYN_GB"];
		ZMM_WEST_Convoy = ["CUP_B_MCV80_GB_W","CUP_B_LR_Transport_GB_W","CUP_B_FV510_GB_W"];
		ZMM_WEST_Static = ["CUP_B_L111A1_BAF_WDL"];
	};
	case 7: {
		// WEST - BAF - Desert
		ZMM_WEST_FactionName = "BAF (Desert)";
		ZMM_WEST_Flag = ["Flag_UK_F", "\A3\Data_F\Flags\Flag_uk_CO.paa"];
		ZMM_WEST_Man = ["CUP_B_BAF_Soldier_Rifleman_DDPM","CUP_B_BAF_Soldier_RiflemanAT_DDPM","CUP_B_BAF_Soldier_Rifleman_DDPM","CUP_B_BAF_Soldier_RiflemanLAT_DDPM","CUP_B_BAF_Soldier_Rifleman_DDPM","CUP_B_BAF_Soldier_Marksman_DDPM","CUP_B_BAF_Soldier_Rifleman_DDPM","CUP_B_BAF_Soldier_AutoRifleman_DDPM","CUP_B_BAF_Soldier_Rifleman_DDPM","CUP_B_BAF_Soldier_Medic_DDPM","CUP_B_BAF_Soldier_Rifleman_DDPM","CUP_B_BAF_Soldier_Mine_DDPM","CUP_B_BAF_Soldier_Rifleman_DDPM","CUP_B_BAF_Soldier_HeavyGunner_DDPM"];
		ZMM_WEST_Truck = ["CUP_B_MTVR_BAF_DES"];
		ZMM_WEST_Util = ["CUP_B_MTVR_Repair_BAF_DES","CUP_B_MTVR_Refuel_BAF_DES","CUP_B_MTVR_Ammo_BAF_DESD"];
		ZMM_WEST_Light = ["CUP_B_Jackal2_L2A1_GB_D","CUP_B_Mastiff_HMG_GB_D","CUP_B_Ridgback_GMG_GB_D","CUP_B_Ridgback_HMG_GB_D"];
		ZMM_WEST_Medium = ["CUP_B_MCV80_GB_D","CUP_B_FV510_GB_D"];
		ZMM_WEST_Heavy = ["CUP_B_Challenger2_Desert_BAF"];
		ZMM_WEST_Air = ["CUP_B_SA330_Puma_HC1_BAF","CUP_B_MH47E_GB"];
		ZMM_WEST_Para = ["CUP_B_C130J_Cargo_GB"];
		ZMM_WEST_CasH = ["CUP_B_AH1_DL_BAF"];
		ZMM_WEST_CasP = ["CUP_B_F35B_BAF","CUP_B_GR9_DYN_GB"];
		ZMM_WEST_Convoy = ["CUP_B_MCV80_GB_W","CUP_B_LR_Transport_GB_W","CUP_B_FV510_GB_W"];
		ZMM_WEST_Static = ["CUP_B_L111A1_BAF_WDL"];
	};
	case 8: {
		ZMM_WEST_FactionName = "US Army (Desert)";
		ZMM_WEST_Flag = ["FlagCarrierUSA", "\ca\data\flag_usa_co.paa"];
		ZMM_WEST_Man = ["CUP_B_US_Soldier_OEFCP","CUP_B_US_Soldier_LAT_OEFCP","CUP_B_US_Soldier_OEFCP","CUP_B_US_Soldier_ACOG_OEFCP","CUP_B_US_Soldier_OEFCP","CUP_B_US_Soldier_GL_OEFCP","CUP_B_US_Soldier_OEFCP","CUP_B_US_Soldier_MG_OEFCP","CUP_B_US_Soldier_OEFCP","CUP_B_US_Soldier_AR_OEFCP","CUP_B_US_Soldier_OEFCP","CUP_B_US_Soldier_AT_OEFCP","CUP_B_US_Soldier_OEFCP","CUP_B_US_Soldier_Marksman_OEFCP"];
		ZMM_WEST_Man_SF = ["CUP_B_US_SpecOps","CUP_B_US_SpecOps_M14","CUP_B_US_SpecOps","CUP_B_US_SpecOps_SD","CUP_B_US_SpecOps","CUP_B_US_SpecOps_MG","CUP_B_US_SpecOps_SD","CUP_B_US_SpecOps_M"];
		ZMM_WEST_Truck = ["CUP_B_MTVR_USA"];
		ZMM_WEST_Util = ["rhsusf_M977A4_AMMO_usarmy_wd","rhsusf_M977A4_REPAIR_usarmy_wd","rhsusf_M978A4_usarmy_wd"];
		ZMM_WEST_Light = ["CUP_B_nM1151_ogpk_m2_USA_DES","CUP_B_nM1151_ogpk_m240_USA_DES","CUP_B_nM1151_ogpk_mk19_USA_DES"];
		ZMM_WEST_Medium = ["CUP_B_M1126_ICV_M2_Desert","CUP_B_M1126_ICV_MK19_Desert","CUP_B_M3BradleyCFV_USA_D","CUP_B_M113A3_desert_USA"];
		ZMM_WEST_Heavy = ["CUP_B_M1A1SA_Desert_US_Army","CUP_B_M1A2C_Desert_US_Army","CUP_B_M1A2SEP_Desert_US_Army"];
		ZMM_WEST_Air = ["CUP_B_UH60M_US"];
		ZMM_WEST_Para = ["CUP_B_C130J_USMC"];
		ZMM_WEST_CasH = ["CUP_B_AH64_DL_USA"];
		ZMM_WEST_CasP = ["CUP_B_A10_DYN_USA"];
		ZMM_WEST_Convoy = ["rhsusf_m1025_w_m2","CUP_B_nM1151_Unarmed_USA_DES","rhsusf_stryker_m1126_m2_wd"];
		ZMM_WEST_Static = ["CUP_B_M2StaticMG_US"];
	};
	default {
		ZMM_WEST_FactionName = "US Army (Woodland)";
		ZMM_WEST_Flag = ["FlagCarrierUSA", "\ca\data\flag_usa_co.paa"];
		ZMM_WEST_Man = ["CUP_B_US_Soldier_OCP","CUP_B_US_Soldier_ACOG_OCP","CUP_B_US_Soldier_OCP","CUP_B_US_Soldier_LAT_OCP","CUP_B_US_Soldier_OCP","CUP_B_US_Soldier_Marksman_EBR_OCP","CUP_B_US_Soldier_OCP","CUP_B_US_Soldier_MG_OCP","CUP_B_US_Soldier_OCP","CUP_B_US_Soldier_GL_OCP","CUP_B_US_Soldier_OCP","CUP_B_US_Soldier_AT_OCP"];
		ZMM_WEST_Man_SF = ["CUP_B_US_SpecOps","CUP_B_US_SpecOps_M14","CUP_B_US_SpecOps","CUP_B_US_SpecOps_SD","CUP_B_US_SpecOps","CUP_B_US_SpecOps_MG","CUP_B_US_SpecOps_SD","CUP_B_US_SpecOps_M"];
		ZMM_WEST_Truck = ["CUP_B_MTVR_USMC"];
		ZMM_WEST_Util = ["CUP_B_MTVR_Ammo_USMC","CUP_B_MTVR_Refuel_USMC","CUP_B_MTVR_Repair_USMC"];
		ZMM_WEST_Light = ["CUP_B_nM1151_ogpk_m2_USA_WDL","CUP_B_nM1151_ogpk_m240_USA_WDL","CUP_B_nM1151_ogpk_mk19_USA_WDL"];
		ZMM_WEST_Medium = ["CUP_B_M1126_ICV_M2_Woodland","CUP_B_M1126_ICV_MK19_Woodland","CUP_B_M2Bradley_USA_W","CUP_B_M113A3_USA"];
		ZMM_WEST_Heavy = ["CUP_B_M1A1SA_Woodland_US_Army","CUP_B_M1A2SEP_Woodland_US_Army","CUP_B_M1A2C_Woodland_US_Army"];
		ZMM_WEST_Air = ["CUP_B_UH60M_US"];
		ZMM_WEST_Para = ["CUP_B_C130J_USMC"];
		ZMM_WEST_CasH = ["CUP_B_AH64_DL_USA"];
		ZMM_WEST_CasP = ["CUP_B_A10_DYN_USA"];
		ZMM_WEST_Convoy = ["CUP_B_nM1025_M2_USA_WDL","CUP_B_nM1151_Unarmed_USA_WDL","CUP_B_M2Bradley_USA_W"];
		ZMM_WEST_Static = ["CUP_B_M2StaticMG_US"];
	};
};

// Choose East Faction
// ZMM_EAST_Flag = ["Flag_Red_F", "\A3\Data_F\Flags\Flag_red_CO.paa"];
switch (missionNamespace getVariable ["f_param_factionEast",-1]) do {
	case 1: {
		ZMM_EAST_FactionName = "Russian Modern Ratnik (Summer)";
		ZMM_EAST_Flag = ["FlagCarrierRU", "\\ca\data\flag_rus_co.paa"];
		ZMM_EAST_Man = ["CUP_O_RUS_M_Soldier_Ratnik_Summer","UP_O_RUS_M_Soldier_LAT_Ratnik_Summer","CUP_O_RUS_M_Soldier_Ratnik_Summer","CUP_O_RUS_M_Soldier_AT_Ratnik_Summer","CUP_O_RUS_M_Soldier_Ratnik_Summer","CUP_O_RUS_M_Soldier_AA_Ratnik_Summer","CUP_O_RUS_M_Soldier_Ratnik_Summer","CUP_O_RUS_M_Soldier_AR_Ratnik_Summer","CUP_O_RUS_M_Soldier_Ratnik_Summer","CUP_O_RUS_M_Soldier_Marksman_Ratnik_Summer","CUP_O_RUS_M_Soldier_Ratnik_Summer","CUP_O_RUS_M_Soldier_MG_Ratnik_Summer"];
		ZMM_EAST_Man_SF = ["CUP_O_RUS_M_Recon_Rifleman_Gorka_EMR","CUP_O_RUS_M_Recon_MG_Gorka_EMR","CUP_O_RUS_M_Recon_Rifleman_Gorka_EMR","CUP_O_RUS_M_Recon_LAT_Gorka_EMR","CUP_O_RUS_M_Recon_Rifleman_Gorka_EMR","CUP_O_RUS_M_Recon_Sharpshooter_Gorka_EMR","CUP_O_RUS_M_Recon_Rifleman_Gorka_EMR","CUP_O_RUS_M_Recon_GL_Gorka_EMR","CUP_O_RUS_M_Recon_Rifleman_Gorka_EMR","CUP_O_RUS_M_Recon_Marksman_Gorka_EMR"];
		ZMM_EAST_Truck = ["CUP_O_Kamaz_6396_covered_RUS_M"];
		ZMM_EAST_Util = ["CUP_O_Kamaz_6396_fuel_RUS_M","CUP_O_Kamaz_6396_medical_RUS_M","CUP_O_Kamaz_6396_repair_RUS_M","CUP_O_Kamaz_6396_ammo_RUS_M"];
		ZMM_EAST_Light = ["CUP_O_Tigr_M_233114_PK_RU","CUP_O_Tigr_M_233114_KORD_RU","CUP_O_BRDM2_RUS"];
		ZMM_EAST_Medium = ["CUP_O_BTR80_GREEN_RU","CUP_O_BTR80A_CAMO_RU","CUP_O_BMP3_RU"];
		ZMM_EAST_Heavy = ["CUP_O_T90M_CAMO_RU"];
		ZMM_EAST_Air = ["CUP_O_Mi8AMT_RU"];
		ZMM_EAST_CasH = ["CUP_O_Ka52_RU"];
		ZMM_EAST_CasP = ["CUP_O_SU34_RU"];
		ZMM_EAST_Convoy = ["CUP_O_Tigr_M_233114_KORD_RU","CUP_O_GAZ_Vodnik_Unarmed_RU","CUP_O_BMP3_RU"];
		ZMM_EAST_Static = ["CUP_O_DSHKM_TK_INS"];
		ZMM_EAST_Mortar = ["CUP_O_2b14_82mm_RUS_M_Summer"];
	};
	case 2: {
		ZMM_EAST_FactionName = "Russian Modern Ratnik (Autumn)";
		ZMM_EAST_Flag = ["FlagCarrierRU", "\\ca\data\flag_rus_co.paa"];
		ZMM_EAST_Man = ["CUP_O_RUS_M_Soldier_Ratnik_Autumn","CUP_O_RUS_M_Soldier_LAT_Ratnik_Autumn","CUP_O_RUS_M_Soldier_Ratnik_Autumn","CUP_O_RUS_M_Soldier_Marksman_Ratnik_Autumn","CUP_O_RUS_M_Soldier_Ratnik_Autumn","CUP_O_RUS_M_Soldier_AT_Ratnik_Autumn","CUP_O_RUS_M_Soldier_Ratnik_Autumn","CUP_O_RUS_M_Soldier_AA_Ratnik_Autumn","CUP_O_RUS_M_Soldier_Ratnik_Autumn","CUP_O_RUS_M_Soldier_MG_Ratnik_Autumn","CUP_O_RUS_M_Soldier_Ratnik_Autumn","CUP_O_RUS_M_Soldier_GL_Ratnik_Autumn","CUP_O_RUS_M_Soldier_Ratnik_Autumn","CUP_O_RUS_M_Soldier_Exp_Ratnik_Autumn"];
		ZMM_EAST_Man_SF = ["CUP_O_RUS_M_Recon_Rifleman_Gorka_Khaki","CUP_O_RUS_M_Recon_LAT_Gorka_Khaki","CUP_O_RUS_M_Recon_Rifleman_Gorka_Khaki","CUP_O_RUS_M_Recon_Sharpshooter_Gorka_Khaki","CUP_O_RUS_M_Recon_Rifleman_Gorka_Khaki","CUP_O_RUS_M_Recon_Marksman_Gorka_Khaki","CUP_O_RUS_M_Recon_Rifleman_Gorka_Khaki","CUP_O_RUS_M_Recon_GL_Gorka_Khaki","CUP_O_RUS_M_Recon_Rifleman_Gorka_Khaki","CUP_O_RUS_M_Recon_MG_Gorka_Khaki"];
		ZMM_EAST_Truck = ["CUP_O_Kamaz_6396_covered_RUS_M"];
		ZMM_EAST_Util = ["CUP_O_Tigr_233014_DESERT_PK_RU","CUP_O_Tigr_M_233114_DESERT_KORD_RU","CUP_O_Tigr_M_233114_DESERT_PK_RU"];
		ZMM_EAST_Light = ["CUP_O_Tigr_M_233114_PK_RU","CUP_O_Tigr_M_233114_KORD_RU","CUP_O_BRDM2_RUS"];
		ZMM_EAST_Medium = ["CUP_O_BTR80A_DESERT_RU",["CUP_O_BTR90_RU","[_grpVeh,['Russia_Desert',1]] call BIS_fnc_initVehicle;"]];
		ZMM_EAST_Heavy = ["CUP_O_T90M_DESERT_RU"];
		ZMM_EAST_Air = ["CUP_O_Mi8AMT_RU"];
		ZMM_EAST_CasH = ["CUP_O_Ka52_RU"];
		ZMM_EAST_CasP = ["CUP_O_SU34_RU"];
		ZMM_EAST_Convoy = ["CUP_O_Tigr_M_233114_KORD_RU","CUP_O_Tigr_233011_DESERT_RU","CUP_O_BMP3_RU"];
		ZMM_EAST_Static = ["CUP_O_DSHKM_TK_INS"];
		ZMM_EAST_Mortar = ["CUP_O_2b14_82mm_RUS_M_Summer"];
	};
	case 3: {
		ZMM_EAST_FactionName = "Russian TTsKO";
		ZMM_EAST_Flag = ["FlagCarrierRU", "\\ca\data\flag_rus_co.paa"];
		ZMM_EAST_Man = ["CUP_O_RU_Soldier","CUP_O_RU_Soldier_AT","CUP_O_RU_Soldier","CUP_O_RU_Soldier_LAT","CUP_O_RU_Soldier","CUP_O_RU_Soldier_AA","CUP_O_RU_Soldier","CUP_O_RU_Soldier_SL","CUP_O_RU_Soldier","CUP_O_RU_Engineer","CUP_O_RU_Soldier","CUP_O_RU_Soldier_AR","UP_O_RU_Soldier","CUP_O_RU_Soldier_Marksman"];
		ZMM_EAST_Man_SF = ["CUP_O_RUS_SpecOps_Autumn","CUP_O_RUS_SpecOps_SD_Autumn","CUP_O_RUS_SpecOps_Autumn","CUP_O_RUS_Soldier_GL_Autumn","CUP_O_RUS_SpecOps_Autumn","CUP_O_RUS_Soldier_Marksman_Autumn","CUP_O_RUS_SpecOps_Autumn","CUP_O_RUS_Saboteur_Autumn","CUP_O_RUS_SpecOps_Autumn","CUP_O_RUS_Soldier_TL_Autumn","CUP_O_RUS_SpecOps_Autumn","CUP_O_RUS_SpecOps_Scout_Autumn"];
		ZMM_EAST_Truck = ["CUP_O_Ural_RU"];
		ZMM_EAST_Util = ["CUP_O_Ural_Reammo_RU","CUP_O_Ural_Refuel_RU","CUP_O_Ural_Repair_RU"];
		ZMM_EAST_Light = ["CUP_O_UAZ_AGS30_RU","CUP_O_UAZ_MG_RU"];
		ZMM_EAST_Medium = ["CUP_O_BMP2_RU","CUP_O_BTR90_RU"];
		ZMM_EAST_Heavy = ["CUP_O_T90_RU"];
		ZMM_EAST_Air = ["CUP_O_Mi8AMT_RU"];
		ZMM_EAST_CasH = ["CUP_O_Mi24_V_Dynamic_RU"];
		ZMM_EAST_CasP = ["CUP_O_Su25_Dyn_RU"];
		ZMM_EAST_Convoy = ["CUP_O_UAZ_MG_RU","CUP_O_UAZ_Unarmed_RU","CUP_O_BTR90_RU"];
		ZMM_EAST_Static = ["CUP_O_DSHKM_TK_INS"];
		ZMM_EAST_Mortar = ["CUP_O_2b14_82mm_RUS_M_Summer"];
	};	
	case 4: {
		ZMM_EAST_FactionName = "Sahrani Army";
		ZMM_EAST_Flag = ["Flag_Red_F", "\A3\Data_F\Flags\Flag_red_CO.paa"];
		ZMM_EAST_Man = ["CUP_O_SLA_soldier_desert","CUP_O_SLA_Soldier_AT_desert","CUP_O_SLA_soldier_desert","CUP_O_SLA_Soldier_LAT_desert","CUP_O_SLA_soldier_desert","CUP_O_SLA_Soldier_AA_desert","CUP_O_SLA_soldier_desert","CUP_O_SLA_Sniper_desert","CUP_O_SLA_soldier_desert","CUP_O_SLA_Soldier_MG_desert","CUP_O_SLA_soldier_desert","CUP_O_SLA_Soldier_GL_desert"];
		ZMM_EAST_Man_SF = ["CUP_O_SLA_SpecOps","CUP_O_SLA_SpecOps_MG","CUP_O_SLA_SpecOps","CUP_O_SLA_SpecOps_LAT","CUP_O_SLA_SpecOps","CUP_O_SLA_SpecOps_Demo","CUP_O_SLA_SpecOps","CUP_O_SLA_SpecOps_TL"];
		ZMM_EAST_Truck = ["CUP_O_Ural_SLA"];
		ZMM_EAST_Util = ["CUP_O_Ural_Repair_SLA","CUP_O_Ural_Refuel_SLA","CUP_O_Ural_Reammo_SLA"];
		ZMM_EAST_Light = ["CUP_O_BRDM2_SLA","CUP_O_UAZ_AGS30_SLA","CUP_O_UAZ_MG_SLA","CUP_O_UAZ_SPG9_SLA"];
		ZMM_EAST_Medium = ["CUP_O_BMP2_SLA","CUP_O_BTR80A_SLA","CUP_O_BTR80_SLA"];
		ZMM_EAST_Heavy = ["CUP_O_ZSU23_SLA","CUP_O_T55_SLA","CUP_O_T72_SLA"];
		ZMM_EAST_Air = ["CUP_O_Mi8_SLA_1"];
		ZMM_EAST_Para = ["CUP_O_C47_SLA"];
		ZMM_EAST_CasH = ["CUP_O_Ka50_DL_SLA","CUP_O_Mi24_D_Dynamic_SLA"];
		ZMM_EAST_CasP = ["CUP_O_Su25_Dyn_SLA"];
		ZMM_EAST_Convoy = ["CUP_O_UAZ_AGS30_SLA","CUP_O_UAZ_Unarmed_SLA","CUP_O_BMP2_SLA"];
		ZMM_EAST_Static = ["CUP_O_DSHKM_TK_INS"];
		ZMM_EAST_Mortar = ["CUP_O_2b14_82mm_RUS_M_Summer"];
	};	
	case 5: {
		ZMM_EAST_FactionName = "ChDKZ Rebels";
		ZMM_EAST_Flag = ["Flag_Red_F", "\A3\Data_F\Flags\Flag_red_CO.paa"];
		ZMM_EAST_Man = ["CUP_O_INS_Soldier","CUP_O_INS_Soldier_AK74","CUP_O_INS_Soldier","CUP_O_INS_Soldier_LAT","CUP_O_INS_Soldier","CUP_O_INS_Soldier_AT","CUP_O_INS_Soldier","CUP_O_INS_Sniper","CUP_O_INS_Soldier","CUP_O_INS_Soldier_MG","CUP_O_INS_Soldier","CUP_O_INS_Soldier_GL"];
		ZMM_EAST_Truck = ["CUP_O_Ural_CHDKZ"];
		ZMM_EAST_Util = ["CUP_O_Ural_Reammo_CHDKZ","CUP_O_Ural_Refuel_CHDKZ","CUP_O_Ural_Repair_CHDKZ"];
		ZMM_EAST_Light = ["CUP_O_UAZ_AGS30_CHDKZ","CUP_O_UAZ_MG_CHDKZ","CUP_O_UAZ_SPG9_CHDKZ","CUP_O_BRDM2_CHDKZ"];
		ZMM_EAST_Medium = ["CUP_O_BMP2_CHDKZ","CUP_O_BTR60_CHDKZ"];
		ZMM_EAST_Heavy = ["CUP_O_ZSU23_Afghan_ChDKZ","CUP_O_T55_CHDKZ","CUP_O_T72_CHDKZ"];
		ZMM_EAST_Air = ["CUP_O_Mi8_CHDKZ","CUP_O_Mi8_VIV_CHDKZ"];
		ZMM_EAST_Para = ["CUP_O_C47_SLA"];
		ZMM_EAST_CasH = ["CUP_O_Mi8_CHDKZ"];
		ZMM_EAST_Convoy = ["CUP_O_BRDM2_CHDKZ","CUP_O_UAZ_Unarmed_CHDKZ","CUP_O_BMP2_CHDKZ"];
		ZMM_EAST_Static = ["CUP_O_DSHKM_ChDKZ"];
		ZMM_EAST_Mortar = ["CUP_O_Igla_AA_pod_ChDKZ","CUP_O_ZU23_ChDKZ","CUP_O_2b14_82mm_ChDKZ"];
	};
	case 6: {
		ZMM_EAST_FactionName = "Takistani Army";
		ZMM_EAST_Flag = ["Flag_Red_F", "\A3\Data_F\Flags\Flag_red_CO.paa"];
		ZMM_EAST_Man = ["CUP_O_TK_Soldier","CUP_O_TK_Soldier_LAT","CUP_O_TK_Soldier","CUP_O_TK_Soldier_AT","CUP_O_TK_Soldier","CUP_O_TK_Soldier_AA","CUP_O_TK_Soldier","CUP_O_TK_Soldier_GL","CUP_O_TK_Soldier","CUP_O_TK_Soldier_MG","CUP_O_TK_Soldier","CUP_O_TK_Soldier_M","CUP_O_TK_Soldier","CUP_O_TK_Medic"];
		ZMM_EAST_Man_SF = ["CUP_O_TK_SpecOps","CUP_O_TK_SpecOps_TL","CUP_O_TK_SpecOps","CUP_O_TK_SpecOps_MG","CUP_O_TK_SpecOps"];
		ZMM_EAST_Truck = ["CUP_O_Ural_TKA"];
		ZMM_EAST_Util = ["CUP_O_Ural_Reammo_TKA","CUP_O_Ural_Refuel_TKA","CUP_O_Ural_Repair_TKA"];
		ZMM_EAST_Light = ["CUP_O_UAZ_AGS30_TKA","CUP_O_UAZ_MG_TKA","CUP_O_UAZ_SPG9_TKA","CUP_O_BRDM2_TKA"];
		ZMM_EAST_Medium = ["CUP_O_BMP1_TKA","CUP_O_BMP2_TKA","CUP_O_BTR80_TK","CUP_O_BTR80A_TK","CUP_O_BTR60_TK"];
		ZMM_EAST_Heavy = ["CUP_O_ZSU23_SLA","CUP_O_T55_SLA","CUP_O_T72_SLA"];
		ZMM_EAST_Air = ["CUP_O_Mi17_TK"];
		ZMM_EAST_Para = ["CUP_O_C130J_TKA"];
		ZMM_EAST_CasH = ["CUP_O_Mi24_D_Dynamic_TK"];
		ZMM_EAST_CasP = ["CUP_O_Su25_Dyn_TKA"];
		ZMM_EAST_Convoy = ["CUP_O_BRDM2_TKA","CUP_O_SUV_TKA","CUP_O_BMP2_TKA"];
		ZMM_EAST_Static = ["CUP_O_KORD_high_TK"];
		ZMM_EAST_Mortar = ["CUP_O_Igla_AA_pod_TK","CUP_O_2b14_82mm_TK","CUP_O_ZU23_TK"];
	};		
	case 7: {
		ZMM_EAST_FactionName = "Takistani Militia";
		ZMM_EAST_Flag = ["Flag_Red_F", "\A3\Data_F\Flags\Flag_red_CO.paa"];
		ZMM_EAST_Man = ["CUP_O_TK_INS_Soldier","CUP_O_TK_INS_Soldier_FNFAL","CUP_O_TK_INS_Soldier","CUP_O_TK_INS_Soldier_GL","CUP_O_TK_INS_Soldier_FNFAL","CUP_O_TK_INS_Soldier_MG","CUP_O_TK_INS_Soldier_FNFAL","CUP_O_TK_INS_Soldier_AA","CUP_O_TK_INS_Soldier","CUP_O_TK_INS_Soldier_AT","CUP_O_TK_INS_Soldier","CUP_O_TK_INS_Sniper"];
		ZMM_EAST_Man_SF = ["CUP_O_TK_SpecOps","CUP_O_TK_SpecOps_TL","CUP_O_TK_SpecOps","CUP_O_TK_SpecOps_MG","CUP_O_TK_SpecOps"];
		ZMM_EAST_Truck = ["CUP_O_V3S_Covered_TKM"];
		ZMM_EAST_Util = ["CUP_O_V3S_Rearm_TKM","CUP_O_V3S_Refuel_TKM","CUP_O_V3S_Repair_TKM"];
		ZMM_EAST_Light = ["CUP_O_Hilux_AGS30_TK_INS","CUP_O_Hilux_BMP1_TK_INS","CUP_O_Hilux_btr60_TK_INS","CUP_O_Hilux_DSHKM_TK_INS","CUP_O_Hilux_M2_TK_INS","CUP_O_Hilux_SPG9_TK_INS","CUP_O_Hilux_podnos_TK_INS","CUP_O_Hilux_zu23_TK_INS"];
		ZMM_EAST_Medium = ["CUP_O_BMP1_TKA","CUP_O_BRDM2_TKA"];
		ZMM_EAST_Heavy = ["CUP_O_ZSU23_SLA"];
		ZMM_EAST_Air = ["CUP_O_UH1H_TKA"];
		ZMM_EAST_Para = ["CUP_O_AN2_TK"];
		ZMM_EAST_CasH = ["CUP_O_UH1H_gunship_TKA"];
		ZMM_EAST_Convoy = ["CUP_O_BRDM2_TKA","CUP_O_BTR40_TKM","CUP_O_BMP2_TKA"];
		ZMM_EAST_Static = ["CUP_O_KORD_high_TK"];
		ZMM_EAST_Mortar = ["CUP_O_Igla_AA_pod_TK","CUP_O_2b14_82mm_TK","CUP_O_ZU23_TK"];
	};		
	default {
		ZMM_EAST_FactionName = "Russian EMR";
		ZMM_EAST_Flag = ["FlagCarrierRU", "\\ca\data\flag_rus_co.paa"];
		ZMM_EAST_Man = ["CUP_O_RU_Soldier_EMR","CUP_O_RU_Soldier_LAT_EMR","CUP_O_RU_Soldier_EMR","CUP_O_RU_Soldier_AT_EMR","CUP_O_RU_Soldier_EMR","CUP_O_RU_Soldier_Marksman_EMR","CUP_O_RU_Soldier_EMR","CUP_O_RU_Soldier_GL_EMR","CUP_O_RU_Soldier_EMR","CUP_O_RU_Soldier_MG_EMR"];
		ZMM_EAST_Man_SF = ["CUP_O_RUS_SpecOps_Scout","CUP_O_RUS_SpecOps_SD","CUP_O_RUS_SpecOps","CUP_O_RUS_Commander","CUP_O_RUS_Soldier_Marksman","CUP_O_RUS_Soldier_GL","CUP_O_RUS_Soldier_TL"];
		ZMM_EAST_Truck = ["CUP_O_Ural_RU"];
		ZMM_EAST_Util = ["CUP_O_Ural_Reammo_RU","CUP_O_Ural_Refuel_RU","CUP_O_Ural_Repair_RU"];
		ZMM_EAST_Light = ["CUP_O_UAZ_AGS30_RU","CUP_O_UAZ_MG_RU"];
		ZMM_EAST_Medium = ["CUP_O_BMP2_RU","CUP_O_BTR90_RU"];
		ZMM_EAST_Heavy = ["CUP_O_T72_RU"];
		ZMM_EAST_Air = ["CUP_O_Mi8AMT_RU"];
		ZMM_EAST_CasH = ["CUP_O_Mi24_V_Dynamic_RU"];
		ZMM_EAST_CasP = ["CUP_O_Su25_Dyn_RU"];
		ZMM_EAST_Convoy = ["CUP_O_UAZ_MG_RU","CUP_O_UAZ_Unarmed_RU","CUP_O_BTR90_RU"];
		ZMM_EAST_Static = ["CUP_O_DSHKM_TK_INS"];
		ZMM_EAST_Mortar = ["CUP_O_2b14_82mm_RUS_M_Summer"];
	};
};

// Choose Guer Faction
// ZMM_GUER_Flag = ["Flag_Green_F", "\A3\Data_F\Flags\Flag_green_CO.paa"];
switch (missionNamespace getVariable ["f_param_factionGuer",-1]) do {
	case 1: {
		ZMM_GUER_FactionName = "Private Military Contractor";
		ZMM_GUER_Flag = ["CUP_FlagCarrierIONblack_PMC", "\CUP\BaseConfigs\CUP_BaseConfigs\data\Flags\flag_ion_black_co.paa"];
		ZMM_GUER_Man = ["CUP_I_PMC_Soldier_M4A3","CUP_I_PMC_Soldier_GL","CUP_I_PMC_Soldier","CUP_I_PMC_Soldier_AT","CUP_I_PMC_Soldier_M4A3","CUP_I_PMC_Soldier_MG_PKM","CUP_I_PMC_Sniper","CUP_I_PMC_Soldier","CUP_I_PMC_Bodyguard_AA12","CUP_I_PMC_Soldier_M4A3","CUP_I_PMC_Contractor2"];
		ZMM_GUER_Truck = ["CUP_I_Van_Transport_ION"];
		ZMM_GUER_Util = ["CUP_I_Van_Repair_ION","CUP_I_Van_ammo_ION"];
		ZMM_GUER_Light = ["CUP_I_FENNEK_ION","CUP_I_FENNEK_HMG_ION","CUP_I_nM1025_M2_ION","CUP_I_nM1025_M240_ION","CUP_I_nM1025_Mk19_ION"];
		ZMM_GUER_Medium = ["CUP_I_BTR80_ION"];
		ZMM_GUER_Heavy = ["CUP_I_BTR80A_ION"];
		ZMM_GUER_Air = ["CUP_I_412_Mil_Transport_PMC","CUP_I_Merlin_HC3_PMC_Lux_black"];
		ZMM_GUER_Para = ["CUP_B_C130J_USMC"];
		ZMM_GUER_CasH = ["CUP_I_Mi24_Mk3_ION"];
		ZMM_GUER_Convoy = ["CUP_I_FENNEK_ION","CUP_I_FENNEK_ION","CUP_I_BTR80A_ION"];
		ZMM_GUER_Static = ["CUP_I_M2StaticMG_RACS"];
	};
	case 2: {
		ZMM_GUER_FactionName = "National Party of Chernarus";
		ZMM_GUER_Flag = ["FlagCarrierCDF_EP1", "\ca\Ca_E\data\flag_cr_co.paa"];
		ZMM_GUER_Man = ["CUP_I_GUE_Sniper","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Soldier_LAT","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Soldier_AT","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Soldier_AA2","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Saboteur","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Commander","CUP_I_GUE_Soldier_AR","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Soldier_GL"];
		ZMM_GUER_Truck = ["CUP_V3S_Open_NAPA"];
		ZMM_GUER_Util = ["CUP_I_MTVR_Refuel_RACS","CUP_I_MTVR_Repair_RACS","CUP_I_MTVR_Ammo_RACS"];
		ZMM_GUER_Light = ["CUP_I_BRDM2_NAPA","CUP_I_Hilux_AGS30_NAPA","CUP_I_Hilux_BMP1_NAPA","CUP_I_Hilux_btr60_NAPA","CUP_I_Hilux_DSHKM_NAPA","CUP_I_Hilux_SPG9_NAPA","CUP_I_Hilux_zu23_NAPA"];
		ZMM_GUER_Medium = ["CUP_I_BMP2_NAPA"];
		ZMM_GUER_Heavy = ["CUP_I_T34_NAPA","CUP_I_T55_NAPA","CUP_I_T72_NAPA"];
		ZMM_GUER_Air = ["CUP_I_UH1H_TK_GUE"];
		ZMM_GUER_CasH = ["CUP_I_UH1H_gunship_TK_GUE"];
		ZMM_GUER_Convoy = ["CUP_I_BRDM2_NAPA","CUP_I_BRDM2_HQ_NAPA","CUP_I_BMP2_NAPA"];
		ZMM_GUER_Static = ["CUP_I_DSHKM_NAPA"];
		ZMM_GUER_Mortar = ["CUP_I_2b14_82mm_NAPA"];
	};
	case 3: {
		ZMM_GUER_FactionName = "Sahrani Militia";
		ZMM_GUER_Flag = ["Flag_Green_F", "\A3\Data_F\Flags\Flag_green_CO.paa"];
		ZMM_GUER_Man = ["CUP_I_GUE_Sniper","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Soldier_LAT","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Soldier_AT","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Soldier_AA2","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Saboteur","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Commander","CUP_I_GUE_Soldier_AR","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Soldier_GL"];
		ZMM_GUER_Truck = ["CUP_I_MTVR_RACS"];
		ZMM_GUER_Util = ["CUP_I_MTVR_Refuel_RACS","CUP_I_MTVR_Repair_RACS","CUP_I_MTVR_Ammo_RACS"];
		ZMM_GUER_Light = ["CUP_I_M113A1_RACS","CUP_I_LR_MG_RACS","CUP_M1240_OGPK_M2_RACS","CUP_M1240_OGPK_M240_RACS"];
		ZMM_GUER_Medium = ["CUP_I_M163_Vulcan_RACS","CUP_I_AAV_RACS","CUP_I_LAV25_RACS"];
		ZMM_GUER_Heavy = ["CUP_I_M60A3_TTS_RACS","CUP_B_M1A2SEP_TUSK_RACS","CUP_I_T72_RACS"];
		ZMM_GUER_Air = ["CUP_I_UH1H_gunship_RACS","CUP_I_AH6J_RACS"];
		ZMM_GUER_Para = ["CUP_I_C130J_RACS"];
		ZMM_GUER_CasH = ["CUP_I_JAS39_RACS"];
		ZMM_GUER_Convoy = ["CUP_M1240_OGPK_M2_RACS","CUP_M1240_RACS","CUP_M1240_OGPK_M2_RACS"];
		ZMM_GUER_Static = ["CUP_I_DSHKM_NAPA"];
		ZMM_GUER_Mortar = ["CUP_I_M252_RACS"];
	};
	case 4: {
		ZMM_GUER_FactionName = "Takistani Insurgents";
		ZMM_GUER_Flag = ["Flag_Green_F", "\A3\Data_F\Flags\Flag_green_CO.paa"];
		ZMM_GUER_Man = ["CUP_I_TK_GUE_Soldier","CUP_I_TK_GUE_Soldier_GL","CUP_I_TK_GUE_Guerilla_Enfield","CUP_I_TK_GUE_Soldier_LAT","CUP_I_TK_GUE_Soldier","CUP_I_TK_GUE_Soldier_AT","CUP_I_TK_GUE_Soldier","CUP_I_TK_GUE_Mechanic","CUP_I_TK_GUE_Soldier","CUP_I_TK_GUE_Soldier_MG","CUP_I_TK_GUE_Soldier","CUP_I_TK_GUE_Commander","CUP_I_TK_GUE_Soldier","CUP_I_TK_GUE_Soldier_AK_47S"];
		ZMM_GUER_Truck = ["CUP_I_V3S_Covered_TKG"];
		ZMM_GUER_Util = ["CUP_I_V3S_Refuel_TKG","CUP_I_V3S_Rearm_TKG","CUP_I_V3S_Repair_TKG"];
		ZMM_GUER_Light = ["CUP_I_Hilux_AGS30_TK","CUP_I_Hilux_BMP1_TK","CUP_I_Hilux_btr60_TK","CUP_I_Hilux_DSHKM_TK","CUP_I_Hilux_M2_TK","CUP_I_Hilux_SPG9_TK","CUP_I_Hilux_zu23_TK"];
		ZMM_GUER_Medium = ["CUP_I_BRDM2_TK_Gue","CUP_I_BMP1_TK_GUE"];
		ZMM_GUER_Heavy = ["CUP_I_T34_TK_GUE","CUP_I_T55_TK_GUE"];
		ZMM_GUER_Air = ["CUP_I_UH1H_TK_GUE"];
		ZMM_GUER_Para = ["CUP_O_AN2_TK"];
		ZMM_GUER_CasH = ["CUP_I_UH1H_gunship_TK_GUE"];
		ZMM_GUER_Convoy = ["CUP_I_Hilux_AGS30_TK","CUP_I_Hilux_unarmed_TK","CUP_I_Hilux_BMP1_TK"];
		ZMM_GUER_Static = ["CUP_I_DSHKM_TK_GUE"];
		ZMM_GUER_Mortar = ["CUP_I_2b14_82mm_TK_GUE"];
	};	
	case 5: {
		ZMM_GUER_FactionName = "UN";
		ZMM_GUER_Flag = ["Flag_UNO_F", "\lxws\data_f_lxws\img\flags\flag_una_CO.paa"];
		ZMM_GUER_Man = ["CUP_I_UN_CDF_Soldier_DST","CUP_I_UN_CDF_Soldier_LAT_FST","CUP_I_UN_CDF_Soldier_DST","CUP_I_UN_CDF_Soldier_AT_FST","CUP_I_UN_CDF_Soldier_DST","CUP_I_UN_CDF_Soldier_GL_FST","CUP_I_UN_CDF_Soldier_DST","CUP_I_UN_CDF_Soldier_AR_FST"];
		ZMM_GUER_Truck = ["CUP_I_Ural_UN"];
		ZMM_GUER_Util = ["CUP_I_Ural_Reammo_UN","CUP_I_Ural_Repair_UN"];
		ZMM_GUER_Light = ["CUP_I_UAZ_MG_UN","CUP_I_UAZ_AGS30_UN","CUP_I_UAZ_SPG9_UN","CUP_I_BRDM2_UN"];
		ZMM_GUER_Medium = ["CUP_I_BMP2_UN","CUP_I_BTR80_UN"];
		ZMM_GUER_Heavy = ["CUP_I_BTR80A_UN"];
		ZMM_GUER_Air = ["CUP_I_Mi17_UN"];
		ZMM_GUER_Para = ["CUP_O_AN2_TK"];		
		ZMM_GUER_CasH = ["CUP_I_Mi24_Mk3_UN"];
		ZMM_GUER_Convoy = ["CUP_I_UAZ_MG_UN","CUP_I_BRDM2_UN","CUP_I_BTR80A_UN"];
		ZMM_GUER_Static = ["CUP_I_DSHKM_TK_GUE"];
		ZMM_GUER_Mortar = ["CUP_I_2b14_82mm_TK_GUE"];
	};
	case 6: {
		ZMM_GUER_FactionName = "ChDKZ Rebels";
		ZMM_GUER_Flag = ["Flag_Red_F", "\A3\Data_F\Flags\Flag_red_CO.paa"];
		ZMM_GUER_Man = ["CUP_O_INS_Soldier","CUP_O_INS_Soldier_AK74","CUP_O_INS_Soldier","CUP_O_INS_Soldier_LAT","CUP_O_INS_Soldier","CUP_O_INS_Soldier_AT","CUP_O_INS_Soldier","CUP_O_INS_Sniper","CUP_O_INS_Soldier","CUP_O_INS_Soldier_MG","CUP_O_INS_Soldier","CUP_O_INS_Soldier_GL"];
		ZMM_GUER_Truck = ["CUP_O_Ural_CHDKZ"];
		ZMM_GUER_Util = ["CUP_O_Ural_Reammo_CHDKZ","CUP_O_Ural_Refuel_CHDKZ","CUP_O_Ural_Repair_CHDKZ"];
		ZMM_GUER_Light = ["CUP_O_UAZ_AGS30_CHDKZ","CUP_O_UAZ_MG_CHDKZ","CUP_O_UAZ_SPG9_CHDKZ","CUP_O_BRDM2_CHDKZ"];
		ZMM_GUER_Medium = ["CUP_O_BMP2_CHDKZ","CUP_O_BTR60_CHDKZ"];
		ZMM_GUER_Heavy = ["CUP_O_ZSU23_Afghan_ChDKZ","CUP_O_T55_CHDKZ","CUP_O_T72_CHDKZ"];
		ZMM_GUER_Air = ["CUP_O_Mi8_CHDKZ","CUP_O_Mi8_VIV_CHDKZ"];
		ZMM_GUER_Para = ["CUP_O_AN2_TK"];
		ZMM_GUER_CasH = ["CUP_O_Mi8_CHDKZ"];
		ZMM_GUER_Convoy = ["CUP_O_BRDM2_CHDKZ","CUP_O_UAZ_Unarmed_CHDKZ","CUP_O_BMP2_CHDKZ"];
		ZMM_GUER_Static = ["CUP_O_DSHKM_ChDKZ"];
		ZMM_GUER_Mortar = ["CUP_O_Igla_AA_pod_ChDKZ","CUP_O_ZU23_ChDKZ","CUP_O_2b14_82mm_ChDKZ"];
	};
	default {
		ZMM_GUER_FactionName = "Insurgents";
		ZMM_GUER_Flag = ["Flag_FIA_F", "\A3\Data_F\Flags\Flag_FIA_CO.paa"];
		ZMM_GUER_Man = ["CUP_I_GUE_Sniper","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Soldier_LAT","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Soldier_AT","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Soldier_AA2","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Saboteur","CUP_I_GUE_Soldier_AKSU","CUP_I_GUE_Commander","CUP_I_GUE_Soldier_AR","CUP_I_GUE_Soldier_AKM","CUP_I_GUE_Soldier_GL"];
		ZMM_GUER_Man_SF = ["I_C_Soldier_Para_1_F","I_C_Soldier_Para_5_F","I_C_Soldier_Para_1_F","I_C_Soldier_Para_3_F","I_C_Soldier_Para_1_F","I_C_Soldier_Para_4_F","I_C_Soldier_Para_1_F","I_C_Soldier_Para_2_F","I_C_Soldier_Para_1_F","I_C_Soldier_Para_7_F"];
		ZMM_GUER_Truck = ["CUP_I_V3S_Covered_TKG"];
		ZMM_GUER_Util = ["CUP_I_V3S_Repair_TKG","CUP_I_V3S_Refuel_TKG","CUP_I_V3S_Rearm_TKG"];
		ZMM_GUER_Light = ["CUP_I_BRDM2_TK_Gue"];
		ZMM_GUER_Medium = ["CUP_I_BMP1_TK_GUE","CUP_I_Ural_ZU23_TK_Gue"];
		ZMM_GUER_Heavy = [["CUP_I_T55_TK_GUE","[_grpVeh,['olive',1]] call BIS_fnc_initVehicle;"]];
		ZMM_GUER_Air = ["CUP_I_UH1H_TK_GUE"];
		ZMM_GUER_Para = ["CUP_O_AN2_TK"];
		ZMM_GUER_CasH = ["CUP_I_UH1H_gunship_TK_GUE"];
		ZMM_GUER_Convoy = ["CUP_I_BRDM2_TK_Gue","CUP_I_Hilux_unarmed_TK","CUP_I_BMP1_TK_GUE"];
		ZMM_GUER_Static = ["CUP_I_DSHKM_TK_GUE"];
		ZMM_GUER_Mortar = ["CUP_I_2b14_82mm_TK_GUE"];
	};
};


