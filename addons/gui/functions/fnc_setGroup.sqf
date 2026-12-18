#include "..\script_component.hpp"
#include "..\defines.hpp"
/*
 * Author: Miss Heda
 * A click on an icon of the strip at the side of a loot box (fnc_drawGroupStrip), run a frame later: the box shows only
 * that category - the tiles of other categories are hidden (fnc_applyFilter; Mia, 0.5.7, they used to fade), the pages of a paged box
 * are those with a match (fnc_pageStep, fnc_drawPageBar) and it turns to its first page with a match. A click on the category that
 * is chosen, or on "All", shows everything again (and gives back the pages the choice moved). Only that box's tiles are touched; the
 * search field works with it - what the category leaves is dimmed by the field.
 *
 * Choosing a category also sorts the box with that category's tiles first, in the order the Sort button shows, and the rest
 * after them (fnc_sortHolder with the category; Suße Phoenix, Discord: a category's items lay scattered over the pages of a big
 * crate) - so what the category shows lies together at the top of the first page. A sort like the button's: by the box's
 * authority, for everyone who looks into it, and only where the section has a Sort button that is not held back (a box the
 * player may change, no move out of it under way). Each player's own choice (aio_gui_groupSort); taking the category off
 * again sorts nothing.
 *
 * Arguments:
 * 0: The box's container <OBJECT>
 * 1: "weapon", "ammo", "gear", "medical", "food", "tool" or "misc"; "all" for everything <STRING>
 *
 * Return Value:
 * None
 *
 * Example:
 * [_crate, "medical"] call aio_gui_fnc_setGroup;
 *
 * Public: No
 */

disableSerialization;

params [["_holder", objNull, [objNull, ""]], ["_group", "all", [""]]];

if (_holder isEqualTo objNull || {_holder isEqualTo ""}) exitWith {};

private _old = [_holder] call FUNC(boxGroup);
// The category chosen again, or "All", is no category.
private _new = ["", _group] select (_group isNotEqualTo "all" && {_group isNotEqualTo _old});

GVAR(groupFilters) = GVAR(groupFilters) select {(_x select 0) isNotEqualTo _holder};

if (_new isNotEqualTo "") then {
    GVAR(groupFilters) pushBack [_holder, _new];
};

// The strip says which is chosen.
[_holder] call FUNC(paintGroupStrip);

// The tiles follow once per rest for a run of clicks (fnc_filterSoon).
[false] call FUNC(filterSoon);

// The category's tiles to the top - where the box's own Sort button would sort it now (fnc_drawSection).
if (
    _new isNotEqualTo "" && {_holder isEqualType objNull} && {missionNamespace getVariable [QGVAR(groupSort), true]}
) then {
    private _infos = uiNamespace getVariable [QGVAR(sectionInfo), []];
    private _at = _infos findIf {(_x getOrDefault ["holder", objNull]) isEqualTo _holder};

    if (_at < 0 || {!((_infos select _at) getOrDefault ["sortable", false])}) exitWith {};

    // A move that takes from this box is under way (as the Sort button is held back): sorted when the category is
    // chosen again, not now.
    private _busy = false;

    {
        if (((_y param [0, []]) findIf {(_x param [0, objNull]) isEqualTo _holder}) >= 0) exitWith {
            _busy = true;
        };
    } forEach GVAR(inFlight);

    if (_busy) exitWith {};

    [_holder, objNull, false, _new] call FUNC(sortHolder);
};
