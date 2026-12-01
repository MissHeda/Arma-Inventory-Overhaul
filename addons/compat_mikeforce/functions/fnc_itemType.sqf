#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * What Mike Force's menu hands its rows as _thisItemType (fn_ui_sub_menu.sqf): the type of the class in CfgWeapons,
 * else in CfgMagazines.
 *
 * Arguments:
 * 0: Class <STRING>
 *
 * Return Value:
 * Its config type <NUMBER>
 *
 * Example:
 * ["vn_prop_drink_01"] call aio_compat_mikeforce_fnc_itemType;
 *
 * Public: No
 */

params [["_class", "", [""]]];

private _config = configFile >> "CfgWeapons" >> _class;

if (!isClass _config) then {
    _config = configFile >> "CfgMagazines" >> _class;
};

getNumber (_config >> "type")
