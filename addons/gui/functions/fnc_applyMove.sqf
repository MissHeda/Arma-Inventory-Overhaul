#include "..\script_component.hpp"
#include "..\defines.hpp"
/*
 * Author: Miss Heda
 * Moves an item for the window: checked here first, so the hint says at once what this machine can
 * already tell - a living person's gear the player may not change or is out of reach of
 * (fnc_checkTouch), another living player's kit (aio_compat_efak_fnc_checkTile), a backpack into a
 * backpack (aio_storage_fnc_backpackIntoBackpack), no free spot when nobody said where - then sent as
 * a transaction (fnc_sendMoves). With the option "separate" (and only where the storage keeps separate
 * stacks, aio_storage_stackSplits) what goes to a cell lies there as a stack of its own and does not join
 * a stack of its class elsewhere in the container; part of a stack moved within its container is split off
 * onto the cell (aio_storage_fnc_opSplit). With "mergeInto" - the [col, row, compartment] of a stack of
 * the same class - what goes joins that very stack (aio_storage_fnc_opPut); it needs no free spot, the
 * count being what fits. Every change happens where the holder's root is local, checked there again;
 * places, search knowledge and the window follow the answer (fnc_afterAction).
 *
 * Within one container it is a rearrangement onto the cell; the ground ("ground") is the surface under
 * the feet, or the vehicle's cargo while seated. A ground pile the window does not show, or none at
 * all, stands for the ground as well (aio_storage_fnc_getGroundHolder, as callers used to ask it).
 *
 * Arguments:
 * 0: Holder it lies in - a container, or a key like "kit:..." <OBJECT or STRING>
 * 1: Holder it goes to, or "ground" <OBJECT or STRING>
 * 2: Entry <HASHMAP>
 * 3: How many of a stack, -1 for all of it <NUMBER> (default: -1)
 * 4: Cell [col, row, compartment] - with [.., width, height] when it lies turned there - or [] to let
 *    the layout find one <ARRAY> (default: [])
 * 5: Options (fnc_sendMoves) <HASHMAP> (default: empty); "separate" <BOOL> as above (default: false);
 *    "mergeInto" <ARRAY> as above (default: []); "roomChecked" <BOOL> - the caller asked for room already
 *    (fnc_roomFor), so it is not laid out again here (default: false)
 *
 * Return Value:
 * Asked for <BOOL>
 *
 * Example:
 * [_from, _to, _entry, -1, [0, 0, 0]] call aio_gui_fnc_applyMove;
 *
 * Public: No
 */

params ["_from", "_to", "_entry", ["_count", -1], ["_cell", []], ["_options", createHashMap, [createHashMap]]];

// A move of it is under way already, or it was never searched.
if (_entry getOrDefault ["pending", false] || {_entry getOrDefault ["hidden", false]}) exitWith {false};

if (
    _to isEqualType objNull && {!isNull _to} && {[_to] call EFUNC(storage,isGroundHolder)}
    && {(uiNamespace getVariable [QGVAR(grids), []]) findIf {(_x getOrDefault ["container", objNull]) isEqualTo _to} < 0}
) then {
    _to = "ground";
};

if (_from isEqualType objNull && {isNull _from}) exitWith {false};
if (_to isEqualType objNull && {isNull _to}) exitWith {false};

private _class = _entry getOrDefault ["class", ""];
private _why = "";

// Of how many only a part goes (below), 0 when all of what was asked for does.
private _partOf = 0;

// A living person's gear only as the settings say and while in reach - also rearranged, which everyone
// looking at them sees. Their machine asks again (fnc_personGuard).
if (_from isEqualType objNull) then {
    _why = [_from, "items"] call FUNC(checkTouch);
};

if (_why isEqualTo "" && {_to isEqualType objNull} && {_to isNotEqualTo _from}) then {
    _why = [_to, "items"] call FUNC(checkTouch);
};

if (_why isEqualTo "" && {_from isEqualType objNull} && {_to isNotEqualTo _from} && {!isNil QEFUNC(compat_efak,checkTile)}) then {
    _why = [_class, _from] call EFUNC(compat_efak,checkTile);
};

// A backpack into a backpack only where the server allows it, and with nobody saying where it needs a free spot. The authority
// asks both again against what it holds then.
if (_why isEqualTo "" && {_to isEqualType objNull} && {_to isNotEqualTo _from}) then {
    if ([_to, _entry] call EFUNC(storage,backpackIntoBackpack)) exitWith {
        _why = "NoBackpack";
    };

    // A stack that is cut into several tiles where it goes - more of them than share a tile there: ten magazines out
    // of a crate, where they share one, dropped on a vest, where each needs its own cell (aio_storage_fnc_stackFor) -
    // goes in as far as there is room (fnc_fitCount), also when it was dropped on a cell: the first of them lies
    // there, the others where they fit. The rest stays where it was.
    private _have = _entry getOrDefault ["count", 1];
    private _wanted = [_count, _have] select (_count < 1);
    private _some = -1;

    if (
        _wanted > 1 && {_from isEqualType objNull}
        && {(_options getOrDefault ["mergeInto", []]) isEqualTo []} && {!(_options getOrDefault ["roomChecked", false])}
        && {(_entry getOrDefault ["attachments", []]) isEqualTo []} && {isNull (_entry getOrDefault ["container", objNull])}
        && {_wanted > ([_to, _class] call EFUNC(storage,stackFor))}
    ) then {
        _some = [_to, _entry, _wanted] call FUNC(fitCount);
    };

    if (_some == 0) exitWith {
        _why = "NoRoom";
    };

    if (_some > 0) exitWith {
        if (_some < _wanted) then {
            _count = _some;
            _partOf = _wanted;
        };
    };

    if (
        _cell isEqualTo [] && {(_options getOrDefault ["mergeInto", []]) isEqualTo []} && {!(_options getOrDefault ["roomChecked", false])}
        && {!([_to, _entry] call EFUNC(storage,hasSpace))}
    ) then {
        _why = "NoRoom";
    };
};

if (_why isNotEqualTo "") exitWith {
    [_why] call FUNC(flashHint);

    false
};

private _asked = [[createHashMapFromArray [
    ["kind", "move"], ["from", _from], ["to", _to], ["entry", _entry], ["count", _count], ["cell", _cell],
    ["separate", _options getOrDefault ["separate", false]], ["mergeInto", _options getOrDefault ["mergeInto", []]]
]], _options] call FUNC(sendMoves);

if (_partOf > 0 && {_asked isEqualTo true}) then {
    ["MovedSome", [_count, _partOf]] call FUNC(flashHint);
};

_asked
