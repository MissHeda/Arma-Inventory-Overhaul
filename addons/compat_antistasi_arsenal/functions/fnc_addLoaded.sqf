#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * One thing of a saved loadout that Antistasi's arsenal (JNA) puts into the soldier's uniform, vest or backpack, in
 * place of JNA's own addItemToUniform / Vest / Backpack (fnc_loadInventory). Those stop at the container's maximumLoad,
 * while the grid of this mod does not care about that load - and JNA has taken the thing out of the rebels' stock by
 * then, so a loadout saved fuller than the engine allows came back short and the stock paid for what never arrived
 * (ItsNotHardItsEZ, Discord 2026-12-12).
 *
 * The engine's command first, as JNA does it, and once more when nothing arrived: the server may have lifted the
 * load of the new container in between (aio_storage_fnc_liftLoad), as JNA loads scheduled, over several frames. Turned
 * down twice, it is added with the cargo commands, which ignore the load - whatever the engine's reason: JNA has taken
 * it from the stock already, and a saved loadout only holds what lay in that container. The layout places it as
 * anything; what has no cells moves on like any overflow.
 *
 * Arguments:
 * 0: The soldier <OBJECT>
 * 1: 0 uniform, 1 vest, 2 backpack <NUMBER>
 * 2: The class <STRING>
 *
 * Return Value:
 * Added with the cargo commands <BOOL>
 *
 * Example:
 * [player, 2, "ACE_fieldDressing"] call aio_compat_antistasi_arsenal_fnc_addLoaded;
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]], ["_slot", 0, [0]], ["_class", "", [""]]];

if (isNull _unit || {_class isEqualTo ""}) exitWith {false};

private _fnc_count = {
    count ([uniformItems _unit, vestItems _unit, backpackItems _unit] select (_slot min 2))
};

private _fnc_engine = {
    private _before = call _fnc_count;

    switch (_slot) do {
        case 0: {_unit addItemToUniform _class};
        case 1: {_unit addItemToVest _class};
        default {_unit addItemToBackpack _class};
    };

    (call _fnc_count) > _before
};

if (call _fnc_engine) exitWith {false};

private _container = [uniformContainer _unit, vestContainer _unit, backpackContainer _unit] select (_slot min 2);

if (isNull _container || {call _fnc_engine}) exitWith {false};

private _added = true;

switch (true) do {
    case (isClass (configFile >> "CfgMagazines" >> _class)): {
        _container addMagazineAmmoCargo [_class, 1, getNumber (configFile >> "CfgMagazines" >> _class >> "count")];
    };
    case (isClass (configFile >> "CfgVehicles" >> _class) && {_class isKindOf ["Bag_Base", configFile >> "CfgVehicles"]}): {
        _container addBackpackCargoGlobal [_class, 1];
    };
    case (isClass (configFile >> "CfgWeapons" >> _class) && {getNumber (configFile >> "CfgWeapons" >> _class >> "type") in [1, 2, 4]}): {
        _container addWeaponCargoGlobal [_class, 1];
    };
    case (isClass (configFile >> "CfgWeapons" >> _class) || {isClass (configFile >> "CfgGlasses" >> _class)}): {
        _container addItemCargoGlobal [_class, 1];
    };
    default {
        _added = false;
    };
};

_added
