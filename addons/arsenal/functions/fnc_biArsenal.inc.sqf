// BIS_fnc_arsenal, with "Open" asked first whether this mod takes it (aio_arsenal_fnc_handleBIOpen). Every
// other mode runs the vanilla arsenal's own code untouched: the Virtual Garage and BI's display call them, the
// display's draw3D every frame. No script_component.hpp: BI's file defines ERROR, CONDITION and more of its own, and
// every name here is prefixed - BI assigns locals without private, which would overwrite ours.
// The vanilla arsenal's own code is the file another mod gave this entry before this addon took it (S.O.G. Prairie
// Fire replaces it with tabs of its own), found once per game at preInit (aio_arsenal_fnc_biChain) and kept compiled
// in uiNamespace aio_arsenal_biChained; without one, BI's file, included here.
// The unary param, as BI's own first lines: it takes a missing _this ("call BIS_fnc_arsenal" from a scope
// without one), where "_this param" would fail.
private _aioMode = param [0, "Open", [displayNull, ""]];
private _aioTaken = false;

if (_aioMode isEqualType "" && {_aioMode == "Open"} && {!is3DEN}) then {
    // BI calls itself under "with uiNamespace do"; the handler's globals live in the mission namespace.
    with missionNamespace do {
        _aioTaken = [param [1, []]] call (missionNamespace getVariable ["aio_arsenal_fnc_handleBIOpen", {false}]);
    };
};

if (_aioTaken isEqualTo true) exitWith {nil};

// The vanilla arsenal's function, untouched: its "_this = param [1, []]" stays inside this scope, and its return value
// (KeyDown blocking and Preload's "rebuilt" depend on it) is handed on. A missing _this becomes [] - a nil
// left argument would skip the call altogether, and BI reads [] exactly as it reads nothing.
private _aioArgs = if (isNil "_this") then {[]} else {_this};
private _aioChained = uiNamespace getVariable "aio_arsenal_biChained";
private _aioResult = if (isNil "_aioChained") then {
    _aioArgs call {
        #include "\a3\functions_f_bootcamp\Inventory\fn_arsenal.sqf"
    }
} else {
    _aioArgs call _aioChained
};

// A catalog BI has just built: kept as it came, so an open can tell what a mission changed in it since.
if (_aioMode isEqualTo "Preload" && {!isNil "_aioResult"} && {_aioResult isEqualTo true}) then {
    missionNamespace setVariable ["aio_arsenal_biCatalogBase", +(missionNamespace getVariable ["bis_fnc_arsenal_data", []])];
};

if (isNil "_aioResult") exitWith {nil};

_aioResult
