#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * On the server: takes the engine's weight limit off a unit's uniform, vest and backpack, or puts it back
 * (fnc_liftLoad asks, the event aio_storage_liftLoadRun). setMaxLoad works on the server only and is kept for
 * players who join later. Which way is this machine's own setting (aio_storage_liftLoad, the same for everyone),
 * not the asker's word.
 *
 * Off: LIFTED_LOAD, far above anything a person carries, so canAdd and the engine's adds never stop at a
 * container's mass. A container whose load is 0 holds nothing by its config and stays so. Back: the load of the
 * container's config (aio_storage_fnc_getMaxLoad). A container the server does not know yet is null here and is
 * skipped; the asker asks again.
 *
 * Arguments:
 * 0: Unit <OBJECT>
 *
 * Return Value:
 * How many containers were changed <NUMBER>
 *
 * Example:
 * [player] call aio_storage_fnc_liftLoadRun;
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]]];

if (!isServer || {isNull _unit} || {!(_unit isKindOf "CAManBase")}) exitWith {0};

private _lift = missionNamespace getVariable [QGVAR(liftLoad), true];
private _changed = 0;

{
    if (!isNull _x) then {
        private _load = maxLoad _x;

        if (_lift) then {
            if (_load > 0 && {_load < LIFTED_LOAD}) then {
                _x setMaxLoad LIFTED_LOAD;
                _changed = _changed + 1;
            };
        } else {
            if (_load >= LIFTED_LOAD) then {
                _x setMaxLoad (([_x] call FUNC(getMaxLoad)) max 0);
                _changed = _changed + 1;
            };
        };
    };
} forEach [uniformContainer _unit, vestContainer _unit, backpackContainer _unit];

_changed
