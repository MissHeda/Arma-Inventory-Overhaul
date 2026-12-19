#include "..\script_component.hpp"
#include "..\defines.hpp"
/*
 * Author: Miss Heda
 * Draws the inspect card (GVAR(inspect), fnc_inspect): a glass window with the item's picture - what is
 * on a weapon drawn onto it, or for an item with a model of its own the item in 3D (fnc_inspect3D), as the
 * 2D/3D switch in the picture's corner says -, its name in its category's colour, its description and its figures:
 * weight, size, count, rounds, a magazine's ballistics (fnc_ammoRows), whether it stacks, its category, the mod it
 * comes from and its class name. A kit of Enhanced First Aid Kits also how full it is and what is in it
 * (aio_compat_efak), a radio its channel, frequency and state (aio_compat_tfar, aio_compat_acre -
 * whichever mod is loaded). A window that attached (fnc_attach) adds rows of its own before the mod's name (the
 * "inspectRows" hook) - a text, or a text beside a small bar. Everything lies in one controls group, so the card moves as one: by its title
 * (fnc_onFrame follows the mouse while it is held), and it closes with the cross in its corner.
 *
 * Made again after every build of the window and whenever a kit window opens, closes or comes to the
 * top, where it was last put (GVAR(inspectPos)) - after the kit windows, so it lies over them
 * (fnc_drawTopLayer). Clicks on it reach neither the inventory nor a kit window under it: fnc_topAt
 * finds the card first by QGVAR(inspectRect) (fnc_onMouseButton, fnc_updateHover, fnc_updateDrag).
 *
 * Attachments (fnc_contextMenu) shows one of the player's own weapons as it is on the player now - or a weapon lying in a
 * container as its tile is now -, with its parts to change (#56, fnc_drawHotspots): boxes round the 3D picture, a row of the
 * parts under it. The card is as large as Inspect's, in 3D whatever the switch says (where Picture-in-Picture is on), with
 * the picture, the parts and how to use them only - no switch, no figures. Inspect only looks.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call aio_gui_fnc_drawInspect;
 *
 * Public: No
 */

disableSerialization;

private _display = uiNamespace getVariable [QGVAR(display), displayNull];

ctrlDelete (uiNamespace getVariable [QGVAR(inspectGroup), controlNull]);
uiNamespace setVariable [QGVAR(inspectGroup), controlNull];
uiNamespace setVariable [QGVAR(inspectRect), []];
uiNamespace setVariable [QGVAR(hotspots), []];

if (isNull _display || {GVAR(inspect) isEqualTo []}) exitWith {
    ["stop"] call FUNC(inspect3D);
};

GVAR(inspect) params ["_class", "_count", "_ammo", "_attachments", ["_holder", objNull, [objNull]], ["_modify", "", ["", createHashMap]], ["_large", false, [false]]];

// One of the player's weapons to modify: as it is on the player now - its parts change while the card is open. Gone from the
// slot, or another one there, it is the weapon it was, to look at only. A weapon lying in a container ("container", "cell") as
// its tile is now (fnc_weaponTile) - its boxes then name their parts "tile_..." (fnc_drawHotspots, fnc_partChoices).
private _base = "";

if (_modify isEqualType createHashMap) then {
    private _tile = [_modify] call FUNC(weaponTile);

    if ((_tile getOrDefault ["class", ""]) isNotEqualTo _class) exitWith {
        _modify = "";
    };

    _base = "tile";
    _attachments = +(_tile getOrDefault ["attachments", []]);
    GVAR(inspect) set [3, +_attachments];
} else {
    if (_modify isEqualTo "") exitWith {};

    private _weapon = ([GVAR(unit)] call EFUNC(storage,getEquipment)) getOrDefault [_modify, []];

    if !(_weapon isEqualType [] && {(_weapon param [0, ""]) isEqualTo _class}) exitWith {
        _modify = "";
    };

    _base = _modify;
    _attachments = +_weapon;
    GVAR(inspect) set [3, +_weapon];
};

if (_base isEqualTo "") then {
    _modify = "";
};

_large = _large && {_modify isNotEqualTo ""};

private _info = [_class] call EFUNC(items,getInfo);
private _theme = GVAR(theme);
private _font = _theme getOrDefault ["font", "PuristaMedium"];
private _fontBold = _theme getOrDefault ["fontBold", "PuristaSemibold"];
private _colorText = _theme getOrDefault ["text", [1, 1, 1, 1]];
private _colorText2 = _theme getOrDefault ["text2", [0.78, 0.78, 0.78, 1]];
private _muted = _theme getOrDefault ["muted", [0.56, 0.56, 0.56, 1]];

private _fnc_hex = {
    params ["_color"];

    "#" + (((_color select [0, 3]) apply {
        private _value = round ((_x max 0 min 1) * 255);
        ("0123456789ABCDEF" select [floor (_value / 16), 1]) + ("0123456789ABCDEF" select [_value mod 16, 1])
    }) joinString "")
};

