#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * A double click on one of several selected tiles, or Delete with a selection: the
 * whole selection moves at once.
 *
 *   Move over - from the unit's own storage to the containers of the loot column in the order it shows
 *               them (not a pile on the ground - dropping is the drop key's; with nothing else looted shown, the
 *               unit's other containers as fnc_quickMove takes them - seated, the vehicle), from the loot into
 *               the unit's uniform, vest
 *               and backpack. Worked out together (aio_storage_fnc_plan): the largest first, each into
 *               the first container with room, and what finds none stays ("Moved 4 of 6"); a stack that
 *               goes into none of them whole goes in as far as the first with room has it ("1 only in part").
 *   Drop      - every selected tile not on the ground yet onto the ground: the surface under the feet,
 *               or the vehicle's cargo while seated.
 *
 * Kits are no targets of a group (a kit decides tile by tile, aio_compat_efak). A tile not searched yet,
 * one a move is under way for and one on a body's doll stay; a living person's gear only as the settings
 * say (fnc_checkTouch).
 *
 * Arguments:
 * 0: Tiles, [[grid index, tile index], ...] - fnc_selectionTiles <ARRAY>
 * 1: Drop them onto the ground instead of moving them over <BOOL> (default: false)
 *
 * Return Value:
 * Something was sent <BOOL>
 *
 * Example:
 * [call aio_gui_fnc_selectionTiles] call aio_gui_fnc_quickMoveGroup;
 *
 * Public: No
 */

disableSerialization;

params [["_tiles", [], [[]]], ["_toGround", false, [false]]];

if (_tiles isEqualTo [] || {!(call FUNC(isInventoryMode))}) exitWith {false};

private _grids = uiNamespace getVariable [QGVAR(grids), []];
private _items = [];
private _sources = [];
private _side = "";
private _refused = "";

{
    _x params ["_gridIndex", "_tileIndex"];

    private _grid = _grids param [_gridIndex, createHashMap];
    private _tile = (_grid getOrDefault ["tiles", []]) param [_tileIndex, createHashMap];
    private _from = _grid getOrDefault ["holder", objNull];

    if (
        count _tile == 0 || {_grid getOrDefault ["virtual", true]} || {_tile getOrDefault ["hidden", false]}
        || {_tile getOrDefault ["pending", false]} || {isNull (_grid getOrDefault ["container", objNull])}
        || {_toGround && {[_grid get "container"] call EFUNC(storage,isGroundHolder)}}
    ) then {continue};

    private _why = [_grid get "container", "items"] call FUNC(checkTouch);

    // Another living player's kit stays where it is, as for a single tile (aio_compat_efak).
    if (_why isEqualTo "" && {!isNil QEFUNC(compat_efak,checkTile)}) then {
        _why = [_tile getOrDefault ["class", ""], _grid get "container"] call EFUNC(compat_efak,checkTile);
    };

    if (_why isNotEqualTo "") then {
        if (_refused isEqualTo "") then {
            _refused = _why;
        };

        continue;
    };

    _tile set ["holder", _from];
    _tile set ["root", _grid getOrDefault ["root", objNull]];

    if (_side isEqualTo "") then {
        _side = _grid getOrDefault ["side", ""];
    };

    _items pushBack _tile;
    _sources pushBackUnique (_grid get "container");
} forEach _tiles;

if (_items isEqualTo []) exitWith {
    if (_refused isNotEqualTo "") then {
        [_refused] call FUNC(flashHint);
    };

    false
};

// ----- Onto the ground -----
if (_toGround) exitWith {
    [_items apply {[_x, "ground", objNull, []]}, count _items] call FUNC(sendPlan)
};

// ----- To the other side -----
private _unit = GVAR(unit);
private _targets = [];

if (_side isEqualTo "own") then {
    // Out of the player's own gear with no container picked: onto the ground (fnc_quickMove), seated the vehicle (fnc_sendMoves).
    _targets = [["ground", objNull]];
} else {
    _targets = [uniformContainer _unit, vestContainer _unit, backpackContainer _unit] select {!isNull _x} apply {[_x, _unit]};
};

// The container the player picked (fnc_quickTarget) takes them instead, from whichever side; what it has no room for stays.
private _picked = [_sources] call FUNC(quickTarget);

if (_picked isNotEqualTo []) then {
    _targets = [_picked];
};

// Onto the ground at once, as a single quick move drops (fnc_quickMove): not into the hands' queue.
if (_targets isEqualTo [["ground", objNull]]) then {
    GVAR(instantFrame) = diag_frameNo;
};

// A stack no target takes whole goes in as far as the first one with room has it, as a single tile's does
// (fnc_quickMove, fnc_fitCount): a tile of a crate may hold more magazines than anyone carries.
([_items, _targets, createHashMapFromArray [["partial", true]]] call EFUNC(storage,plan)) params ["_assigned"];

[_assigned, count _items] call FUNC(sendPlan)
