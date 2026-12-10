// [0, getPos player, [player getPos [3000, random 360]], EAST, 8] call zmm_fnc_qrf_spawnGroup;
// [0, getPos (selectRandom (allPlayers select { alive _x })), [((selectRandom (allPlayers select { alive _x })) getPos [4000, random 360])], EAST, selectRandom ZMM_GUER_CasP] call zmm_fnc_qrf_spawnGroup;
// zmm_fnc_qrf_spawnGroup
params [
	["_zoneID", 0],				// The instance this group belongs to
	["_targetPos", []],			// Target Destination to stop at
	["_spawnArray", []],		// Array of String/Object/Marker Starting Positions
	["_side", WEST],			// Side of spawned vehicle
	["_startClass", ""],		// Classname, Config, Number or Array [classname,code]
	["_spawnDistCheck", 500],	// Don't spawn this close to players
	["_tries", 0],				// If too close to players, then try up to 5 times
	["_UPSMkr",""]				// ZMM Compatability - If this exists will call UPS to allow patrol instead of travel
];

if (_startClass isEqualTo "") exitWith { ["WARNING", format["spawnGroup - Empty Unit Passed: %1 (%2)", _startClass, _side]] call zmm_fnc_misc_logMsg };
if (_tries > 5 || count _spawnArray == 0 || count _targetPos == 0) exitWith {
	["WARNING", format["spawnGroup - Exiting: %1 %2 %3", _tries, _spawnArray, _targetPos]] call zmm_fnc_misc_logMsg
};

["DEBUG", format["Zone %1 - qrf_spawnGroup - Creating - %2 [%3] Attempt:%4", _zoneID, _startClass, _side, _tries]] call zmm_fnc_misc_logMsg;

private _unitClass = _startClass;
private _mainGrp = grpNull;
private _suppGrps = [];
private _grpVeh = objNull;
private _vehType = "";
private _customInit = "";

// Fix any positions are not in array format
{
	switch (typeName _x) do {
		case "STRING": { _spawnArray set [_forEachIndex, getMarkerPos _x] };
		case "OBJECT": { _spawnArray set [_forEachIndex, getPos _x] };
	};
} forEach _spawnArray;

// TODO: Handle Single spawnArray
private _startingPos = selectRandom _spawnArray;
_startingPos set [2,0];
private _enemyMen = missionNamespace getVariable [format["ZMM_%1_Man", _side], [(["O_Soldier_F","B_Soldier_F","I_Soldier_F"] select (_side call BIS_fnc_sideID))]];

// Don't spawn object if too close to any players.
if ( isMultiplayer && {allPlayers findIf { alive _x && _x distance2D _startingPos < _spawnDistCheck } > -1} ) exitWith {
	sleep 30;
	[_zoneID, _targetPos, _spawnArray, _side, _startClass, _spawnDistCheck, _tries + 1, _UPSMkr] call zmm_fnc_qrf_spawnGroup;
};

private _id = missionNamespace getVariable [format["ZQR_%1_Wave", _zoneID], 0];
private _gid = "ERROR";

if (_UPSMkr isEqualTo "") then { 
	private _countQRF = (missionNamespace getVariable [format["ZQR_%1_Count", _zoneID], 0]) + 1;	
	missionNamespace setVariable [format["ZQR_%1_Count", _zoneID], _countQRF];
	_gid = format["QRF%1_W%2_G%3", if (_zoneID > 1) then { format["_Z%1",_zoneID] } else { "" }, _id, _countQRF] 
} else { 
	private _countZGR = (missionNamespace getVariable [format["ZGR_%1_Count", _zoneID], 0]) + 1;	
	missionNamespace setVariable [format["ZGR_%1_Count", _zoneID], _countZGR];
	_gid = format["Z%1_%2_%3", _zoneID, _id, _countZGR] 
};