private _fnc_kg = {
    params ["_mass"];

    private _kg = _mass * MASS_TO_KG;

    format ["%1 kg", _kg toFixed ([1, 2] select (_kg < 1))]
};

// ----- The figures -----

private _rows = [];

// A kit of Enhanced First Aid Kits weighs what it holds as well (aio_compat_efak, when loaded).
private _kitMass = if (isNil QEFUNC(compat_efak,getMass)) then {-1} else {[_class] call EFUNC(compat_efak,getMass)};
private _mass = if (_kitMass >= 0) then {
    _kitMass * _count
} else {
    [[createHashMapFromArray [["class", _class], ["count", _count], ["attachments", _attachments]]]] call EFUNC(storage,getMass)
};

_rows pushBack [LLSTRING(Inspect_Weight), [_mass] call _fnc_kg];

if (_count > 1) then {
    _rows pushBack [LLSTRING(Inspect_WeightEach), [_info getOrDefault ["mass", 0]] call _fnc_kg];
};

(_info getOrDefault ["size", [1, 1]]) params ["_w", "_h"];
_rows pushBack [LLSTRING(Inspect_Size), format ["%1×%2", _w, _h]];

if (_count > 1) then {
    _rows pushBack [LLSTRING(Inspect_Count), format ["×%1", _count]];
};

private _stack = [_holder, _class, _info getOrDefault ["stack", 1]] call EFUNC(storage,stackFor);

// A stack with no limit (STACK_UNLIMITED) is said in words, never as the number that stands for it.
private _stackable = [format [LLSTRING(Inspect_YesUpTo), _stack toFixed 0], LLSTRING(Inspect_YesUnlimited)] select (_stack >= STACK_UNLIMITED);

_rows pushBack [LLSTRING(Inspect_Stackable), [LLSTRING(Inspect_No), _stackable] select (_stack > 1)];

private _capacity = _info getOrDefault ["capacity", 0];

if (_capacity > 0) then {
    _rows pushBack [LLSTRING(Inspect_Rounds), format ["%1 / %2", [_ammo, _capacity] select (_ammo < 0), _capacity]];
};

// A magazine's round: velocity, damage, penetration and, with ACE, bullet weight, ballistic coefficient and calibre (fnc_ammoRows).
_rows append ([_class] call FUNC(ammoRows));

_rows pushBack [LLSTRING(Inspect_Category), [
    LLSTRING(Category_Misc), LLSTRING(Category_Gear), LLSTRING(Category_Weapon), LLSTRING(Category_Ammo), LLSTRING(Category_Medical)
] param [_info getOrDefault ["category", 0], LLSTRING(Category_Misc)]];

// What is on a weapon, one line each - labelled on the first line there is, whichever part that is.
private _attachedLabel = LLSTRING(Inspect_Attached);

{
    private _part = if (_x isEqualType []) then {_x param [0, ""]} else {_x};

    if (_part isEqualType "" && {_part isNotEqualTo ""}) then {
        _rows pushBack [_attachedLabel, ([_part] call EFUNC(items,getInfo)) getOrDefault ["name", _part]];
        _attachedLabel = "";
    };
} forEach (_attachments select [1]);

// A kit: how full it is and what it holds (aio_compat_efak, when loaded).
if (!isNil QEFUNC(compat_efak,inspectRows)) then {
    _rows append ([_class] call EFUNC(compat_efak,inspectRows));
};

// A radio: channel, frequency and state, from whichever of TFAR and ACRE2 is loaded. A long-range radio
// is told from its backpack object, which the card does not know - it says what it can.
_rows append ([[QEFUNC(compat_tfar,inspectRows), QEFUNC(compat_acre,inspectRows)], [_class, objNull]] call FUNC(compatCollect));

// What the window that attached has to add about the item (the "inspectRows" hook): [label, text] rows, or
// [label, how full 0 to 1, text] rows, which are drawn with a small bar.
private _more = ["inspectRows", [_class, _count, _ammo, _attachments], []] call FUNC(hook);

if (_more isEqualType []) then {
    _rows append (_more select {_x isEqualType [] && {count _x >= 2}});
};

// Where it comes from: the mod's name - Arma itself when no mod brings it - and the class.
private _config = configNull;

{
    if (isClass (configFile >> _x >> _class)) exitWith {_config = configFile >> _x >> _class};
} forEach ["CfgWeapons", "CfgMagazines", "CfgVehicles", "CfgGlasses"];

private _mod = if (isNull _config) then {""} else {configSourceMod _config};
private _modName = if (_mod isEqualTo "") then {"Arma 3"} else {(modParams [_mod, ["name"]]) param [0, _mod]};

if (_modName isEqualTo "") then {_modName = _mod};

_rows pushBack [LLSTRING(Inspect_Mod), _modName];
_rows pushBack [LLSTRING(Inspect_Class), _info getOrDefault ["class", _class]];

