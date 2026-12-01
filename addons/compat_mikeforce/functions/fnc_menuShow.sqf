#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Whether a row of Mike Force's item menu (fnc_init) shows for an item of the right-click menu: on the player's own
 * gear only (Mike Force's consume works on the player), for exactly the class the row was made for (CBA's menu may
 * offer it to a child class, which Mike Force does not list), and as Mike Force's menu decides: an entry of mode 0
 * shows only while its condition is true, one of mode 1 always (fn_ui_sub_menu.sqf). The condition sees _thisItem and
 * _thisItemType, as in Mike Force's menu.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 * 1: Container <OBJECT>
 * 2: Item class <STRING>
 * 3: CBA slot <STRING>
 * 4: The row's params: [class, code, condition, mode, fail code] <ARRAY>
 *
 * Return Value:
 * Shown <BOOL>
 *
 * Example:
 * _this call aio_compat_mikeforce_fnc_menuShow;
 *
 * Public: No
 */

params ["_unit", "_container", ["_item", "", [""]], "_slot", ["_params", [], [[]]]];

_params params [["_class", "", [""]], ["_code", {}, [{}]], ["_condition", {true}, [{}]], ["_mode", 0, [0]]];

if (_unit isNotEqualTo player || {toLowerANSI _item isNotEqualTo toLowerANSI _class}) exitWith {false};

if (_mode isEqualTo 1) exitWith {true};

private _thisItem = _class;
private _thisItemType = [_class] call FUNC(itemType);

(call _condition) isEqualTo true
