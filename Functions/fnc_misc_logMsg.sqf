//zmm_fnc_misc_logMsg
params [["_lev", "INFO"], ["_msg", ""]];

if ( missionNamespace getVariable ["ZMM_Debug", false] || !(toUpper _lev isEqualTo "DEBUG") ) then { 
	diag_log text format ["[ZMM] [%1] %2", _lev, _msg];
};

if ( missionNamespace getVariable ["ZMM_Debug", false] || toUpper _lev isEqualTo "ERROR" ) then { 
	format ["[ZMM] [%1] %2", _lev, _msg] remoteExec ["SystemChat"]
} else {
	systemChat format ["[ZMM] [%1] %2", _lev, _msg]
};