// Modify shows the weapon and its parts alone.
if (_large) then {
    _rows = [];
};

// ----- Measures -----

// The card and its words grow with the tiles (TEXT_UNIT, fnc_textScale).
private _textUnit = TEXT_UNIT;
// Attachments is as large as Inspect: larger, the texture's coarseness only shows the more (Mia, #56).
private _width = SQUARE(_textUnit * 17);
private _padY = _textUnit * 0.7;
private _padX = SQUARE(_padY);
private _innerW = _width - _padX * 2;
private _titleH = _textUnit * 1.1;
private _pictureH = _textUnit * 6.5;
private _rowH = _textUnit * 0.8;
private _gap = _textUnit * 0.45;
private _closeH = _titleH;
private _closeW = SQUARE(_closeH);

// The item in 3D instead of its picture, for one with a model of its own (fnc_hasModel) and with 3D picked in the box's corner:
// its scene's camera films into a texture shown in the box (fnc_inspect3D). Picture-in-Picture renders it - off in the video
// options, there is no 3D. The box is then exactly twice as wide as high in pixels; the picture has the screen's shape on a
// texture of power-of-two sides, and the box shows its middle (see INSPECT_3D_ASPECT) - the item is never
// squeezed nor stretched. Under it how to move it, or that the video options' Picture-in-Picture quality holds it back.
private _can3D = [_class] call FUNC(hasModel);
private _show3D = _can3D && {isPiPEnabled} && {GVAR(inspectView) isEqualTo "3d" || _large};
private _viewPixelsW = floor ((_innerW - pixelW * 2) / pixelW);
private _viewPixelsH = floor (_viewPixelsW / 2);
private _hint3DH = 0;
private _hint3D = LLSTRING(Inspect_3DTip);

if (_show3D) then {
    _pictureH = (_viewPixelsH + 2) * pixelH;
    // In whole pixels: the picture goes on under the view by exactly this much.
    _hint3DH = (round (_textUnit * 1.05 / pixelH)) * pixelH;
};

// A weapon looked at plainly in 3D: buttons on the picture's foot for its view - from the left, from the right, reset - and a
// checkbox for whether its slot shows the view (fnc_weaponView; Mia, 0.7.13 - on the picture, without the zoom buttons and with a
// checkbox since 0.7.15: the wheel zooms).
private _viewRow = _show3D && {!_large} && {(getNumber (configFile >> "CfgWeapons" >> _class >> "type")) in [1, 2, 4]};
private _viewRowH = [0, _textUnit * 0.85] select _viewRow;

// The weapon's parts in a row under the picture, and how to change them under that (fnc_drawHotspots).
private _partsH = [0, _textUnit * ([1.15, 1.35] select _large)] select (_modify isNotEqualTo "");
private _hintModifyH = [0, _textUnit * 0.75] select (_modify isNotEqualTo "");

// The description, measured in a box of the card's width before anything is placed.
private _description = _info getOrDefault ["description", ""];
private _descText = parseText format [
    "<t font='%1' color='%2' size='%4'>%3</t>", _font, [_colorText2] call _fnc_hex, _description, (0.95 * TEXT_SCALE) toFixed 3
];
private _descH = 0;

if (_description isNotEqualTo "" && {!_large}) then {
    private _probe = [_display, "AIO_StructuredText", controlNull, [0, 0, _innerW, UNIT]] call FUNC(uiCreate);
    _probe ctrlSetStructuredText _descText;
    _descH = (ctrlTextHeight _probe) min (_textUnit * 6);
    ctrlDelete _probe;
};

private _height = _padY * 2 + _titleH + _gap + _pictureH + _gap + _hint3DH
    + ([0, _partsH + _gap + _hintModifyH] select (_partsH > 0))
    + ([0, _descH + _gap] select (_descH > 0))
    + count _rows * _rowH;

// Where it was put, or the middle of the screen - always whole on it.
GVAR(inspectPos) params [["_left", safezoneX + (safezoneW - _width) / 2], ["_top", safezoneY + (((safezoneH - _height) / 2) max (_textUnit * 2))]];

_left = (_left max safezoneX) min (safezoneX + safezoneW - _width);
_top = (_top max safezoneY) min ((safezoneY + safezoneH - _height) max safezoneY);

private _group = [_display, "AIO_Group", controlNull, [_left, _top, _width, _height]] call FUNC(uiCreate);

uiNamespace setVariable [QGVAR(inspectGroup), _group];
uiNamespace setVariable [QGVAR(inspectRect), [_left, _top, _width, _height]];

// Like the columns (fnc_build), the card reports the mouse buttons as the display does: it takes the
// clicks over it, and a drag let go over it has to end all the same (fnc_onMouseButton).
_group ctrlAddEventHandler ["MouseButtonDown", {[true, _this] call FUNC(onMouseButton)}];
_group ctrlAddEventHandler ["MouseButtonUp", {[false, _this] call FUNC(onMouseButton)}];

