#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * What the weapons a unit carries outside its loadout weigh, in config mass: the second primary on the back
 * (WebKnight's or KJW's Two Primary Weapons) and the second handgun (KJW's Two Secondary Weapons), each with
 * its attachments and loaded magazines. They lie in that mod's own variables and in a holder hanging on the
 * soldier - in no cargo and no loadout the engine weighs -, so their whole mass counts, by the rules
 * (aio_items_fnc_getInfo "mass"), the way the engine counts the weapon in the hands: the weapon, every
 * attachment, every loaded magazine at its full weight.
 *
 * Only where the mod's compat addon says this mod weighs it ("weighed" in aio_storage_secondPrimaryMod and
 * aio_storage_secondHandgunMod): WebKnight's mod weighs nothing itself, KJW's own counting is switched off
 * (compat_kjw_twoprimary, compat_kjw_twosecondary). With none of those mods loaded no unit has such a slot
 * and the answer is 0.
 *
 * With ACE it is part of the virtual load (fnc_getExtraLoad, fnc_updateVirtualLoad); without ACE there is no
 * virtual load and fnc_getLoad adds it itself.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * Load, in tenths of a pound like config mass - 0 for no unit and for a unit with nothing there <NUMBER>
 *
 * Example:
 * [player] call aio_weight_fnc_backLoad;
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]]];

if (isNull _unit || {isNil QEFUNC(storage,secondPrimary)}) exitWith {0};

private _load = 0;

{
    _x params ["_modVar", "_slot"];

    private _secondMod = missionNamespace getVariable [_modVar, createHashMap];

    if (_secondMod isEqualType createHashMap && {(_secondMod getOrDefault ["weighed", false]) isEqualTo true}) then {
        ([_unit, _slot] call EFUNC(storage,secondPrimary)) params [["_has", false, [false]], ["_weapon", [], [[]]]];

        if (_has) then {
            {
                // [magazine, rounds] or a class; "" and [] are parts the weapon does not have.
                private _class = if (_x isEqualType []) then {_x param [0, ""]} else {_x};

                if (!isNil "_class" && {_class isEqualType ""} && {_class isNotEqualTo ""}) then {
                    private _mass = ([_class] call EFUNC(items,getInfo)) getOrDefault ["mass", 0];

                    // A class the game does not know - a weapon of a mod that is gone - weighs nothing, never "not a number".
                    if (_mass isEqualType 0 && {finite _mass} && {_mass > 0}) then {
                        _load = _load + _mass;
                    };
                };
            } forEach _weapon;
        };
    };
} forEach [[QEGVAR(storage,secondPrimaryMod), "primary2"], [QEGVAR(storage,secondHandgunMod), "handgun2"]];

_load
