// Area IED Spawning
// Spawns random debris and IEDs around a location.
// Urban areas receive more debris than rural areas.
//
// Usage:
// [69, nil, 4] spawn zmm_fnc_areaIED;
// [69, nil, 4, 300, 0.35] spawn zmm_fnc_areaIED;

if (!isServer) exitWith {};

params [
    ["_zoneID", 0],
    ["_centre", []],
    ["_count", -1],
    ["_radius", -1],
    ["_iedChance", 0.35]
];

// Resolve defaults
if (_centre isEqualTo []) then {
    _centre = missionNamespace getVariable [
        format ["ZMM_%1_Location", _zoneID],
        [0,0,0]
    ];
};

if (_count < 0) then {
    _count = missionNamespace getVariable [
        format ["ZMM_%1_IEDs", _zoneID],
        10
    ];
};

if (_radius < 0) then {
    _radius = missionNamespace getVariable [
        format ["ZMM_%1_Radius", _zoneID],
        300
    ];
};

// Validate settings
if (_centre isEqualTo [0,0,0]) exitWith {
    ["ERROR", format [
        "Zone %1 - Invalid IED location: %2",
        _zoneID,
        _centre
    ]] call zmm_fnc_misc_logMsg;
};

if (_count <= 0) exitWith {};

_iedChance = (_iedChance max 0) min 1;

// Determine urban/rural area
private _nearestBuilding = nearestBuilding _centre;
private _isUrbanArea = !isNull _nearestBuilding && {
    _centre distance2D _nearestBuilding < 150
};

// Urban areas receive more debris
private _density = if (_isUrbanArea) then { 5 } else { 3 };

private _totalObjects = (_count * _density) max 6;
private _mineLocs = [];

// Debris selection
private _debrisUrban = [
    "Land_Garbage_square3_F",
    "Land_Garbage_square5_F",
    "Land_Garbage_line_F",
    "Land_GarbagePallet_F",
    "Land_Pallets_F",
    "Land_WoodenCrate_01_F",
    "Land_BarrelEmpty_F",
    "Land_CanisterFuel_F",
    "Land_Tyre_F",
    "Land_Tyres_F",
    "Land_Wreck_Car2_F",
    "Land_Wreck_Car3_F"
];

private _debrisRural = [
    "Land_Garbage_square3_F",
    "Land_Garbage_line_F",
    "Land_Pallets_F",
    "Land_WoodenCrate_01_F",
    "Land_BarrelEmpty_F",
    "Land_Tyre_F",
    "Land_Tyres_F",
    "Land_Wreck_Car2_F",
    "Land_Wreck_Car3_F"
];

// Only use classes available in the current game/mod setup
_debrisUrban = _debrisUrban select {
    isClass (configFile >> "CfgVehicles" >> _x)
};

_debrisRural = _debrisRural select {
    isClass (configFile >> "CfgVehicles" >> _x)
};