[
    _display, _group, [0, 0, _width, _height],
    _theme getOrDefault ["inspectBg", [0.06, 0.06, 0.06, 0.98]], _theme getOrDefault ["radius", 0]
] call FUNC(uiPanel);

// A faint line in the accent colour round it: it stands out a little from the window and the world behind.
private _cardRadius = round ((_theme getOrDefault ["radius", 0]) / pixelH);

[
    _display, _group, [0, 0, _width, _height], ((_theme getOrDefault ["accent", [0.84, 0.54, 0.1, 1]]) select [0, 3]) + [0.3],
    [[], [_cardRadius, [true, true, true, true]]] select (_cardRadius > 0), 1
] call FUNC(uiOutline);

private _cursor = _padY;

// The title, in its category's colour as a little bar beside it. Held, it moves the card.
private _categoryColor = [_theme, _info, [1, 1, 1, 0.1]] call FUNC(tileColour);
_categoryColor set [3, 1];

[_display, _group, [_padX, _cursor + _titleH * 0.15, pixelW * 3, _titleH * 0.7], _categoryColor] call FUNC(uiPanel);

private _titleW = _innerW - SQUARE(_textUnit * 0.35) - _closeW;

[
    _display, _group, [_padX + SQUARE(_textUnit * 0.35), _cursor, _titleW, _titleH],
    [[_class] call FUNC(itemName), _titleW, _fontBold, _textUnit * 0.8] call FUNC(fitText),
    _textUnit * 0.8, _colorText, _fontBold, 0, "name"
] call FUNC(uiLabel);

private _grip = [_display, "AIO_Hitbox", _group, [0, 0, _width - _padX - _closeW, _cursor + _titleH]] call FUNC(uiCreate);
[_grip, LLSTRING(Inspect_Move)] call FUNC(setTooltip);
_grip ctrlAddEventHandler ["MouseButtonDown", {
    params ["_ctrl", "_button"];

    if (_button != 0) exitWith {};

    getMousePosition params ["_mouseX", "_mouseY"];
    (ctrlPosition (ctrlParentControlsGroup _ctrl)) params ["_groupX", "_groupY"];

    GVAR(inspectMove) = [_mouseX - _groupX, _mouseY - _groupY];
}];

// The cross on a square with rounded corners, as the boxes on the parts below (Mia) - not a circle.
private _closeTheme = +_theme;

_closeTheme set ["radius", [0, _closeH * 0.25] select ((_theme getOrDefault ["radius", 0]) > 0)];

[_display, _group, [_width - _padX - _closeW, _cursor, _closeW, _closeH], "inspectClose", "", UI_TEX(icon_close_ca), _closeTheme, {
    call FUNC(closeInspect);
}] call FUNC(uiButton);

_cursor = _cursor + _titleH + _gap;

// The picture on a lighter box, with what is on a weapon drawn onto it. In 3D the box goes on under the view by a strip that says
// how to move it - the view's own foot, not a line standing loose under the box (Mia, 0.7.24).
[_display, _group, [_padX, _cursor, _innerW, _pictureH + _hint3DH], _theme getOrDefault ["slot", [1, 1, 1, 0.05]], (_theme getOrDefault ["radius", 0]) min (_pictureH / 4)] call FUNC(uiPanel);

private _pictureInner = [_padX * 2, _cursor + _padY * 0.5, _innerW - _padX * 2, _pictureH - _padY];

// Where the 2D/3D switch lies in the box's top right corner (drawn below, after the picture).
private _toggleH = _textUnit * 0.85;
private _inset = 2 * pixelH;
private _segmentH = _toggleH - _inset * 2;
private _segmentW = SQUARE(_segmentH * 1.5);
private _trackW = _segmentW * 2 + SQUARE(_inset) * 2;
private _trackX = _padX + _innerW - SQUARE(_textUnit * 0.3) - _trackW;
private _toggleY = _cursor + _textUnit * 0.3;

// In 3D (see the measures): held and dragged the item turns (fnc_onFrame), the wheel zooms, a double click puts it back.
private _viewRect = [];
private _showToggle = _can3D && {!_large};

