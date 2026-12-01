#include "..\script_component.hpp"
#include "..\defines.hpp"
/*
 * Author: Miss Heda
 * The vanilla arsenal opened while another mod's BIS_fnc_arsenal is lost (fnc_biChain could not find its file, so BI's
 * runs): the controls that mod's display adds beyond BI's 27 tabs are hidden and disabled. BI's code knows only the
 * tab types 0-26 and leaves such controls as the display made them - S.O.G. Prairie Fire's insignia tabs (IDC 957/958,
 * lists 987/988) lay over the right column, which took no clicks then. Their features are gone, BI's work.
 *
 * Hidden are the IDCs of tab types 27 to 29 in each of BI's ranges (\a3\ui_f\hpp\defineResinclDesign.inc): sort 800,
 * icon background 830, disabled list 860, icon 900, tab 930 and list 960, plus the type. None of them is BI's own.
 * Nothing at all while the other mod's file is found or no other mod changed the entry.
 *
 * Arguments:
 * 0: The vanilla arsenal's display <DISPLAY>
 *
 * Return Value:
 * How many controls were hidden <NUMBER>
 *
 * Example:
 * [_display] call aio_arsenal_fnc_biHideStray;
 *
 * Public: No
 */

params [["_display", displayNull, [displayNull]]];

if (isNull _display || {!(uiNamespace getVariable [QGVAR(biLost), false])}) exitWith {0};

private _idcs = [];

{
    private _base = _x;
    {_idcs pushBack (_base + _x)} forEach BI_STRAY_TYPES;
} forEach BI_STRAY_BASES;

private _hidden = 0;

{
    if (ctrlIDC _x in _idcs) then {
        _x ctrlShow false;
        _x ctrlEnable false;
        _hidden = _hidden + 1;
    };
} forEach allControls _display;

if (_hidden > 0) then {
    INFO_1("Vanilla arsenal: %1 controls of another mod's lost arsenal hidden.",_hidden);
};

_hidden
