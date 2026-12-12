#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Whether the vanilla arsenal's own Save / Load dialog is up (its "template" group, IDC 35919; Antistasi's arsenal uses
 * the same one). Shown and hidden by its fade, as BIS_fnc_arsenal and jn_fnc_arsenal do and ask it themselves. It lies in
 * the middle of the screen, under the panel's column where the two meet - while it is up the panel leaves it the focus
 * and takes no mouse (fnc_onFrame, fnc_isOver), or the engine drew the panel over its Save, Load and Delete buttons
 * (ItsNotHardItsEZ, Discord 2026-12-12).
 *
 * Arguments:
 * 0: The arsenal's display <DISPLAY> (default: the one the panel is attached to)
 *
 * Return Value:
 * The dialog is up <BOOL>
 *
 * Example:
 * [] call aio_arsenal_fnc_templateShown;
 *
 * Public: No
 */

disableSerialization;

params [["_display", uiNamespace getVariable [QGVAR(display), displayNull], [displayNull]]];

if (GVAR(kind) isNotEqualTo "bi" || {isNull _display}) exitWith {false};

private _template = _display displayCtrl BI_IDC_TEMPLATE;

!isNull _template && {ctrlShown _template} && {ctrlFade _template == 0}