if (_show3D) then {
    // The whole picture has the screen's shape and covers the box, in whole pixels: as wide as the box and taller on a screen up
    // to 2:1, as high and wider on a wider one (21:9, three screens) - the box shows its middle (see INSPECT_3D_ASPECT). The
    // texture's sides are powers of two, or the engine does not load it; a target of its own name for its size.
    private _aspect = INSPECT_3D_ASPECT;
    //
    // Under the 2:1 view the box shows as many more rows of the same picture as the line that says how to move it is high: the
    // line stands on the picture's own background, whatever the light makes of it - a strip painted in a colour of its own
    // was right by day and wrong at night (0.7.25). So the picture is at least that much higher than the view, above and below.
    private _stripPixels = round (_hint3DH / pixelH);
    private _imagePixelsH = (_viewPixelsH + _stripPixels * 2) max (round (_viewPixelsW / _aspect));
    private _imagePixelsW = _viewPixelsW max (round (_imagePixelsH * _aspect));
    private _textureW = (round (2 ^ ceil ((ln ((_imagePixelsW * INSPECT_3D_SUPER) max 64)) / (ln 2)))) min INSPECT_3D_MAX_RES;
    private _textureH = round (2 ^ round ((ln (_textureW / _aspect)) / (ln 2)));
    private _target = format ["%1_%2x%3", INSPECT_3D_TARGET, _textureW, _textureH];

    // The Attachments view starts side on (INSPECT_3D_SIDE_PITCH).
    ["start", [_class, _attachments, _target, _modify isNotEqualTo ""]] call FUNC(inspect3D);

    _viewRect = [_padX + (_innerW - _viewPixelsW * pixelW) / 2, _cursor + pixelH, _viewPixelsW * pixelW, _viewPixelsH * pixelH];
    _viewRect params ["_viewX", "_viewY", "_viewW", "_viewH"];

    // Its middle in the box's, on whole pixels: the group cuts off what lies outside. The aspect goes into the texture too - the
    // engine is said to ignore it; should it not, it is the right one.
    private _offsetX = floor ((_viewPixelsW - _imagePixelsW) / 2);
    private _offsetY = floor ((_viewPixelsH - _imagePixelsH) / 2);

    private _clip = [_display, "AIO_Group", _group, [_viewX, _viewY, _viewW, _viewH + _stripPixels * pixelH]] call FUNC(uiCreate);
    private _view = [
        _display, "AIO_PictureTurned", _clip, [_offsetX * pixelW, _offsetY * pixelH, _imagePixelsW * pixelW, _imagePixelsH * pixelH]
    ] call FUNC(uiCreate);
    _view ctrlSetText format ["#(argb,%1,%2,1)r2t(%3,%4)", _textureW, _textureH, _target, _aspect toFixed 4];

    // How much of the picture's width and height the box shows, for the parts' places on it (fnc_placeHotspots).
    uiNamespace setVariable [QGVAR(inspect3DShown), [_viewPixelsW / _imagePixelsW, _viewPixelsH / _imagePixelsH]];

    // The video options' Picture-in-Picture quality caps what the engine draws into the texture: lower than the texture is
    // wide, the picture is soft whatever it is given - the line under the view says so instead of how to turn it.
    private _pipQuality = getVideoOptions getOrDefault ["pipQuality", 1e6];

    if (_pipQuality isEqualType 0 && {_pipQuality < (_textureW min 2048)}) then {
        _hint3D = format [LLSTRING(Inspect_3DLowPiP), getVideoOptions getOrDefault ["pipQualityName", _pipQuality]];
    };

    // The areas that turn it: the view but the switch. A held control is drawn over every other (the engine draws the focused
    // one last) - one lying under the switch as well hid it after the first turn, and took its clicks.
    private _belowY = _toggleY + _toggleH + _inset;
    private _hitRects = if (_showToggle) then {
        [
            [_viewX, _viewY, (_trackX - _inset - _viewX) max 0, _belowY - _viewY],
            // Not the foot of the picture where the view's buttons lie (below): held, an area would be drawn over them.
            [_viewX, _belowY, _viewW, (_viewY + _viewH - _belowY - ([0, _viewRowH + _textUnit * 0.35] select _viewRow)) max pixelH]
        ]
    } else {
        [+_viewRect]
    };

    {
        private _hit = [_display, "AIO_Hitbox", _group, _x] call FUNC(uiCreate);

        // The left button turns. The middle one moves the camera: the engine reports no event of it to a control, so the frame
        // asks the button itself, over these areas (QGVAR(inspect3DHits), fnc_onFrame).
        _hit ctrlAddEventHandler ["MouseButtonDown", {
            params ["", "_button"];

            // On a box of the modding view (fnc_drawHotspots), lying over this area: the press is the box's - its click comes
            // with the release (below, fnc_hotspotClick).
            private _spot = [getMousePosition] call FUNC(hotspotAt);

            if (_spot getOrDefault ["floating", false]) exitWith {
                GVAR(spotPress) = [_spot get "slot", _button];

                if (_button == 0) then {
                    [_spot get "slot"] call FUNC(hotspotPress);
                };
            };

            GVAR(spotPress) = [];

            if (_button == 0) then {
                GVAR(inspect3DTurn) = getMousePosition;
            };

            // The modding view's points lie over these areas (fnc_drawHotspots): held, an area would be drawn over them and
            // take their clicks - the focus goes on at once, the turn follows the button all the same.
            if ((uiNamespace getVariable [QGVAR(hotspots), []]) isNotEqualTo []) then {
                [{ctrlSetFocus (uiNamespace getVariable [QGVAR(filterSink), controlNull])}] call FUNC(later);
            };
        }];
        _hit ctrlAddEventHandler ["MouseButtonUp", {
            params ["", "_button"];

            GVAR(spotPress) params [["_slot", ""], ["_pressed", -1]];
            GVAR(spotPress) = [];

            if (_slot isNotEqualTo "" && {_pressed == _button} && {(([getMousePosition] call FUNC(hotspotAt)) getOrDefault ["slot", ""]) isEqualTo _slot}) then {
                [_slot, _button, true] call FUNC(hotspotClick);
            };
        }];
        _hit ctrlAddEventHandler ["MouseButtonDblClick", {
            params ["", "_button"];

            if (_button == 0) then {
                ["reset"] call FUNC(inspect3D);
            };
        }];
        // The display reports the same turn of the wheel: one per frame counts.
        _hit ctrlAddEventHandler ["MouseZChanged", {
            params ["", "_scroll"];

            if (GVAR(lastWheel3D) isEqualTo diag_frameNo) exitWith {true};

            GVAR(lastWheel3D) = diag_frameNo;
            ["zoom", [_scroll]] call FUNC(inspect3D);
            true
        }];
    } forEach _hitRects;

    uiNamespace setVariable [QGVAR(inspect3DHits), _hitRects];
} else {
    uiNamespace setVariable [QGVAR(inspect3DHits), []];

    ["stop"] call FUNC(inspect3D);

    // As the rules draw it (icon=): larger, smaller or moved, and cut to the lighter box where it would reach out.
    [
        _display, _group, _pictureInner, _info getOrDefault ["picture", ""], _info getOrDefault ["icon", ICON_PLAIN], [1, 1, 1, 1],
        [_padX, _cursor, _innerW, _pictureH]
    ] call FUNC(uiItemPicture);

    if (_attachments isNotEqualTo []) then {
        [_display, _group, _pictureInner, _attachments] call FUNC(drawAttachments);
    };
};

