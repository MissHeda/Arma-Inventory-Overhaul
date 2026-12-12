#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * JNA's jn_fnc_arsenal_loadInventory (Antistasi's arsenal loads a saved loadout: the soldier's gear goes back to the
 * rebels' stock, the loadout's is taken from it and put on). Its three adds into the uniform, vest and backpack are
 * pointed at fnc_addLoaded, so a loadout saved fuller than the engine's load allows arrives whole (config.cpp,
 * aio_compat_antistasi_fnc_patched). JNA's own file otherwise: what the stock does not have is still left out and
 * reported, and only what JNA took from the stock is added.
 *
 * The soldier's three containers are new objects afterwards. The grid panel, when it is open, takes them as a loadout
 * that was set (aio_arsenal_fnc_loadoutReset): the places and contents noted before are dropped - or the next look
 * would put back what the old gear held, which JNA has just returned to the stock -, nothing is moved out for a few
 * frames, and what is there now counts as what the arsenal showed. The same before the load: JNA's file runs
 * scheduled, over several frames, and the panel's look in between saw the containers swapped and put back what it had
 * noted of the old gear - one more of it taken from the stock. Until the load is through (at most LOAD_QUIET_FRAMES
 * frames, should it break off) nothing is noted, put back or moved out.
 *
 * Arguments:
 * As jn_fnc_arsenal_loadInventory: the loadout's name <STRING>
 *
 * Return Value:
 * As jn_fnc_arsenal_loadInventory
 *
 * Public: No
 */

if (hasInterface) then {
    [] call EFUNC(arsenal,loadoutReset);

    if (EGVAR(arsenal,attached)) then {
        EGVAR(arsenal,loadoutFrame) = diag_frameNo + LOAD_QUIET_FRAMES;
    };
};

private _result = _this call (["jnaLoadInventory", JNA_FILE_LOADINVENTORY, [
    ["player addItemToUniform _item", format ["[player, 0, _item] call %1", QFUNC(addLoaded)]],
    ["player addItemToVest _item", format ["[player, 1, _item] call %1", QFUNC(addLoaded)]],
    ["player addItemToBackpack _item", format ["[player, 2, _item] call %1", QFUNC(addLoaded)]]
]] call EFUNC(compat_antistasi,patched));

if (hasInterface) then {
    // The uniforms, vests and backpacks lying in the new containers are the loadout's, not the old gear's.
    if (!isNull player && {player isEqualTo (EGVAR(arsenal,nestedKept) param [0, objNull])}) then {
        ["start", player] call EFUNC(arsenal,keepNested);
    };

    EGVAR(arsenal,biSeen) = [];

    [] call EFUNC(arsenal,loadoutReset);
};

if (!isNil "_result") then {_result}
