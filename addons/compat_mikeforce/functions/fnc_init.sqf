#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * At postInit, on a machine with a player: Mike Force's item menu as rows of the window's right-click menu. Nothing
 * outside Mike Force (fnc_isLoaded).
 *
 * Mike Force's menu (fn_ui_sub_menu.sqf) builds one button per entry of CfgItemInteractions >> <class> >>
 * interactActions[] - the mission's class if it has one, else the game config's - each entry
 * {text, code, condition, mode, fail code}: Eat, Drink, Take medicine run "call vn_mf_fnc_consume;". The same entries
 * become rows here (aio_gui_fnc_addMenuEntry), one per entry, id "aio_mikeforce_<class>_<index>", on the player's own
 * uniform, vest and backpack only (MF_SLOTS - the only lists Mike Force hooks; its consume takes from the player's
 * gear whatever was clicked). fnc_menuShow decides whether a row shows, fnc_menuRun runs it.
 *
 * Left out:
 *   - AllAmmoSettings: its rows (Mike Force's ammo repack) are added to every magazine; the window repacks itself.
 *   - Classes that are no item (snake_bite, dirty_water, remove_attributes: Mike Force's own stat entries).
 * A double click on these items opens the right-click menu (aio_gui_fnc_setDoubleClick "menu"), as it opened Mike
 * Force's menu. Items Mike Force marks disallowRepack = 1 (food, drinks, medicine) get no "Repack" row of the window
 * either (aio_gui_fnc_hideMenuEntry "repack").
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Mike Force is there and its menu was added <BOOL>
 *
 * Example:
 * call aio_compat_mikeforce_fnc_init;
 *
 * Public: No
 */

if (!hasInterface || {!(call FUNC(isLoaded))}) exitWith {false};

// The mission's classes win over the game config's of the same name, as in Mike Force's menu.
private _classes = [];
private _seen = createHashMap;

{
    {
        private _name = toLowerANSI configName _x;

        if !(_name in _seen) then {
            _seen set [_name, true];
            _classes pushBack _x;
        };
    } forEach configProperties [_x, "isClass _x", true];
} forEach [missionConfigFile >> "CfgItemInteractions", configFile >> "CfgItemInteractions"];

private _menuItems = [];
private _noRepack = [];
private _rows = 0;

{
    private _config = _x;
    private _class = configName _config;

    if (toLowerANSI _class isEqualTo MF_REPACK_CLASS) then {continue};
    if (!isClass (configFile >> "CfgMagazines" >> _class) && {!isClass (configFile >> "CfgWeapons" >> _class)}) then {continue};

    if (getNumber (_config >> "disallowRepack") isEqualTo 1) then {_noRepack pushBack _class};

    private _actions = getArray (_config >> "interactActions");
    private _added = 0;

    {
        if !(_x isEqualType []) then {continue};

        _x params [["_text", "", [""]], ["_code", "", [""]], ["_condition", "true", [""]], ["_mode", 0, [0]], ["_fail", "", [""]]];

        if (_text isEqualTo "" || {_code isEqualTo "" && {_fail isEqualTo ""}}) then {continue};
        if (_condition isEqualTo "") then {_condition = "true"};

        private _id = format ["aio_mikeforce_%1_%2", _class, _forEachIndex];

        [
            _id,
            [_class],
            _text,
            {_this call FUNC(menuRun)},
            {_this call FUNC(menuShow)},
            {true},
            false,
            MF_SLOTS,
            false,
            "",
            [_class, compile _code, compile _condition, _mode, compile _fail]
        ] call EFUNC(gui,addMenuEntry);

        _added = _added + 1;
    } forEach _actions;

    if (_added > 0) then {
        _menuItems pushBack _class;
        _rows = _rows + _added;
    };
} forEach _classes;

if (_menuItems isNotEqualTo []) then {
    [_menuItems, "menu"] call EFUNC(gui,setDoubleClick);
};

if (_noRepack isNotEqualTo []) then {
    [["repack"], _noRepack] call EFUNC(gui,hideMenuEntry);
};

INFO_2("Mike Force: %1 rows of its item menu on %2 items.",_rows,count _menuItems);

true