// Find suitable positions alongside roads
{
    private _road = _x;

    if ({ _road distance2D _x < 100 } count _mineLocs == 0) then {

        private _connectedRoads = roadsConnectedTo _road;

        if !(_connectedRoads isEqualTo []) then {

            private _bounds = boundingBoxReal _road;

            private _roadWidth = abs (
                ((_bounds # 1) # 0) -
                ((_bounds # 0) # 0)
            ) / 2 + 2;

            private _direction =
                (_road getDir (_connectedRoads # 0)) +
                90 +
                selectRandom [0,180];

            _mineLocs pushBack (
                _road getPos [_roadWidth, _direction]
            );
        };
    };

} forEach (_centre nearRoads _radius);

// Generate additional positions
// First attempt to maintain spacing between objects
for "_attempt" from 1 to (_totalObjects * 30) do {

    if (count _mineLocs >= _totalObjects) exitWith {};

    private _newPos = _centre getPos [
        random _radius,
        random 360
    ];

    if ({ _newPos distance2D _x < 15 } count _mineLocs == 0) then {
        _mineLocs pushBack _newPos;
    };
};

// If necessary, fill remaining positions without spacing restrictions
while { count _mineLocs < _totalObjects } do {

    _mineLocs pushBack (
        _centre getPos [
            random _radius,
            random 360
        ]
    );
};

// Debug
["DEBUG", format [
    "Zone %1 - Area IED - Urban: %2 | Positions: %3 | Max IEDs: %4 | Chance: %5 | Radius: %6m",
    _zoneID,
    _isUrbanArea,
    count _mineLocs,
    _count,
    _iedChance,
    _radius
]] call zmm_fnc_misc_logMsg;

// Generate debris and IEDs
private _iedCount = 0;
private _debrisClasses = if (_isUrbanArea) then {
    _debrisUrban
} else {
    _debrisRural
};

for "_i" from 0 to (_totalObjects - 1) do {

    if (_mineLocs isEqualTo []) exitWith {};

    private _minePos = selectRandom _mineLocs;
    _mineLocs deleteAt (_mineLocs find _minePos);

    // Determine local urban/rural environment
    private _nearestBuilding = nearestBuilding _minePos;

    private _isUrban = !isNull _nearestBuilding && {
        _minePos distance2D _nearestBuilding < 100
    };

    // Create debris
    private _debrisClass = if (_debrisClasses isEqualTo []) then {
        "Land_Garbage_square3_F"
    } else {
        selectRandom _debrisClasses
    };

    private _tempObj = createSimpleObject [
        _debrisClass,
        AGLToASL _minePos
    ];

    _tempObj setVectorUp (surfaceNormal _minePos);
    _tempObj setDir random 360;

    // Random chance of placing an IED at this debris position
    if (
        _iedCount < _count &&
        { random 1 < _iedChance }
    ) then {

        // Select IED type
        private _mineClass = if (_isUrban) then {
            selectRandom [
                "IEDUrbanBig_F",
                "IEDUrbanSmall_F"
            ]
        } else {
            selectRandom [
                "IEDLandBig_F",
                "IEDLandSmall_F"
            ]
        };

        // Create mine
        private _mineObj = createMine [
            _mineClass,
            _minePos vectorAdd [0,0,0.1],
            [],
            1
        ];

        if (!isNull _mineObj) then {

            _iedCount = _iedCount + 1;

            _mineObj setDir random 360;

            // Server-local debug marker
            private _mineMkr = createMarkerLocal [
                format ["OBLK_%1_%2", _zoneID, _i],
                _minePos
            ];

            _mineMkr setMarkerTypeLocal "mil_dot";
            _mineMkr setMarkerColorLocal "ColorRed";
            _mineMkr setMarkerTextLocal format [
                "IED_%1",
                _iedCount
            ];

            // Create player detection trigger
            private _mineTrigger = createTrigger [
                "EmptyDetector",
                _mineObj,
                false
            ];

            _mineTrigger setTriggerActivation [
                "ANYPLAYER",
                "PRESENT",
                false
            ];

            _mineTrigger setTriggerArea [
                10,
                10,
                5,
                false
            ];

            _mineTrigger setTriggerStatements [

                // Activation condition
                "{ stance _x != 'PRONE' && speed _x > 6 } count thisList > 0",

                // Activation statement
                "
                if ({ thisTrigger distance2D _x < 1.5 } count allMines > 0) then {

                    private _explosives = configProperties [
                        configFile >> 'CfgAmmo',
                        'isClass _x'
                    ] select {

                        !(getText (_x >> 'simulation') in [
                            'shotShell',
                            'shotSubmunitions',
                            'laserDesignate',
                            ''
                        ]) &&
                        getNumber (_x >> 'explosive') isEqualTo 1 &&
                        getNumber (_x >> 'indirectHitRange') > 1 &&
                        getNumber (_x >> 'indirectHitRange') < 10 &&
                        getNumber (_x >> 'explosionTime') < 1 &&
                        getNumber (_x >> 'hit') > 0
                    };

                    private _ammo = if (count _explosives > 0) then {

                        configName (selectRandom _explosives)

                    } else {

                        selectRandom [
                            'Bo_Mk82',
                            'Rocket_03_HE_F',
                            'M_Mo_82mm_AT_LG',
                            'Bo_GBU12_LGB',
                            'Bo_GBU12_LGB_MI10',
                            'HelicopterExploSmall'
                        ];
                    };

                    createVehicle [
                        _ammo,
                        getPosATL thisTrigger,
                        [],
                        0,
                        'CAN_COLLIDE'
                    ];

                    createVehicle [
                        'Crater',
                        getPosATL thisTrigger,
                        [],
                        0,
                        'CAN_COLLIDE'
                    ];

                    {
                        deleteVehicle _x;
                    } forEach (
                        allMines select {
                            thisTrigger distance2D _x < 1.5
                        }
                    );
                };

                deleteVehicle thisTrigger;
                ",
                ""
            ];
        };
    };
};

// Final summary
["DEBUG", format [
    "Zone %1 - Area IED - Finished | Debris: %2 | IEDs: %3",
    _zoneID,
    _totalObjects,
    _iedCount
]] call zmm_fnc_misc_logMsg;