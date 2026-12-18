#include "..\script_component.hpp"
#include "..\defines.hpp"
/*
 * Author: Miss Heda
 * How many of a stack a container has room for - so a stack that does not go in whole goes in as far as there is
 * room (fnc_applyMove, fnc_quickMove): a tile of ten magazines out of a crate (they share a tile there, the crate
 * stack of single items) needs ten cells in a vest, and with four free four of them go.
 *
 * The room is the one fnc_roomFor tells - the piles of its key that are not full first, then a free spot for every
 * tile that opens -, asked for the whole count first and then by halving, so a stack of fifty costs six questions at
 * most; fnc_roomFor keeps each answer while the container stays as it is, so a held key asks them once. More room
 * never fits less, which is what makes the halving right. The authority decides again when the move arrives.
 *
 * Arguments:
 * 0: The container <OBJECT>
 * 1: The tile (its class, key, rounds and count) <HASHMAP>
 * 2: How many of it are asked for, below 1 for all of it <NUMBER> (default: -1)
 * 3: Count the room of those that fit as given away, as fnc_roomFor does for a move it lets go (its third
 *    argument) - for a caller that sends the move without asking fnc_roomFor again <BOOL> (default: false)
 *
 * Return Value:
 * How many of them fit, 0 to the number asked for <NUMBER>
 *
 * Example:
 * [vestContainer player, _tile] call aio_gui_fnc_fitCount;
 *
 * Public: No
 */

params [["_container", objNull, [objNull]], ["_tile", createHashMap, [createHashMap]], ["_wanted", -1, [0]], ["_reserve", false, [false]]];

if (isNull _container || {count _tile == 0}) exitWith {0};

private _have = floor ((_tile getOrDefault ["count", 1]) max 1);

_wanted = if (_wanted < 1) then {_have} else {(floor _wanted) min _have};

private _key = _tile getOrDefault ["key", ""];

if (_key isEqualTo "") then {
    _key = [_tile] call EFUNC(storage,entryKey);
};

// The tile as it would be with that many: what the room is asked for (fnc_roomFor reads class, key and count; the
// storage reads the rounds and the capacity for its key).
private _fnc_fits = {
    params ["_n", ["_keep", false]];

    [_container, createHashMapFromArray [
        ["class", _tile getOrDefault ["class", ""]],
        ["key", _key],
        ["count", _n],
        ["ammo", _tile getOrDefault ["ammo", 0]],
        ["capacity", _tile getOrDefault ["capacity", 0]],
        ["attachments", []],
        ["container", objNull]
    ], _keep] call FUNC(roomFor)
};

if ([_wanted, _reserve] call _fnc_fits) exitWith {_wanted};
if (_wanted <= 1) exitWith {0};

// The largest number below the one asked for that fits: _low fits (0 always does), _high + 1 does not.
private _low = 0;
private _high = _wanted - 1;

while {_low < _high} do {
    private _mid = ceil ((_low + _high) / 2);

    if ([_mid] call _fnc_fits) then {
        _low = _mid;
    } else {
        _high = _mid - 1;
    };
};

// The room of what fits is given away now: asked once more, which costs nothing (fnc_roomFor kept the answer).
if (_reserve && {_low > 0}) then {
    [_low, true] call _fnc_fits;
};

_low
