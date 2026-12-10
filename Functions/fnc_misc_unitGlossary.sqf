// zmm_fnc_misc_unitGlossary
//[] call zmm_fnc_misc_unitGlossary; // Displays configured units for WEST, EAST and INDEPENDENT.
if (!hasInterface) exitWith {};

private _sides = [
	[WEST, "#4080FF", "\A3\ui_f\data\map\markers\nato\b_inf.paa"],
	[EAST, "#FF4040", "\A3\ui_f\data\map\markers\nato\o_inf.paa"],
	[INDEPENDENT, "#80FF00", "\A3\ui_f\data\map\markers\nato\n_inf.paa"]
];

private _categories = [
	[
		"Ground Vehicles",
		["Truck", "Light", "Medium", "Heavy"],
		"\A3\ui_f\data\map\markers\nato\b_armor.paa"
	],
	[
		"Aircraft",
		["Air", "CasP", "CasH"],
		"\A3\ui_f\data\map\markers\nato\b_air.paa"
	],
	[
		"Combat Support",
		["Cas", "Static"],
		"\A3\ui_f\data\map\markers\nato\b_art.paa"
	]
];

// Escape display names before inserting them into diary HTML.
private _fnc_escapeHTML = {
	params ["_text"];

	private _result = "";

	{
		_result = _result + (
			switch (_x) do {
				case 38:  {"&amp;"};
				case 60:  {"&lt;"};
				case 62:  {"&gt;"};
				case 34:  {"&quot;"};
				case 39:  {"&#39;"};
				default   {toString [_x]};
			}
		);
	} forEach toArray _text;

	_result
};

// Retrieve display names and icons from ZMM configurations.
private _fnc_getUnits = {
	params ["_sideKey", "_configNames"];

	private _units = [];

	{
		private _varName = format ["ZMM_%1_%2", _sideKey, _x];
		private _config = missionNamespace getVariable [_varName, []];

		{
			private _class = if (_x isEqualType []) then {
				_x param [0, ""]
			} else {
				_x
			};

			if (_class isEqualType "" && {
				isClass (configFile >> "CfgVehicles" >> _class)
			}) then {
				private _cfg = configFile >> "CfgVehicles" >> _class;

				private _displayName = getText (_cfg >> "displayName");
				if (_displayName isEqualTo "") then {
					_displayName = _class;
				};

				// Resolve the configured vehicle icon.
				private _iconName = getText (_cfg >> "icon");
				private _icon = "";

				if (_iconName != "") then {
					if (_iconName select [0, 1] == "\") then {
						_icon = _iconName;
					} else {
						_icon = getText (
							configFile >> "CfgVehicleIcons" >> _iconName
						);
					};
				};

				// Fallback for classes without a usable icon.
				if (_icon isEqualTo "") then {
					_icon = "\A3\ui_f\data\map\vehicleicons\iconMan_ca.paa";
				};

				_units pushBackUnique [
					_displayName,
					_icon
				];
			};
		} forEach _config;

	} forEach _configNames;

	_units sort true;
	_units
};

private _html = "
<font color='#80FF00' size='18'>UNIT INTELLIGENCE</font><br/>
The following forces may be encountered during operations.<br>Actual enemy deployments will vary depending on the mission.
<br/><br/>
";

{
	_x params ["_side", "_sideColour", "_sideIcon"];

	private _sideHTML = "";
	/*private _sideHTML = format [
		"<img image='%1' color='%2' width='45' height='45'/> <font color='%2' size='16'>%1</font><br/><br/>",
		_sideIcon,
		_sideColour
	];*/

	private _sideHasUnits = false;

	{
		_x params ["_category", "_configNames", "_icon"];

		private _units = [_side, _configNames] call _fnc_getUnits;

		if !(_units isEqualTo []) then {
			_sideHasUnits = true;

			_sideHTML = _sideHTML + format [
				"<font color='%2'>%1 %3</font><br/>",
				_side,
				_sideColour,
				_category
			];

			{
				_x params ["_displayName", "_unitIcon"];

				_sideHTML = _sideHTML + format [
					"<img image='%1' width='20' height='20'/> %2<br/>",
					_unitIcon,
					[_displayName] call _fnc_escapeHTML
				];
			} forEach _units;

			_sideHTML = _sideHTML + "<br/>";
		};

	} forEach _categories;

	if (_sideHasUnits) then {
		_html = _html + _sideHTML;
	};

} forEach _sides;

// Remove previous record if this script has already run.
if (!isNil "DiaryRecord_ZMMUnits") then {
	player removeDiaryRecord ["Diary", DiaryRecord_ZMMUnits];
};

DiaryRecord_ZMMUnits = player createDiaryRecord [ "Diary", ["Unit Intelligence", _html]];

true