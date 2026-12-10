// zmm_fnc_qrf_createWave
params [
	["_zoneID", 0]
	,["_wave", 1]
	,["_side", EAST]
	,["_difficulty", missionNamespace getVariable ["ZZM_Diff", missionNamespace getVariable ["f_param_ZMMDiff", 1]]]
];

private _hasLand = count (missionNamespace getVariable [format["ZQR_%1_Spawn_Land", _zoneID], []]) > 1;
private _hasRoad = count (missionNamespace getVariable [format["ZQR_%1_Spawn_Road", _zoneID], []]) > 0;
private _hasSea = count (missionNamespace getVariable [format["ZQR_%1_Spawn_Sea", _zoneID], []]) > 0;
private _hasAir = count (missionNamespace getVariable [format["ZQR_%1_Spawn_Air", _zoneID], missionNamespace getVariable [format["ZQR_%1_Spawn_AirFar", _zoneID], []]]) > 0;

private _waveInfo = [];
private _players = (if (isMultiplayer) then {
	count (allPlayers select { alive _x })
} else {
	8
}) max 4;

private _gunners = 0;

{
	if (
		alive _x &&
		vehicle _x != _x &&
		_x == gunner (vehicle _x)
	) then {
		_gunners = _gunners + (
			if ((vehicle _x) isKindOf "Air") then { 1 } else { 0.5 }
		);
	};
} forEach allPlayers;

_gunners = _gunners min 4;

private _effectivePlayers = (_players * (1 + _gunners * 0.25)) * (0.75 + _difficulty * 0.25);

["DEBUG", format["Zone %1 Wave %2 - qrf_createWave - PLRS:%3 (%4) - LAND:%5 ROAD:%6 SEA:%7 AIR:%8", _zoneID, _wave, _players, _effectivePlayers, _hasLand, _hasRoad, _hasSea, _hasAir]] call zmm_fnc_misc_logMsg;

// Vehicle pools
private _vehTruck = missionNamespace getVariable [format["ZMM_%1_Truck",_side],[]];
private _vehLight = missionNamespace getVariable [format["ZMM_%1_Light",_side],[]];
private _vehMedium = missionNamespace getVariable [format["ZMM_%1_Medium",_side],[]];
private _vehHeavy = missionNamespace getVariable [format["ZMM_%1_Heavy",_side],[]];
private _vehUtil = missionNamespace getVariable [format["ZMM_%1_Util",_side],[]];
private _vehStatic = missionNamespace getVariable [format["ZMM_%1_Static",_side],[]];
private _vehAirTransport =  missionNamespace getVariable [format["ZMM_%1_Air",_side],[]];
private _vehAirPara =  missionNamespace getVariable [format["ZMM_%1_Para",_side], missionNamespace getVariable [format["ZMM_%1_Air",_side],[]]];
private _vehAirPlane = missionNamespace getVariable [format["ZMM_%1_CasP",_side], missionNamespace getVariable [format["ZMM_%1_Cas",_side],[]]];
private _vehAirHeli = missionNamespace getVariable [format["ZMM_%1_CasH",_side], missionNamespace getVariable [format["ZMM_%1_Cas",_side],[]]];
private _vehBoat = missionNamespace getVariable [format["ZMM_%1_Boat",_side],["I_C_Boat_Transport_02_F"]];
private _vehAirCas = _vehAirHeli + _vehAirPlane;

// Unit Counts
private _unitFactor = switch (true) do {
	case (_wave <= 3): { 1 };
	case (_wave <= 4): { 1.1 };
	case (_wave <= 5): { 1.25 };
	default { 1.5 };
};

private _unitCount = (
		round (
			4 *
			_unitFactor *
			(0.75 + _difficulty * 0.25) *
			(1 + ((_players - 4) max 0) * 0.03)
		)
	) max 3 min 6;

// Group Counts

 // Group Counts
private _infantryFactor = switch (true) do {
	case (_wave < 3): { 0.75 };
	case (_wave < 5): { 1.15 };
	default { 1.5 };
};

// Reduce the number of separate infantry groups for larger player counts.
private _infantryDivisor = switch (true) do {
	case (_players >= 16): { 7 };
	case (_players >= 12): { 6 };
	default { 4 };
};

// Scale infantry groups using effective player count.
private _infantryGroups = (
	round ((_effectivePlayers / _infantryDivisor) * _infantryFactor)
) max 1 min (
	if (_players >= 16) then { 3 } else {
		if (_players >= 12) then { 4 } else { 5 }
	}
);

private _lightVehGroups = (floor((_effectivePlayers / 10) * (_wave / 3) * _difficulty)) min 4;
private _mediumVehGroups = if (_wave >= 3) then { (floor((_effectivePlayers / 12) * ((_wave - 2) / 3) * _difficulty)) max (if (_wave >= 6 && _players >= 8) then { 1 } else { 0 }) min 3 } else { 0 };
private _heavyVehGroups = if (_wave >= 5) then { floor((_effectivePlayers / 14) * ((_wave - 4) / 4) * _difficulty) min 2 } else { 0 };

 // Reduce infantry groups based on ground vehicles only. Aircraft do not reduce infantry numbers.
private _vehicleGroupCount = _lightVehGroups + _mediumVehGroups + _heavyVehGroups;
private _infantryReduction = floor (_vehicleGroupCount / 3);
_infantryGroups = ( _infantryGroups - _infantryReduction ) max 2;


private _planeVehGroups = 0;

