#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Whether an entry is a backpack and the container is a backpack too, while the server setting "Backpacks in
 * backpacks" (aio_storage_backpackInBackpack) is off. That is the one kind rule left on what a container takes
 * besides its free cells: the engine's own inventory refuses a backpack in a backpack as well, and the cargo
 * commands add it all the same (and its contents with it, fnc_addPayload). The ground and every other container
 * take a backpack. With the setting on any backpack goes in, a full one too: it takes its own cells, what it holds
 * takes none of the outer one's. A backpack into itself or into one lying in it stays refused (fnc_liesIn).
 *
 * Arguments:
 * 0: Container <OBJECT>
 * 1: Entry <HASHMAP>
 *
 * Return Value:
 * It would be a backpack in a backpack <BOOL>
 *
 * Example:
 * [backpackContainer player, _entry] call aio_storage_fnc_backpackIntoBackpack;
 *
 * Public: No
 */

params [["_container", objNull, [objNull]], ["_entry", createHashMap, [createHashMap]]];

if (isNull _container) exitWith {false};

if (missionNamespace getVariable [QGVAR(backpackInBackpack), false]) exitWith {false};

(([_entry getOrDefault ["class", ""]] call EFUNC(items,getInfo)) get "kind") isEqualTo "backpack"
&& {getNumber (configOf _container >> "isBackpack") == 1}
