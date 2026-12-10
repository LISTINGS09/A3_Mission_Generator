// zmm_fnc_misc_checkConfig
params [["_side", EAST]];

private _configs = ["Man","Man_SF","Truck","Light","Medium","Heavy","Air","Para","CasP","CasH","Cas","Boat","Static","Util"];

{
	private _varName = format ["ZMM_%1_%2", _side, _x];
	private _config = missionNamespace getVariable [_varName, []];
	private _clean = [];

	if (_x in ["Man","Man_SF"]) then {
		if (count _config > 1 && {(_config # 0) isEqualType ""} && {(_config # 1) isEqualType 0}) then {
			for "_i" from 0 to (count _config - 1) step 2 do {
				if (_i + 1 >= count _config) exitWith {
					["ERROR", format ["%1: Incomplete weighted entry", _varName]] call zmm_fnc_misc_logMsg;
				};
				private _class = _config # _i;
				private _weight = _config # (_i + 1);
				if (_class isEqualType "" && {_weight isEqualType 0} && {isClass (configFile >> "CfgVehicles" >> _class)}) then {
					_clean append [_class, _weight];
				} else {
					["ERROR", format ["%1: Invalid Unit: %2", _varName, _class]] call zmm_fnc_misc_logMsg;
				};
			};
		} else {
			{
				if (_x isEqualType "" && {isClass (configFile >> "CfgVehicles" >> _x)}) then {
					_clean pushBack _x;
				} else {
					["ERROR", format ["%1: Invalid Unit: %2", _varName, _x]] call zmm_fnc_misc_logMsg;
				};
			} forEach _config;
		};
	} else {
		{
			private _obj = if (_x isEqualType []) then {_x param [0, ""]} else {_x};
			private _valid = if (_obj isEqualType "") then {isClass (configFile >> "CfgVehicles" >> _obj)} else {isClass _obj};

			if (_valid) then {
				_clean pushBack _x;
			} else {
				["ERROR", format ["%1: Invalid Config: %2", _varName, _obj]] call zmm_fnc_misc_logMsg;
			};
		} forEach _config;
	};

	if (count _clean > 0) then { missionNamespace setVariable [_varName, _clean, true]; };
} forEach _configs;

//["scripts\ZMM\Functions\fnc_misc_unitGlossary.sqf"] remoteExec ["execVM", 0];