 // zmm_fnc_qrf_singleSpawn
// [1, "TEAM"] spawn zmm_fnc_qrf_singleSpawn;
params [["_zoneID", 1], ["_qrfType", "TEAM"]];

if (_zoneID < 0) exitWith {};
	
private _centre = getMarkerPos format["MKR_ZQR_%1", _zoneID];
private _side = missionNamespace getVariable [format["ZQR_%1_Side", _zoneID], EAST];

private _posArr = [];
private _vehArr = [];

if (_centre isEqualTo [0,0,0]) then {
	["WARNING", format["[QRF] Zone%1 - Invalid Destination Marker: 'MKR_ZQR_%1'", _zoneID]] call zmm_fnc_misc_logMsg;
};
	
switch (toUpper(_qrfType)) do {
	case "PARA": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_Para", _side], missionNamespace getVariable [format["ZMM_%1_Air", _side], []]];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_Air", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr] spawn zmm_fnc_qrf_spawnPara };
	};
	case "TRUCK": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_Truck", _side], []];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_Road", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr, 500] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "LIGHT": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_Light", _side], []];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_Road", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr, 500] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "MEDIUM": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_Medium", _side], []];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_Road", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr, 500] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "HEAVY": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_Heavy", _side], []];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_Road", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr, 500] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "AIR": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_Air", _side], []];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_Air", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr, 1000] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "CASH": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_CasH", _side], missionNamespace getVariable [format["ZMM_%1_Cas", _side], []]];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_AirFar", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr, 1000] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "CASP": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_CasP", _side], missionNamespace getVariable [format["ZMM_%1_Cas", _side], []]];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_AirFar", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr, 1000] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "BOAT": {
		_vehArr = missionNamespace getVariable [format["ZMM_%1_Boat", _side], []];
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_Sea", _zoneID], []];
		if (count _vehArr > 0 && count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, selectRandom _vehArr, 500] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "TEAM": {
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_House", _zoneID], []];
		if (count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, 4, 200] spawn zmm_fnc_qrf_spawnGroup };
	};
	case "SQUAD": {
		_posArr = missionNamespace getVariable [format["ZQR_%1_Spawn_House", _zoneID], []];
		if (count _posArr > 0) exitWith { [_zoneID, _centre, _posArr, _side, 8, 200] spawn zmm_fnc_qrf_spawnGroup };
	};
	default {
		["ERROR", format["Zone %1 - qrf_spawnType - Invalid Type: %2", _zoneID, _qrfType]] call zmm_fnc_misc_logMsg;
	};
};

["DEBUG", format["Zone %1 - qrf_spawnType - Failed to create %2 - No valid %3%4", _zoneID, _qrfType, if (count _posArr > 0) then { "" } else { "Positions" }, if (count _vehArr > 0) then { "" } else { "Vehicles" } ]] call zmm_fnc_misc_logMsg;