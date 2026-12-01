#include "..\script_component.hpp"
#include "..\defines.hpp"
/*
 * Author: Miss Heda
 * The vanilla arsenal opened though nothing here let it (arsenalOpened): a display created directly, or
 * BIS_fnc_arsenal's entry lost to another mod. Its display is closed a frame later and this addon blocks it
 * or opens ACE Arsenal with the same items, unless the vanilla one is meant to stay.
 *
 * The vanilla one stays when the setting says so, in the editor, in BI's showcase, in Warlords, for a
 * mission that opted out or hooks the arsenal itself (the same rules as fnc_handleBIOpen), and when
 * fnc_handleBIOpen already let this open through (GVAR(biLetThrough)). The display is closed from outside,
 * a frame later, with exit code 2: the vanilla arsenal has run its own start by then, so its exit tears it
 * down properly. Closing it from its own load would leave a camera nobody removes.
 *
 * Registered at preInit for every mission; also registered here are the openings and closings that the
 * "leave it alone" mode reports from (fnc_biLeaveAlone) and the end of the mark of a vanilla open.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call aio_arsenal_fnc_biSafetyNet;
 *
 * Public: No
 */

// The vanilla arsenal opened.
[missionNamespace, "arsenalOpened", {
    params [["_opened", displayNull, [displayNull]]];

    // Another mod's arsenal this addon's wrapper replaced and could not hand on to (fnc_biChain): its extra tabs, which
    // BI's code does not manage, are hidden, so that BI's right column takes clicks - in the editor too.
    [_opened] call FUNC(biHideStray);

    if (!hasInterface || {is3DEN}) exitWith {};

    // Its start has just put every container on anew from class names (its "ListSelectCurrent" picks the worn
    // ones, each pick re-adds them): a uniform that lay in the backpack is a new, empty one. Filled again from
    // what was noted before the open, whatever happens to this window next (fnc_keepNested).
    ["check"] call FUNC(keepNested);

    // An arsenal with a stock of its own (fnc_poolClaim): it stays, with the grid panel when its adapter asks for it.
    if ([] call FUNC(poolClaim)) exitWith {
        if (([] call (GVAR(biClaim) getOrDefault ["panel", {false}])) isEqualTo true) then {
            [{_this call FUNC(biOpened)}, [_opened]] call EFUNC(gui,later);
        };
    };

    private _mode = missionNamespace getVariable [QGVAR(biArsenal), "vanilla"];
    private _passThrough = missionNamespace getVariable ["aio_arsenal_biPassThrough", -1];

    if (
        _mode in ["vanilla", "grid"] || {GVAR(biLetThrough)} || {!GVAR(ready)} || {_passThrough isEqualTo true}
        || {missionName isEqualTo "Arsenal" && {!isNil "arsenal_fnc_opened"}}
        || {!isNil "BIS_WL_arsenalEnabled"}
        || {_mode isEqualTo "ace" && {_passThrough isEqualTo -1} && {call FUNC(biMissionHooks)}}
    ) exitWith {
        // It stays: with the grid panel beside its list (fnc_biOpened) where the setting asks for it, or where there is
        // no ACE Arsenal to open instead. What "Open ACE Arsenal" lets through (Eden, a mission's own arsenal) stays vanilla.
        if (_mode isEqualTo "grid" || {_mode isEqualTo "ace" && {!GVAR(ready)}}) then {
            [{_this call FUNC(biOpened)}, [_opened]] call EFUNC(gui,later);
        };
    };

    // What the vanilla arsenal was opened for, before it forgets.
    private _center = missionNamespace getVariable ["BIS_fnc_arsenal_center", player];
    private _cargo = missionNamespace getVariable ["BIS_fnc_arsenal_cargo", objNull];
    private _full = missionNamespace getVariable ["BIS_fnc_arsenal_fullArsenal", false];

    [{
        params ["_center", "_cargo", "_full", "_mode"];

        // Init has run: the vanilla display goes with its own exit.
        private _display = uiNamespace getVariable ["RscDisplayArsenal", displayNull];

        if (!isNull _display) then {
            _display closeDisplay 2;
        };

        // Not in Zeus: it is never stopped.
        if (_mode isEqualTo "block" && {isNull (findDisplay 312)}) exitWith {
            call FUNC(showBlocked);
        };

        if (isNull _center || {!local _center}) exitWith {};

        ([_cargo, _full, _center] call FUNC(biItems)) params ["_all", "_classes"];

        [[_cargo, _center] select isNull _cargo, _center, _all, _classes] call FUNC(openBI);
    }, [_center, _cargo, _full, _mode]] call EFUNC(gui,later);
}] call BIS_fnc_addScriptedEventHandler;

// The "leave it alone" mode reports what does not fit once the vanilla arsenal closed.
[missionNamespace, "arsenalPreOpen", {
    params [["_display", displayNull], ["_center", objNull, [objNull]]];

    // What the uniforms, vests and backpacks in the unit's containers hold, noted before the vanilla arsenal
    // rebuilds them, whichever arsenal ends up open (fnc_keepNested).
    if (hasInterface && {!is3DEN}) then {
        ["start", _center] call FUNC(keepNested);
    };

    private _mode = missionNamespace getVariable [QGVAR(biArsenal), "vanilla"];

    if (_mode in ["vanilla", "grid"] || {!GVAR(ready)} || {[] call FUNC(poolClaim)}) then {
        ["open", _center] call FUNC(biLeaveAlone);
    };
}] call BIS_fnc_addScriptedEventHandler;

[missionNamespace, "arsenalClosed", {
    // The vanilla window is gone: a last look at the uniforms in the containers (fnc_keepNested), and the next
    // open is judged anew.
    ["stop"] call FUNC(keepNested);

    GVAR(biLetThrough) = false;
    GVAR(biClaim) = createHashMap;

    ["closed", objNull] call FUNC(biLeaveAlone);
}] call BIS_fnc_addScriptedEventHandler;