// 2D or 3D, a switch in the box's corner, for an item with a model of its own: one dark track, the side shown lit on it. 3D is
// greyed out without Picture-in-Picture. The choice is kept for the next items and games.
if (_showToggle) then {
    private _accent = (_theme getOrDefault ["accent", [0.84, 0.54, 0.1, 1]]) select [0, 3];
    private _shown = ["2d", "3d"] select _show3D;

    [_display, _group, [_trackX, _toggleY, _trackW, _toggleH], [0, 0, 0, 0.55], _toggleH / 2] call FUNC(uiPanel);

    {
        _x params ["_view", "_label", "_index"];

        private _active = _view isEqualTo _shown;
        private _buttonTheme = +_theme;

        _buttonTheme set ["radius", _segmentH / 2];
        _buttonTheme set ["button", [[0, 0, 0, 0], _accent + [1]] select _active];
        _buttonTheme set ["buttonHover", [[1, 1, 1, 0.1], _accent + [1]] select _active];
        _buttonTheme set ["buttonText", [_colorText2, _theme getOrDefault ["onAccent", [0, 0, 0, 1]]] select _active];

        private _left = _trackX + SQUARE(_inset) + _segmentW * _index;
        private _button = [
            _display, _group, [_left, _toggleY + _inset, _segmentW, _segmentH], "inspectView" + _view, _label, "", _buttonTheme, {
                params ["", "_id"];

                GVAR(inspectView) = ["2d", "3d"] select (_id isEqualTo "inspectView3d");
                profileNamespace setVariable [QGVAR(inspectView), GVAR(inspectView)];

                call FUNC(drawInspect);
            }, _view isEqualTo "3d" && {!isPiPEnabled}, -1, true
        ] call FUNC(uiButton);

        if (_view isEqualTo "3d" && {!isPiPEnabled}) then {
            [_button select -1, LLSTRING(Inspect_3DNoPiP)] call FUNC(setTooltip);
        };
    } forEach [["2d", LLSTRING(Inspect_2D), 0], ["3d", LLSTRING(Inspect_3D), 1]];
};

