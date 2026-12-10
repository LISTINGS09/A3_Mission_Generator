// zmm_fnc_qrf_waveLoop
params [["_zoneID", 1]];

private _centre = getMarkerPos format["MKR_ZQR_%1", _zoneID];
private _side = missionNamespace getVariable [format["ZQR_%1_Side", _zoneID], EAST];
private _delay = missionNamespace getVariable [format["ZQR_%1_WaveDelay", _zoneID], 600];
private _spawnDist = missionNamespace getVariable [format["ZQR_%1_SpawnDist", _zoneID], 1200];

if (_centre isEqualTo [0,0,0]) then {
	["WARNING", format["[QRF] Zone%1 - Invalid Destination Marker: 'MKR_ZQR_%1'", _zoneID]] call zmm_fnc_misc_logMsg;
};

private _spawnAir = missionNamespace getVariable [format["ZQR_%1_Spawn_Air", _zoneID], []];
private _spawnAirFar = missionNamespace getVariable [format["ZQR_%1_Spawn_AirFar", _zoneID], []];
private _spawnSea = missionNamespace getVariable [format["ZQR_%1_Spawn_Sea", _zoneID], []];
private _spawnLand = missionNamespace getVariable [format["ZQR_%1_Spawn_Land", _zoneID], []];
private _spawnRoad = missionNamespace getVariable [format["ZQR_%1_Spawn_Road", _zoneID], []];
private _spawnHouse = missionNamespace getVariable [format["ZQR_%1_Spawn_House", _zoneID], []];
		
private _waveCustom = missionNamespace getVariable ["ZMM_WaveCustom", missionNamespace getVariable ["ZQR_WaveCustom", missionNamespace getVariable [format["ZQR_%1_WaveCustom", _zoneID], []]]];
private _waveSource = if (count _waveCustom > 0) then {
	if (count (missionNamespace getVariable ["ZMM_WaveCustom", []]) > 0) then {
		"ZMM_WaveCustom"
	} else {
		if (count (missionNamespace getVariable ["ZQR_WaveCustom", []]) > 0) then {
			"ZQR_WaveCustom"
		} else {
			format ["ZQR_%1_WaveCustom", _zoneID]
		};
	};
} else {
	"DYNAMIC"
};
		
// Correct if no houses are avaliable
if (count _spawnHouse == 0) then { _spawnHouse = _spawnLand };
if (count _spawnAir == 0) then { _spawnAir = _spawnAirFar };

// MAIN
// Spawn waves.
for [{_wave = 1}, {_wave <= (missionNamespace getVariable [format["ZQR_%1_WaveMax", _zoneID], 3])}, {_wave = _wave + 1}] do {
	missionNamespace setVariable [format["ZQR_%1_Wave", _zoneID], _wave];
	missionNamespace setVariable [format["ZQR_%1_Count", _zoneID], 0];	
	
	if (missionNamespace getVariable [format["ZQR_%1_Stop", _zoneID], false]) exitWith {};
	
	// Stop spawns if no-one is nearby.
	if (({ _centre distance2D _x < (_spawnDist + 1000) } count (switchableUnits + playableUnits)) isEqualTo 0 && isMultiplayer) exitWith {
		["DEBUG", format["Wave %1 QRF - Aborted - No players within %2 meters!", _wave, _spawnDist + 1000]] call zmm_fnc_misc_logMsg;
	};
	
	private  _waveInfo = [];
	if (count _waveCustom > 0) then {
		_waveInfo = _waveCustom select ((_wave - 1) min (count _waveCustom - 1));
	} else {
		// Dynamically Generated per Wave
		_waveInfo = [_zoneID, _wave, _side] call zmm_fnc_qrf_createWave;
	};
			
	["INFO", format["Zone %1 QRF Wave %2/%3 - Starting %4 Attack Groups (%5)", _zoneID, _wave, (missionNamespace getVariable [format["ZQR_%1_WaveMax", _zoneID], 3]), count _waveInfo, _waveSource]] call zmm_fnc_misc_logMsg;
	
	{
		_x params ["_location","_object"];
		
		["DEBUG", format["Zone %1 QRF Wave %2 Group %3 - Spawning %4 (%5)", _zoneID, _wave, _forEachIndex + 1, _location, _object]] call zmm_fnc_misc_logMsg;
	
		switch (toLower _location) do {
			case "air": { [_zoneID, _centre, _spawnAir, _side, _object, 1000] call zmm_fnc_qrf_spawnGroup };
			case "cas": { [_zoneID, _centre, _spawnAirFar, _side, _object, 1000] call zmm_fnc_qrf_spawnGroup };
			case "drop": { [_zoneID, _centre, _spawnAir, _side, _object] call zmm_fnc_qrf_spawnPara };
			case "house": { [_zoneID, _centre, _spawnHouse, _side, _object, 200] call zmm_fnc_qrf_spawnGroup };
			case "land": { [_zoneID, _centre, _spawnLand, _side, _object, 500] call zmm_fnc_qrf_spawnGroup };
			case "road": { [_zoneID, _centre, _spawnRoad, _side, _object, 500] call zmm_fnc_qrf_spawnGroup };
			case "sea": { [_zoneID, _centre, _spawnSea, _side, _object, 800] call zmm_fnc_qrf_spawnGroup };
			default { ["ERROR", format["QRF Wave %1 - Invalid Spawn Location Type (%2)", _wave, _location]] call zmm_fnc_misc_logMsg };
		};
		
		sleep 5;
	} forEach _waveInfo;
	
	_tNextWave = time + _delay;	
	waitUntil {sleep 10; time > _tNextWave};
};