// If _unitClass is array, extract the custom init.
// if (_unitClass isEqualType []) then { _unitClass params ["_unitClass","_customInit"] }; // Does this overwrite class correctly??
if (_unitClass isEqualType []) then { _customInit = _unitClass#1; _unitClass = _unitClass#0 };

// If _unitClass is a number, fill it with random units.
if (_unitClass isEqualType 1) then {
	_vehType = "Man";
	private _enemyTeam = [];
	for "_i" from 0 to (_unitClass - 1) do {  _enemyTeam set [_i, selectRandom _enemyMen] };
	_unitClass = _enemyTeam;
};

private _isArmed = false;
	
//["DEBUG", format["%1 - qrf_spawnGroup - Spawning - %2 [%3] at %4", _gid, _unitClass, _side, _startingPos]] call zmm_fnc_misc_logMsg;

if (_unitClass isEqualType "") then {
	_vehType = toLower getText (configFile >> "CfgVehicles" >> _unitClass >> "vehicleClass");
	
	if ("Air" in ([(configFile >> "CfgVehicles" >> _unitClass), true] call BIS_fnc_returnParents)) then { _vehType = "air"; _startingPos set [2, 800]; };
	if ("Ship" in ([(configFile >> "CfgVehicles" >> _unitClass), true] call BIS_fnc_returnParents)) then { _vehType = "ship"; };
	
	_grpVeh = createVehicle [_unitClass, _startingPos, [], 0, if (_vehType == "air") then {"FLY"} else {"NONE"}];
	private _dir = _grpVeh getDir _targetPos;
	_grpVeh setDir _dir;
	
	_isArmed = [_grpVeh] call zmm_fnc_misc_isArmed;
	private _fillVeh = if (_vehType in ["ship","air"] || !_isArmed || ( _UPSMkr isEqualTo "" && random 1 > 0.6)) then { true } else { false };
					
	if (_vehType == "air") then {
		//_grpVeh setVelocity ((vectorNormalized (_targetPos vectorDiff _startingPos)) vectorMultiply 100);
		_grpVeh setVelocity [100 * (sin _dir), 100 * (cos _dir), 0];
		if (_isArmed && (count (fullCrew [_grpVeh, "cargo", true]) <= 4)) then { _fillVeh = false };
	};
	
	([_grpVeh, _side, _fillVeh] call zmm_fnc_qrf_spawnCrew) params ["_crewGrp","_cargoGrps"];
	_mainGrp = _crewGrp;
	
	["DEBUG", format["%1 - spawnGroup %2%3%4", _gid, _unitClass, if (_fillVeh) then { " with inf" } else {""}, _startingPos]] call zmm_fnc_misc_logMsg;
	// Leave group as main if its unarmed, otherwise split them into a infantry group
	if _fillVeh then {
		{ 
			_x setGroupIdGlobal [format["%1_INF%2", _gid, _forEachIndex + 1]];
			_x addVehicle _grpVeh;
			_wp = _x addWaypoint [_targetPos, 50];
			_wp setWaypointType "GUARD";
		} forEach _cargoGrps;
	
		{ [_x#0] joinSilent (_cargoGrps#0) } forEach (if (count (fullCrew [_grpVeh, "turret"]) <= 4) then { [] } else { fullCrew [_grpVeh, "turret"] });
		_suppGrps = _cargoGrps;
	};
} else {
	["DEBUG", format["%1 - spawnGroup %2", _gid, _unitClass]] call zmm_fnc_misc_logMsg;
	_mainGrp = [_startingPos, _side, _unitClass] call BIS_fnc_spawnGroup;
	_mainGrp deleteGroupWhenEmpty true;
	{ _x addCuratorEditableObjects [units _mainGrp] } forEach allCurators;
		
	_vehArray = (units _mainGrp apply { assignedVehicle _x }) - [objNull];
	
	if (count (_vehArray arrayIntersect _vehArray) > 0) then {
		_grpVeh = (_vehArray arrayIntersect _vehArray)#0;
		_vehType = "car";
		_isArmed = [_grpVeh] call zmm_fnc_misc_isArmed;
		uiSleep 0.5;
		{ _x moveInAny _grpVeh; if (vehicle _x == _x) then { deleteVehicle _x } } forEach (units _mainGrp select { vehicle _x == _x });
		{ _x addCuratorEditableObjects [[_grpVeh]] } forEach allCurators;
	};
};

_mainGrp setGroupIdGlobal [_gid];

if (!isNull _grpVeh && (_vehType == "air" || (random 1 > 0.2 && _isArmed))) then { _grpVeh setVehicleLock "LOCKEDPLAYER" };

// Run custom init for vehicle (set camos etc).
if !(isNil "_customInit") then { 
	if !(_customInit isEqualTo "") then { call compile _customInit; };
};

// *** UPS Marker was passed, so don't set any further waypoints. ***
if (_UPSMkr != "") exitWith { ([leader _mainGrp, _UPSMkr] + (if (_vehType == "man") then { ["RANDOM", "SHOWMARKER"] } else { ["SHOWMARKER"] })) spawn zmm_fnc_aiUPS };

// SET GROUP WAYPOINTS
switch (toLower _vehType) do {
	// INFANTRY ONLY
	case "man": {
		_wp = _mainGrp addWaypoint [_startingPos, 0];
		_wp setWaypointType "MOVE";
		_largestGrps = [allGroups select { isPlayer leader _x }, [], { count units _x }, "DESCEND"] call BIS_fnc_sortBy;
		[_mainGrp, _largestGrps#0, 10, 25] spawn BIS_fnc_stalk;
	};
	
	// BOAT VEHICLES
	case "ship": {
		// Armed with no cargo, nothing to dismount
		if (_isArmed && count _suppGrps == 0) exitWith {
			_wp = _mainGrp addWaypoint [_startingPos, 300];
			_wp setWaypointType "SAD";
			_mainGrp setCombatMode "RED";
			_wp = _mainGrp addWaypoint [_startingPos, 300];
			_wp setWaypointType "GUARD";
		};
		
		// Find shoreline from sea spawn toward target
		private _beachPos = _targetPos;
		private _dir = _startingPos getDir _targetPos;

		// Search along the route
		for "_i" from 0 to (_startingPos distance2D _targetPos) step 50 do {
			private _checkPos = _startingPos getPos [_i, _dir];
			if !(surfaceIsWater _checkPos) exitWith { _beachPos = _checkPos getPos [-25, _dir] };
		};
		
		_wp = _mainGrp addWaypoint [_beachPos, 0];
		_wp setWaypointType "MOVE";
		_wp setWaypointSpeed "FULL";
		_wp setWaypointCompletionRadius 50;
		_wp setWaypointStatements ["true", "
			if (vehicle this == this|| !local this) exitWith {};
			(vehicle this) spawn {
				private _counter = 0;
				waitUntil { 
					sleep 1;
					_counter = _counter + 1;
					if (_counter >= 30) then {
						{
							if (alive _x) then { moveOut _x; unassignVehicle _x; [_x] orderGetIn false; _x allowFleeing 0; };
						} forEach (if ([_this] call zmm_fnc_misc_isArmed) then { (fullCrew [_this, 'cargo']) apply { _x#0 } } else { units _this });
					}; 
					count (fullCrew [_this, 'cargo']) == 0
				};
			};
		"];
					
		// If is armed with cargo just unload the cargo, otherwise everyone gets out.
		_wp = _mainGrp addWaypoint [_beachPos, 0];
		_wp setWaypointType (if _isArmed then { "TR UNLOAD" } else { "GETOUT" });
		_wp setWaypointCompletionRadius 50;
		
		if _isArmed then {
			_wp setWaypointStatements ["count (fullCrew [vehicle this, 'cargo']) == 0", format["
				if !(local this) exitWith{};
				if (random 1 < 0.4) then { [vehicle this, 'SmokeLauncher'] spawn BIS_fnc_fire; };
			", _startingPos]];
	
			_wp = _mainGrp addWaypoint [selectRandom _spawnArray, 50];
			_wp setWaypointSpeed "NORMAL";
			_wp setWaypointType "MOVE";
		};
		
		_wp = _mainGrp addWaypoint [selectRandom _spawnArray, 50];
		_wp setWaypointType "MOVE";
		
		_wp = _mainGrp addWaypoint [selectRandom _spawnArray, 300];
		_wp setWaypointType "GUARD";
		
		if (count _suppGrps > 0) then {
			 {
				_wp = _x addWaypoint [_beachPos, 0];
				_wp setWaypointType "GETOUT";
				_wp setWaypointCompletionRadius 50;
					
				_wp = _x addWaypoint [_targetPos, 300];
				_wp setWaypointType "SAD";
				
				_wp = _x addWaypoint [_targetPos, 50];
				_wp setWaypointType "GUARD";
			} forEach _suppGrps;
		};
	};
	
	// AIR VEHICLES
	case "air": {
		private _hasInf = count _suppGrps > 0;
		// Armed with no cargo, nothing to dismount
		if (_isArmed && !_hasInf) exitWith {
			// Blackfish specific logic (CCW Loiter Path)
			if (typeOf _grpVeh isEqualTo "B_T_VTOL_01_armed_F") then {
				_grpVeh flyInHeight 250;
				_wp = _mainGrp addWaypoint [_targetPos, 200];
				_wp setWaypointType "LOITER";
				_wp setWaypointLoiterType "CIRCLE_L";
				_wp setWaypointLoiterRadius 600;
			} else {
				_wp = _mainGrp addWaypoint [_targetPos, 200];
				_wp setWaypointType "SAD";
				_wp setWaypointCompletionRadius 500;
				_wp setWaypointBehaviour "AWARE";
				_wp = _mainGrp addWaypoint [_targetPos getPos [400, random 360], 200];
				_wp setWaypointType "LOITER";
				_wp setWaypointCompletionRadius 1000;
			};
		};
		
		private _infPos = _targetPos;
		if _isArmed then {
			// Far unload WP for transport
			_infPos = _targetPos getPos [600, random 360];
			_wp = _mainGrp addWaypoint [_infPos, 50];
			_wp setWaypointType "TR UNLOAD";
			_wp setWaypointCompletionRadius 100;
		
			// Add tracking code for last WP completion
			_wp setWaypointStatements ["true", "
				if (vehicle this == this || !local this) exitWith {};
				(vehicle this) spawn {
					private _timeOut = time + 600;
					private _mainGrp = group effectiveCommander _this;
					_mainGrp setBehaviour 'AWARE';
					waitUntil {
						uiSleep 15;
						{ if (_mainGrp knowsAbout _x < 4) then { _mainGrp reveal [_x, 4] } } forEach (allPlayers select { _x distance2D leader _mainGrp < 2000 });
						time > _timeOut || (count units _mainGrp == 0 || !(alive vehicle _this));
					};
				};
			"];
			
			_wp = _mainGrp addWaypoint [_targetPos, 0];
			_wp setWaypointType "SAD";
			_wp setWaypointCompletionRadius 500;
			_wp setWaypointBehaviour "AWARE";
			_wp = _mainGrp addWaypoint [_targetPos getPos [400, random 360], 0];
			_wp setWaypointType "LOITER";
			_wp setWaypointCompletionRadius 800;
		} else {
			// Close unload WP
			_infPos = _targetPos getPos [400, random 360];
			_wp = _mainGrp addWaypoint [_infPos, 50];
			_wp setWaypointType "TR UNLOAD";
			_wp setWaypointCompletionRadius 100;
			//_wp setWaypointStatements ["((count fullCrew [vehicle this, 'cargo']) + (count fullCrew [vehicle this, 'turret'])) == 0", ""];
			
			private _farPos = _targetPos getPos [3000, random 360];
			_wp = _mainGrp addWaypoint [_farPos, 200];
			_wp setWaypointType "MOVE";
			_wp setWaypointSpeed "FULL";
			
			_wp = _mainGrp addWaypoint [_farPos, 50];
			_wp setWaypointType "MOVE";
			_wp setWaypointStatements ["true", "private _mainGrp = group this; private _veh = vehicle this; { deleteVehicle _x } forEach (crew _veh); deleteVehicle _veh; deleteGroup _mainGrp;"];
		};
		
		// Infantry WPs 
		if _hasInf then {
			_mainGrp setBehaviour "CARELESS";
			{
				_wp = _x addWaypoint [_infPos, 0];
				_wp setWaypointType "GETOUT";
				_wp setWaypointCompletionRadius 200;
					
				_wp = _x addWaypoint [_targetPos, 300];
				_wp setWaypointType "SAD";
				
				_wp = _x addWaypoint [_targetPos, 50];
				_wp setWaypointType "GUARD";
			} forEach _suppGrps;
		};
	};
	
	// ANY OTHER VEHICLE TYPES
	default {
		private _hasInf = count _suppGrps > 0;
		
		_wp = _mainGrp addWaypoint [_startingPos, 0];
		_wp setWaypointType "MOVE";
		
		// Armed with no cargo, nothing to dismount
		if (_isArmed && !_hasInf) exitWith {				
			if (random 1 > 0.3) then {
				_wp = _mainGrp addWaypoint [_targetPos, 100];
				_wp setWaypointType "SAD";
			};

			_wp = _mainGrp addWaypoint [_targetPos, 250];
			_wp setWaypointType "GUARD";
		};
		
		_wp = _mainGrp addWaypoint [_startingPos, 0];
		_wp setWaypointType "MOVE";
		_wp setWaypointSpeed selectRandom ["FULL","NORMAL","FULL"];
		
		private _radius = (if _hasInf then { 300 } else { if _isArmed then { 100 } else { 200 } }) + random 200;
		
		// If is armed with cargo just unload the cargo, otherwise everyone gets out.
		_wp = _mainGrp addWaypoint [_targetPos, 0];
		_wp setWaypointType (if _isArmed then { "TR UNLOAD" } else { "GETOUT" });
		_wp setWaypointCompletionRadius _radius;
		_wp setWaypointStatements ["count (fullCrew [vehicle this, 'cargo']) == 0", "if !(local this) exitWith{}; if (random 1 > 0.5) then { [vehicle this, 'SmokeLauncher'] spawn BIS_fnc_fire };"];

		_wp = _mainGrp addWaypoint [_targetPos, 200];
		_wp setWaypointType 'SAD';
		
		_wp = _mainGrp addWaypoint [_targetPos, 50];
		_wp setWaypointType "GUARD";
		
		if !(_isArmed) then { 
			_grpVeh setVehicleLock 'UNLOCKED' 
		};
		
		if _hasInf then {
			{
				_wp = _x addWaypoint [_targetPos, 0];
				_wp setWaypointType "GETOUT";
				_wp setWaypointCompletionRadius _radius;
				
				_wp = _x addWaypoint [_targetPos, 300];
				_wp setWaypointType 'SAD';
				
				_wp = _x addWaypoint [_targetPos, 50];
				_wp setWaypointType 'GUARD';
			} forEach _suppGrps;
		};
	};
};

true