#include "..\script_component.hpp"
#include "..\defines.hpp"
/*
 * Author: Miss Heda
 * A mouse button pressed on ACE's list (IDC 15), or on the list of Enhanced First Aid Kits' kits tab that lies
 * over it while that tab is open (fnc_onOpened) - the list's own handler, as the display's may not hear a
 * press on one of ACE's controls. A left press on its rows is noted - where, in which frame, on which
 * row and in which list -, and nothing else: the click and the row it picks are the list's. Should the mouse then move further
 * than LIST_DRAG_PX pixels, in any direction, with the button held, the frame hook makes a drag of that
 * row's item (fnc_onFrame, fnc_listDrag); let go first, the note goes. The list scrolls with the wheel and
 * its scroll bar, never by dragging its rows, so a held button that moves is a drag, up and down too. Not on
 * the scroll bar along its right edge, not on the "-" and "+" over the right end of the row picked (ACE's IDC
 * 101 and 102, the kits tab's own - each list names its pair: the player aimed at those), and only while there is
 * a panel beside it to drag to.
 *
 * The row is worked out here, from where the press is, and not read from the list: this handler runs
 * before the list moves its selection to the row pressed, so lnbCurSelRow still names the row picked
 * before (or none), and in the frames after it the selection may follow the mouse down the list. The
 * rows are all as high as the list's config says, and the list scrolls until its last row is the lowest of
 * the rows that fit whole:
 *     fit      = floor(listH / rowH)               rows that fit whole
 *     offset   = clamp(scroll, 0, 1) * max(0, rows - fit) * rowH
 *                                                  what lies above its top edge (ctrlScrollValues
 *                                                  select 0, a share 0 to 1 - or -1 with no bar)
 *     row      = floor((pressY - listY + offset) / rowH)
 * Measured in the vanilla arsenal's cargo list (57 rows, 23.9 fit): top row 34 at the end, 17 halfway. The
 * rows' height less the list's, as before, came up to a row short far down a long list.
 * By hand, at 1080p (ACE's row 7 of its grid units of 4 px, 28 px): 100 rows in a list 944 px high (33
 * fit), scrolled to the middle (0.5): offset 0.5 * 67 * 28 = 938 px - row 33 (924 to 952) shows its lowest
 * 14 px at the top. A press 100 px under the top: (100 + 938) / 28 = 37.07, row 37. Unscrolled, the same
 * press is row 3.
 * A row past the last - the blank area under a short list - is noted as none (-1): fnc_listDrag then
 * takes the row the list picked since the press, if it picked one.
 *
 * Arguments:
 * 0: ACE's list, or the kits tab's <CONTROL>
 * 1: Button, 0 left, 1 right <NUMBER>
 * 2: Shift - a drag starts with a whole stack <BOOL> (default: false)
 *
 * Return Value:
 * None
 *
 * Example:
 * [_list, 0, false] call aio_arsenal_fnc_onListPress;
 *
 * Public: No
 */

disableSerialization;

params [["_list", controlNull, [controlNull]], ["_button", 0, [0]], ["_shift", false, [false]]];

GVAR(listPress) = [];

if (_button != 0 || {isNull _list} || {!GVAR(attached)} || {GVAR(panelRect) isEqualTo []} || {EGVAR(gui,dragging)}) exitWith {};

private _mouse = getMousePosition;
// ACE's item list is a list box with columns; its left list (IDC 13, weapons, uniforms, vests, ...) and the
// right one for attachments (IDC 14) are plain list boxes.
private _rows = if (ctrlType _list == 102) then {(lnbSize _list) select 0} else {lbSize _list};

(ctrlPosition _list) params ["_listX", "_listY", "_listW", "_listH"];
_mouse params ["_mouseX", "_mouseY"];

if (
    _rows == 0 || {_mouseX < _listX} || {_mouseX >= _listX + _listW * LIST_ROWS_SHARE}
    || {_mouseY < _listY} || {_mouseY >= _listY + _listH}
) exitWith {};

// The list's "-" and "+" lie over the right end of the row picked - shown and not faded out. A press there is
// theirs, even with the "+" disabled for an item the box does not have.
private _display = ctrlParent _list;

private _onArrow = (_list getVariable [QGVAR(arrows), [ARSENAL_IDC_MINUS, ARSENAL_IDC_PLUS]]) findIf {
    private _arrow = _display displayCtrl _x;

    !isNull _arrow && {ctrlShown _arrow} && {ctrlFade _arrow < 1} && {
        (ctrlPosition _arrow) params ["_arrowX", "_arrowY", "_arrowW", "_arrowH"];

        _mouseX >= _arrowX && {_mouseX < _arrowX + _arrowW} && {_mouseY >= _arrowY} && {_mouseY < _arrowY + _arrowH}
    }
} >= 0;

if (_onArrow) exitWith {};

// The height of the list's rows, found once by its IDC in ACE's display config: its rowHeight or - ACE
// leaves it at RscListNBox's 0, rows as high as their text - its sizeEx, 7 of ACE's grid units (the kits tab's
// list is a child of ACE's, the same). Both may be expressions, which getNumber does not work out; failing all,
// ACE's 7 units as ACE_ROW_SIZE has them.
private _rowH = _list getVariable [QGVAR(rowHeight), -1];

if (_rowH <= 0) then {
    private _root = [configFile >> "ace_arsenal_display" >> "controls", configFile >> "RscDisplayArsenal" >> "controls"] select (GVAR(kind) isEqualTo "bi");
    private _config = (format ["getNumber (_x >> 'idc') == %1", ctrlIDC _list] configClasses _root) param [0, configNull];

    private _fnc_read = {
        if (isText _this) exitWith {[call compile getText _this] param [0, 0, [0]]};

        getNumber _this
    };

    _rowH = (_config >> "rowHeight") call _fnc_read;

    if (_rowH <= 0) then {
        _rowH = (_config >> "sizeEx") call _fnc_read;
    };

    if (_rowH <= 0) then {
        _rowH = ACE_ROW_SIZE;
    };

    _list setVariable [QGVAR(rowHeight), _rowH];
};

// How far the list is scrolled. The engine scrolls it until the last row is the lowest of the rows that fit whole: its
// top row then is the number of rows less the whole rows the list's height holds, not the rows' height less the list's
// (measured in the vanilla arsenal's cargo list, 57 rows of which 23.9 fit: top row 34 at the end, 17 halfway). The
// row of a press far down a long list was otherwise found up to a whole row too high (ItsNotHardItsEZ, Discord 2026-12-12).
private _fit = floor ((_listH / _rowH) + 0.001);
private _offset = ((((ctrlScrollValues _list) select 0) max 0) min 1) * ((_rows - _fit) max 0) * _rowH;
private _row = floor ((_mouseY - _listY + _offset) / _rowH);

if (_row >= _rows) then {
    _row = -1;
};

GVAR(listPress) = [_mouse, _shift, diag_frameNo, _row, ctrlIDC _list];
