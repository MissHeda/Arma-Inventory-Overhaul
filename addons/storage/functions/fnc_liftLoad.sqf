#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Asks for the engine's weight limit to be taken off a unit's uniform, vest and backpack (setting
 * aio_storage_liftLoad), so the engine's own commands work on them again: canAdd, canAddItemToUniform / Vest /
 * Backpack, addItem, addMagazine, the Take actions - and with them ACE's ace_common_fnc_addToInventory, CBA's
 * CBA_fnc_canAddItem and every mod's pick-up that asks the engine first. They all count a container's mass against
 * its maximum load, which the grid of this mod does not: a container the cells still have room in is "full" to the
 * engine, the pick-up is refused, put beside the player or lost. With the limit off the engine always takes the
 * thing, and the grid decides as for any other add: a free cell, else the next container, else the ground (the
 * surplus pass and the overflow sweep).
 *
 * The limit is the container object's (setMaxLoad, server only, kept for players who join later): fnc_liftLoadRun
 * sets it on the server. A new uniform, vest or backpack is a new object with its config's load again, so this is
 * asked at every trigger that notes a unit (fnc_queueMigrate), for a new unit (InitPost) and, for the player, every
 * LIFT_WATCH seconds. Cheap when nothing is due: three maxLoad per call. A container whose load is 0 by its config
 * (ACE's Telescopic Ladder) holds nothing and is left alone. Not for the unit an arsenal open here is dressing: it gets new
 * containers at every pick, and its own adds and take-backs stay as they are until it closed.
 *
 * With the setting off, a limit taken off before is put back to the config's.
 *
 * A container is asked for at most LIFT_TRIES times, LIFT_RETRY seconds apart (the server may not know a new
 * container yet); after the last one the RPT says that the limit could not be changed.
 *
 * Arguments:
 * 0: Unit, local here <OBJECT>
 *
 * Return Value:
 * Asked for <BOOL>
 *
 * Example:
 * [player] call aio_storage_fnc_liftLoad;
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]]];

if (is3DEN || {isNull _unit} || {!local _unit} || {!(_unit isKindOf "CAManBase")}) exitWith {false};

// The unit an arsenal on this machine is dressing (ACE's centre, the vanilla one's, else the player) waits for it to close.
if (
    hasInterface
    && {ARSENAL_OPEN}
    && {_unit in [
        missionNamespace getVariable ["ACE_player", player],
        missionNamespace getVariable [QACEGVAR(arsenal,center), objNull],
        missionNamespace getVariable ["BIS_fnc_arsenal_center", objNull]
    ]}
) exitWith {false};

private _lift = missionNamespace getVariable [QGVAR(liftLoad), true];
private _now = diag_tickTime;
private _ask = false;

{
    if (!isNull _x) then {
        private _load = maxLoad _x;

        // Due: a limit to take off (not a container that holds nothing by its config), or one to put back.
        if ([_load >= LIFTED_LOAD, _load > 0 && {_load < LIFTED_LOAD}] select _lift) then {
            (_x getVariable [QGVAR(liftAsked), [0, 0, _lift]]) params ["_notBefore", "_tries", "_way"];

            // Asked the other way round before (the setting changed): counted anew.
            if (_way isNotEqualTo _lift) then {
                _notBefore = 0;
                _tries = 0;
            };

            if (_now >= _notBefore) then {
                if (_tries < LIFT_TRIES) then {
                    _x setVariable [QGVAR(liftAsked), [_now + LIFT_RETRY, _tries + 1, _lift]];
                    _ask = true;
                } else {
                    // Still due a while after the last ask: said once, then left alone.
                    if (_tries isEqualTo LIFT_TRIES) then {
                        _x setVariable [QGVAR(liftAsked), [_now, _tries + 1, _lift]];
                        WARNING_3("The weight limit of %1 (%2, worn by %3) did not change when asked - the engine's canAdd and addItem keep to it.",typeOf _x,_load,_unit);
                    };
                };
            };
        };
    };
} forEach [uniformContainer _unit, vestContainer _unit, backpackContainer _unit];

if (!_ask) exitWith {false};

if (isServer) then {
    [_unit] call FUNC(liftLoadRun);
} else {
    [QGVAR(liftLoadRun), [_unit]] call CBA_fnc_serverEvent;
};

true
