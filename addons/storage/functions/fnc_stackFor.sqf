#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * How many of a class share one tile in a holder. This is the one place a stack size is read for a place
 * where tiles lie: a class's stack (aio_items_fnc_getInfo "stack") in a uniform, vest, backpack or kit, and
 * that stack times the server setting "Stack multiplier for crates and vehicles"
 * (aio_storage_stackMultiplier) in a crate, a vehicle or a pile on the ground - the holders nobody wears.
 * A crate full of vials is then a few tiles of twenty-five instead of a mass of tiles of five.
 *
 * Only a class that stacks is multiplied (rounded up, ceil; 1 on the setting switches it off). A class that
 * does not stack by the rules - a stack of 1: magazines, helmets, tools, bulky things - has two settings of its
 * own in those same holders: the switch "Stack single items in crates and vehicles" (aio_storage_crateStackOn)
 * and the size "Single items per tile" (aio_storage_crateStack). On, up to that many share a tile there, and
 * still one a tile in everything that is worn; a size of 0, the default, is no limit - STACK_UNLIMITED, a number
 * like any other stack, so every sum with the answer holds, and whoever shows it to the player asks for it. A
 * size of 1 is one a tile, a size that is no sound number counts as off. Magazines share a tile only with the
 * same rounds (fnc_entryKey, fnc_getContents), so a partly used magazine lies apart from the full ones. The
 * kinds that are always alone on a tile (KINDS_SINGLE: weapons, uniforms, vests, backpacks, kits - each carries
 * or holds things of its own) stay 1 everywhere.
 *
 * Free cells are a crate's only limit (fnc_getMaxLoad: the config's load only sizes the grid), so with no limit
 * on the stack a crate takes any number of such a class - one tile per class, and per rounds for magazines.
 *
 * A uniform, vest or backpack lying in a crate is a worn kind of container as well: what it holds goes by
 * its own stack, so the same pile is the same tiles once it is put on. A kit (a holder that is a key, not an
 * object) and a null holder have the plain stack.
 *
 * Whoever lays tiles out reads the stack through this: fnc_getContents, fnc_hasSpace, fnc_plan, the ops
 * that put and place, the badge on a tile and the merge of a drop. The setting is the same on every machine
 * (a server setting, aio_main_fnc_addSetting), so the machine that owns a holder and the ones that only read
 * it cut the same tiles. A count above this stack - the setting went down, or a pile was moved here from a
 * crate - is not an error: fnc_stackCounts reconciles the places with the cargo, the surplus opens new tiles
 * of full stacks and a remainder.
 *
 * Arguments:
 * 0: Holder - a container, or the key of a holder with no object <OBJECT or STRING>
 * 1: Class <STRING>
 * 2: The class's own stack when the caller has read it already (default: read here) <NUMBER>
 *
 * Return Value:
 * How many may share a tile there, at least 1; STACK_UNLIMITED for no limit <NUMBER>
 *
 * Whether a class stacks at all is therefore a question of the holder: ask this function, not the class's
 * own stack.
 *
 * Example:
 * [_crate, "ACM_Vial_Morphine"] call aio_storage_fnc_stackFor;
 *
 * Public: No
 */

params [["_holder", objNull, [objNull, ""]], ["_class", "", [""]], ["_stack", -1, [0]]];

if (_stack < 1) then {
    _stack = (([_class] call EFUNC(items,getInfo)) getOrDefault ["stack", 1]) max 1;
};

_stack = floor _stack;

// A kit (a holder that is a key) and no holder at all: the plain stack.
if (_holder isEqualType "" || {isNull _holder}) exitWith {_stack};

// The setting that counts for this class: the multiplier for one that stacks, the crate stack for one that does
// not - with its switch, and 0 for no limit.
private _stacks = _stack > 1;
private _setting = if (_stacks) then {
    missionNamespace getVariable [QGVAR(stackMultiplier), 1]
} else {
    [1, missionNamespace getVariable [QGVAR(crateStack), 0]] select ((missionNamespace getVariable [QGVAR(crateStackOn), true]) isEqualTo true)
};

if (!(_setting isEqualType 0) || {!finite _setting}) exitWith {_stack};

if (!_stacks) then {
    _setting = floor _setting;
};

// Off: a multiplier of 1 or less, a crate stack of 1 or below 0.
if ([_setting <= 1, _setting == 1 || {_setting < 0}] select !_stacks) exitWith {_stack};

// Whether a holder of this class is one nobody wears: not a uniform's or vest's container (a Supply class), not
// a backpack and not a unit. Worked out once per class.
private _type = typeOf _holder;
private _roomy = GVAR(stackRoomy) get _type;

if (isNil "_roomy") then {
    _roomy = _type isNotEqualTo ""
        && {!(_holder isKindOf "ContainerSupply")} && {!(_holder isKindOf "Bag_Base")} && {!(_holder isKindOf "CAManBase")};

    GVAR(stackRoomy) set [_type, _roomy];
};

if (!_roomy) exitWith {_stack};

if (_stacks) exitWith {ceil (_stack * _setting)};

// A class that does not stack by the rules: all but the kinds that are always alone on a tile. Worked out once
// per class - the kind is the config's, no rule changes it.
private _lower = toLowerANSI _class;
private _shares = GVAR(stackSingles) get _lower;

if (isNil "_shares") then {
    private _kind = ([_class] call EFUNC(items,getInfo)) getOrDefault ["kind", ""];

    // A class the game does not know, and a crate or vehicle (never an item in a cargo), share nothing either.
    _shares = _lower isNotEqualTo "" && {_kind isEqualType ""} && {!(_kind in (KINDS_SINGLE + ["", "unknown", "crate", "vehicle"]))};

    GVAR(stackSingles) set [_lower, _shares];
};

if (!_shares) exitWith {1};

// 0 is no limit.
[_setting min STACK_UNLIMITED, STACK_UNLIMITED] select (_setting < 1)