// The view's buttons on the picture's foot: from the left, from the right and reset on its left, the checkbox on its right.
if (_viewRow && {_viewRect isNotEqualTo []}) then {
    _viewRect params ["_viewX", "_viewY", "_viewW", "_viewH"];

    private _chipSize = _textUnit * 0.48;
    private _chipGap = SQUARE(_textUnit * 0.18);
    private _edge = SQUARE(_textUnit * 0.3);
    private _rowY = _viewY + _viewH - _viewRowH - _textUnit * 0.22;
    private _accent = (_theme getOrDefault ["accent", [0.84, 0.54, 0.1, 1]]) select [0, 3];
    private _round = (_theme getOrDefault ["radius", 0]) > 0;
    private _chipTheme = +_theme;

    // Dark on the picture, whatever lies behind them.
    _chipTheme set ["radius", [0, _viewRowH * 0.3] select _round];
    _chipTheme set ["button", [0, 0, 0, 0.55]];
    _chipTheme set ["buttonHover", [0.25, 0.25, 0.25, 0.8]];

    private _chipX = _viewX + _edge;

    {
        _x params ["_id", "_label", "_tip", "_code"];

        private _chipW = ([_label, "", _viewRowH, _chipSize, _chipTheme] call FUNC(buttonWidth)) max SQUARE(_viewRowH * 1.3);
        private _button = [_display, _group, [_chipX, _rowY, _chipW, _viewRowH], _id, _label, "", _chipTheme, _code, false, _chipSize, true] call FUNC(uiButton);

        [_button select -1, _tip] call FUNC(setTooltip);

        _chipX = _chipX + _chipW + _chipGap;
    } forEach [
        ["viewLeft", LLSTRING(Inspect_ViewLeft), LLSTRING(Inspect_ViewLeft_Tip), {["side", [0]] call FUNC(inspect3D)}],
        ["viewRight", LLSTRING(Inspect_ViewRight), LLSTRING(Inspect_ViewRight_Tip), {["side", [180]] call FUNC(inspect3D)}],
        ["viewReset", LLSTRING(Inspect_ViewReset), LLSTRING(Inspect_ViewReset_Tip), {["reset"] call FUNC(inspect3D)}]
    ];

    // The checkbox, as the settings' are: a box in the accent colour with its tick while it is on, its words beside it - on a
    // dark plate, and the whole plate takes the click.
    private _shown = ["shown", _class] call FUNC(weaponView);
    private _label = LLSTRING(Inspect_ViewSlot);
    private _boxH = _viewRowH * 0.6;
    private _boxW = SQUARE(_boxH);
    private _labelW = (_label getTextWidth [_font, _chipSize]) * TEXT_SLACK;
    private _plateW = _boxW + _labelW + SQUARE(_viewRowH * 0.25) * 3;
    private _plateX = _viewX + _viewW - _edge - _plateW;
    private _boxX = _plateX + SQUARE(_viewRowH * 0.25);

    [_display, _group, [_plateX, _rowY, _plateW, _viewRowH], [0, 0, 0, 0.55], [0, _viewRowH * 0.3] select _round] call FUNC(uiPanel);
    [_display, _group, [_boxX, _rowY + (_viewRowH - _boxH) / 2, _boxW, _boxH], [[1, 1, 1, 0.16], _accent + [1]] select _shown, _boxH * 0.2] call FUNC(uiPanel);

    if (_shown) then {
        [_display, _group, [_boxX, _rowY + (_viewRowH - _boxH) / 2, _boxW, _boxH], UI_TEX(icon_check_ca), [1, 1, 1, 1]] call FUNC(uiIcon);
    };

    [
        _display, _group, [_boxX + _boxW + SQUARE(_viewRowH * 0.25), _rowY, _labelW, _viewRowH], _label, _chipSize, _colorText, _font, 0, "hint"
    ] call FUNC(uiLabel);

    private _check = [_display, "AIO_Hitbox", _group, [_plateX, _rowY, _plateW, _viewRowH]] call FUNC(uiCreate);

    [_check, LLSTRING(Inspect_ViewSlot_Tip)] call FUNC(setTooltip);
    _check ctrlAddEventHandler ["ButtonClick", {
        [{
            private _class = GVAR(inspect) param [0, "", [""]];

            if (_class isEqualTo "") exitWith {};

            ["apply", _class, !(["shown", _class] call FUNC(weaponView))] call FUNC(weaponView);

            // The card anew: the box ticked or not, and the weapon as its slot shows it from now on.
            GVAR(scene3D) deleteAt "sideDir";
            ["centre"] call FUNC(inspect3D);
            call FUNC(drawInspect);
        }] call FUNC(later);
    }];
};