if (_wave >= 3) then {
	// Much rarer aircraft scaling
	private _planeChance = (0.01 * _wave * _difficulty) min 0.25;
	if ((random 1) < _planeChance) then { 
		_planeVehGroups = 1;
		if (_wave >= 5 && _difficulty >= 1.5 && (random 1) < 0.2) then {
			_planeVehGroups = 2;
		};
	};
};

// Work out what the default should be
private _fnc_defaultType = {
	switch (true) do {
		case (_hasLand): { [ selectRandom ["house","land"], _unitCount] };
		case (_hasSea && {count _vehBoat > 0}): { [ "sea", selectRandom _vehBoat] };
		case (_hasAir && {count _vehAirTransport > 0}): { [ "air", selectRandom _vehAirTransport] };
		default { [ "land", _unitCount] };
	};
};

if (_infantryGroups > 0) then {
	for "_i" from 1 to _infantryGroups do {
		private _chanceHigh = random 1 < (((((_wave min 6) - 1) / (6 - 1)) * 0.5) min 0.5);
		private _chanceLow = random 1 < (((((_wave min 6) - 1) / (6 - 1)) * 0.2) min 0.2);
	
		switch (true) do {
			case (_chanceHigh && _hasRoad && {count _vehTruck > 0} ): {
				_waveInfo pushBack [ "road", selectRandom _vehTruck];
			};
			case (_chanceHigh && _hasSea && {count _vehBoat > 0} ): {
				_waveInfo pushBack [ "sea", selectRandom _vehBoat];
			};
			case (_chanceLow && _hasAir && {count _vehAirTransport > 0}): {
				_waveInfo pushBack [ selectRandom ["air", "drop"], selectRandom _vehAirTransport];
			};
			default {
				_waveInfo pushBack call _fnc_defaultType;
			};
		};
	};
};

if (_lightVehGroups > 0) then {
	for "_i" from 1 to _lightVehGroups do {
		private _chanceHigh = random 1 < (((((_wave min 6) - 1) / (6 - 1)) * 0.5) min 0.5);
		
		switch (true) do {
			case (_chanceHigh && _hasRoad && {count _vehTruck > 0}): {
				_waveInfo pushBack [ "road", selectRandom _vehTruck];
			};
			case (_hasRoad && {count _vehLight > 0}): {
				_waveInfo pushBack [ "road", selectRandom _vehLight];
			};
			case (_hasSea && {count _vehBoat > 0}): {
				_waveInfo pushBack [ "sea", selectRandom _vehBoat];
			};
			default {
				_waveInfo pushBack call _fnc_defaultType;
			};
		};
	};
};

if (_mediumVehGroups > 0) then {
	for "_i" from 1 to _mediumVehGroups do {
		private _chanceLow = random 1 < (((((_wave min 6) - 1) / (6 - 1)) * 0.2) min 0.2);
		
		switch (true) do {
			case (_chanceLow && _hasAir && {count _vehAirTransport > 0}): {
				_waveInfo pushBack [ selectRandom ["air", "drop"], selectRandom _vehAirTransport];
			};
			case (_hasRoad && {count _vehMedium > 0}): {
				_waveInfo pushBack [ "road", selectRandom _vehMedium];
			};
			case (_hasRoad && {count _vehLight > 0}): {
				_waveInfo pushBack [ "road", selectRandom _vehLight];
			};
			case (_hasSea && {count _vehBoat > 0}): {
				_waveInfo pushBack [ "sea", selectRandom _vehBoat];
			};
			default {
				_waveInfo pushBack call _fnc_defaultType;
			};
		};
	};
};

if (_heavyVehGroups > 0) then {
	for "_i" from 1 to _heavyVehGroups do {
		private _chanceLow = random 1 < (((((_wave min 6) - 1) / (6 - 1)) * 0.2) min 0.2);
		
		// 20% chance to replace with airdrop
		switch (true) do {
			case (_chanceLow && _hasAir && {count _vehAirTransport > 0}): {
				_waveInfo pushBack [ selectRandom ["air", "drop"], selectRandom _vehAirTransport];
			};
			case (_hasRoad && {count _vehHeavy > 0}): {
				_waveInfo pushBack ["road", selectRandom _vehHeavy];
			};
			case (_hasRoad && {count _vehMedium > 0}): {
				_waveInfo pushBack ["road", selectRandom _vehMedium];
			};
			case (_hasRoad && {count _vehLight > 0}): {
				_waveInfo pushBack ["road", selectRandom _vehLight];
			};
			case (_hasSea && {count _vehBoat > 0}): {
				_waveInfo pushBack ["sea", selectRandom _vehBoat];
			};
			case (_hasAir && {count _vehAirTransport > 0}): {
				_waveInfo pushBack [ selectRandom ["air", "drop"], selectRandom _vehAirTransport];
			};
			default {
				_waveInfo pushBack call _fnc_defaultType;
			};
		};
	};
};

if (_planeVehGroups > 0 && {count _vehAirCas > 0} && _hasAir) then {
	for "_i" from 1 to _planeVehGroups do {
		_waveInfo pushBack ["cas", selectRandom _vehAirCas];
		// TODO IF THIS HAS FREE SEATS MAKE IT PARADROP
	};
};

["INFO", format["W%1 - qrf_createWave - INF:%2(%3) LGT:%4 MED:%5 HVY:%6 AIR:%7", _wave, _infantryGroups, _unitCount, _lightVehGroups, _mediumVehGroups, _heavyVehGroups, _planeVehGroups]] call zmm_fnc_misc_logMsg;

_waveInfo
