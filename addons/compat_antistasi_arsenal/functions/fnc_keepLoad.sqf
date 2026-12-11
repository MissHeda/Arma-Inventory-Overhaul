#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Antistasi's arsenal (JNA) is about to open: what the soldier carries is kept, and put back once JNA is done. Opening
 * rebuilds all three containers twice - the vanilla arsenal puts each item back with addItemToUniform/Vest/Backpack,
 * JNA's own init with setUnitLoadout - and both stop at the container's maximumLoad, while the grid of this mod does not
 * care about that load: a backpack fuller than the engine allows lost what was over (ItsNotHardItsEZ, Discord
 * 2026-12-11). Magazines came through - JNA adds them back itself with the cargo commands. Once JNA's loading screen is
 * gone, what the engine left out is added again (aio_storage_fnc_topUpLoadout, only the difference); the layout places
 * it as anything, what has no cells moves on like any overflow.
 *
 * A weapon in a container comes back from JNA bare, its attachments loose beside it: it is asked for bare, or it would
 * be added a second time with them.
 *
 * Arguments:
 * 0: The unit the arsenal opens for <OBJECT>
 *
 * Return Value:
 * None
 *
 * Example:
 * [player] call aio_compat_antistasi_arsenal_fnc_keepLoad;
 *
 * Public: No
 */

params [["_center", objNull, [objNull]]];

if (is3DEN || {isNull _center} || {!local _center}) exitWith {};
if ((uiNamespace getVariable ["jn_type", ""]) isNotEqualTo "arsenal" || {uiNamespace getVariable ["isLoadoutArsenal", false]}) exitWith {};

[{
    !("jn_fnc_arsenal" in (missionNamespace getVariable ["BIS_fnc_startLoadingScreen_ids", []]))
}, {
    params ["_center", "_wanted"];

    if (isNull _center || {isNull (uiNamespace getVariable ["RscDisplayArsenal", displayNull])}) exitWith {};

    {
        private _slot = _wanted select _x;

        if (_slot isNotEqualTo []) then {
            _slot set [0, [uniform _center, vest _center, backpack _center] select (_x - 3)];

            {
                if ((_x select 0) isEqualType []) then {
                    private _weapon = _x select 0;

                    _weapon set [0, (_weapon select 0) call BIS_fnc_baseWeapon];
                    {_weapon set [_x, ""]} forEach [1, 2, 3, 6];
                    _weapon set [4, []];
                    _weapon set [5, []];
                };
            } forEach (_slot select 1);
        };
    } forEach [3, 4, 5];

    // Kits of Enhanced First Aid Kits too: the rebuild keeps their instance classes, so the very kit goes back in.
    private _added = [_center, _wanted, false, true] call EFUNC(storage,topUpLoadout);

    if (_added > 0) then {
        INFO_1("Antistasi's arsenal opened: %1 things its rebuild turned down for the load were put back.",_added);

        // A uniform among them comes back empty, as a class: filled from what it held. The panel takes what is there
        // now as what the arsenal showed, so nothing is charged to JNA's stock.
        ["check"] call EFUNC(arsenal,keepNested);
        EGVAR(arsenal,biSeen) = [];

        if (EGVAR(arsenal,attached)) then {
            [] call EFUNC(arsenal,snapshot);
            [] call EFUNC(arsenal,settle);
        };
    };
}, [_center, getUnitLoadout _center], 15] call CBA_fnc_waitUntilAndExecute;