// How to move it, on the foot of the 3D picture itself (see the measures above) - on one line, in letters as large as its width
// lets them be. And the box's corners round again, as the card's are: the outside of a quarter circle in the card's colour
// over each corner of view and foot (Mia, 0.7.25 - the picture's own corners are square).
if (_show3D && {_viewRect isNotEqualTo []}) then {
    _viewRect params ["_viewX", "_viewY", "_viewW", "_viewH"];

    private _stripY = _viewY + _viewH;
    private _hintSize = _textUnit * 0.68;
    private _hintRoom = _viewW - SQUARE(_textUnit * 0.5);
    private _hintW = (_hint3D getTextWidth [_font, _hintSize]) * 1.05;

    if (_hintW > _hintRoom) then {
        _hintSize = _hintSize * _hintRoom / _hintW;
    };

    [_display, _group, [_viewX, _stripY, _viewW, _hint3DH], _hint3D, _hintSize, _colorText2, _font, 2, "hint"] call FUNC(uiLabel);

    private _maskRadius = (round (((_theme getOrDefault ["radius", 0]) min (_pictureH / 4)) / pixelH)) * pixelH;

    if (_maskRadius >= pixelH * 2) then {
        private _maskW = (round (SQUARE(_maskRadius) / pixelW)) * pixelW;
        private _maskColor = (((_theme getOrDefault ["inspectBg", [0.06, 0.06, 0.06, 0.98]]) select [0, 3]) apply {_x max 0}) + [1];
        private _boxBottom = _cursor + _pictureH + _hint3DH;

        {
            _x params ["_texture", "_maskX", "_maskY"];

            private _mask = [_display, _group, [_maskX, _maskY, _maskW, _maskRadius], _texture, _maskColor] call FUNC(uiIcon);
            _mask ctrlEnable false;
        } forEach [
            [UI_TEX(mask_tl_ca), _padX, _cursor],
            [UI_TEX(mask_tr_ca), _padX + _innerW - _maskW, _cursor],
            [UI_TEX(mask_bl_ca), _padX, _boxBottom - _maskRadius],
            [UI_TEX(mask_br_ca), _padX + _innerW - _maskW, _boxBottom - _maskRadius]
        ];
    };
};

_cursor = _cursor + _pictureH + _hint3DH + _gap;

// The weapon's parts: on the 3D picture and in a row under it (fnc_drawHotspots). No point on the switch.
if (_partsH > 0) then {
    [
        _display, _group, _viewRect, [_padX, _cursor, _innerW, _partsH],
        [[], [[_trackX - _inset, _toggleY - _inset, _trackW + _inset * 2, _toggleH + _inset * 2]]] select _showToggle,
        _base, _attachments, _theme
    ] call FUNC(drawHotspots);

    _cursor = _cursor + _partsH + _gap;
};

// How to change the parts.
if (_hintModifyH > 0) then {
    // In the middle of the card, and never wider than it: with larger text its end was cut off at the card's edge and the line
    // stood off-centre (Mia, 0.7.30).
    private _tip = LLSTRING(Modify_Tip);
    private _tipSize = _textUnit * 0.55;
    private _tipW = (_tip getTextWidth [_font, _tipSize]) * 1.06;

    if (_tipW > _innerW) then {
        _tipSize = _tipSize * _innerW / _tipW;
    };

    [_display, _group, [0, _cursor - _gap * 0.5, _width, _hintModifyH], _tip, _tipSize, _muted, _font, 2, "hint"] call FUNC(uiLabel);

    _cursor = _cursor + _hintModifyH;
};

if (_descH > 0) then {
    private _desc = [_display, "AIO_StructuredText", _group, [_padX, _cursor, _innerW, _descH]] call FUNC(uiCreate);
    _desc ctrlSetStructuredText _descText;

    _cursor = _cursor + _descH + _gap;
};

{
    _x params ["_label", "_value", ["_valueText", ""]];

    private _rowTop = _cursor + _forEachIndex * _rowH;

    [_display, _group, [_padX, _rowTop, _innerW * 0.4, _rowH], _label, _textUnit * 0.58, _muted, _font, 0, "hint"] call FUNC(uiLabel);

    // A number is how full something is: a bar over the first half of the value's room, its text after it.
    if (_value isEqualType 0) then {
        private _barW = _innerW * 0.3;
        private _barH = (2 max round (_textUnit * 0.1 / pixelH)) * pixelH;

        [
            _display, _group, [_padX + _innerW * 0.4, _rowTop + (_rowH - _barH) / 2, _barW, _barH], _value,
            _theme getOrDefault ["barTrack", [1, 1, 1, 0.06]], _theme getOrDefault ["barFill", [0.84, 0.54, 0.1, 1]], _barH / 2, GRADIENT_BARS
        ] call FUNC(uiBar);

        [
            _display, _group, [_padX + _innerW * 0.4 + _barW + SQUARE(_textUnit * 0.3), _rowTop, _innerW * 0.3 - SQUARE(_textUnit * 0.3), _rowH],
            [_valueText, _innerW * 0.3 - SQUARE(_textUnit * 0.3), _font, _textUnit * 0.58] call FUNC(fitText), _textUnit * 0.58, _colorText, _font, 1, "value"
        ] call FUNC(uiLabel);
    } else {
        // All the room its label leaves: a mod's long name was cut off after 60 % of the card ("Advanced Combat Environment 3....",
        // Mia, 0.7.15).
        private _labelW = (((_label getTextWidth [_font, _textUnit * 0.58]) * TEXT_SLACK + SQUARE(_textUnit * 0.6)) min (_innerW * 0.4));

        [
            _display, _group, [_padX + _labelW, _rowTop, _innerW - _labelW, _rowH],
            [_value, _innerW - _labelW, _font, _textUnit * 0.58] call FUNC(fitText), _textUnit * 0.58, _colorText, _font, 1, "value"
        ] call FUNC(uiLabel);
    };
} forEach _rows;
