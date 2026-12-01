#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * A row of Mike Force's item menu clicked (fnc_init): what a button of Mike Force's own menu does (fn_ui_sub_menu.sqf).
 *
 * Mike Force's code takes the item from uiNamespace vn_mf_interacted_item - [name, class, picture, value], as its menu
 * stores it for the row clicked - and its locals _thisItem and _thisItemType; both are set here. An entry of mode 1
 * runs its fail code while its condition is true and its code otherwise, exactly as Mike Force's menu does; mode 0 its
 * code. vn_mf_fnc_consume then takes every magazine of the class out of the player's uniform, vest and backpack
 * (removeMagazines) and adds back what is left, full ones and one remainder (addMagazine), and tells the server
 * ("eatdrink"). The engine adds them back wherever it finds room, so where the player's things lay is noted before
 * and written back after (aio_storage_fnc_onLoadoutGet / fnc_onLoadoutPlaces, as compat_antistasi does around Mag
 * Repack): each magazine finds its cell again by its kind, the remainder too. The unit's surplus is looked at after
 * (aio_storage_fnc_queueMigrate), and the open window looks again (aio_gui_fnc_requestRebuild).
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Container <OBJECT>
 * 2: Item class <STRING>
 * 3: CBA slot <STRING>
 * 4: The row's params: [class, code, condition, mode, fail code] <ARRAY>
 *
 * Return Value:
 * false - the menu closes <BOOL>
 *
 * Example:
 * _this call aio_compat_mikeforce_fnc_menuRun;
 *
 * Public: No
 */

params ["_unit", "_container", ["_item", "", [""]], "_slot", ["_params", [], [[]]]];

_params params [["_class", "", [""]], ["_code", {}, [{}]], ["_condition", {true}, [{}]], ["_mode", 0, [0]], ["_fail", {}, [{}]]];

if (_unit isNotEqualTo player || {_class isEqualTo ""}) exitWith {false};

private _thisItem = _class;
private _thisItemType = [_class] call FUNC(itemType);

private _run = _code;

if (_mode isEqualTo 1 && {(call _condition) isEqualTo true}) then {
    _run = _fail;
};

private _config = configFile >> "CfgWeapons" >> _class;

if (!isClass _config) then {
    _config = configFile >> "CfgMagazines" >> _class;
};

uiNamespace setVariable ["vn_mf_interacted_item", [getText (_config >> "displayName"), _class, getText (_config >> "picture"), 0]];

// Where everything lay, before Mike Force takes the class out and adds it back.
private _extended = createHashMap;
[_unit, getUnitLoadout _unit, _extended] call EFUNC(storage,onLoadoutGet);
private _layout = _extended getOrDefault ["aio_layout", []];

call _run;

if ((_layout param [0, 0]) isEqualTo 1 && {(_layout param [1, []]) isEqualType []}) then {
    [_unit, _layout select 1] call EFUNC(storage,onLoadoutPlaces);
};

[_unit] call EFUNC(storage,queueMigrate);

// The window looks again at once, and once more after the places were written (a frame later).
call EFUNC(gui,requestRebuild);
[{call EFUNC(gui,requestRebuild)}, [], 2] call CBA_fnc_execAfterNFrames;

false
