#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * The rules engine's parts of a rules text (aio_items_fnc_parseRules), read once per text while the wizard is open:
 * the wizard asks for the same few texts - the draft, the saved setup, the default - again and again, and reading
 * one of 250 000 characters takes most of a second. Each caller gets a copy of its own to change.
 *
 * Kept are the last PARSE_CACHE_SIZE texts; fnc_onLoad starts with none.
 *
 * Arguments:
 * 0: Rules text <STRING>
 *
 * Return Value:
 * The text's parts, as aio_items_fnc_parseRules returns them <HASHMAP>
 *
 * Example:
 * [GVAR(draftText)] call aio_setup_fnc_parse;
 *
 * Public: No
 */

params [["_text", "", [""]]];

private _cache = missionNamespace getVariable [QGVAR(parseCache), createHashMap];
private _ast = _cache get _text;

if (isNil "_ast") then {
    _ast = [_text] call EFUNC(items,parseRules);

    if (isNil "_ast" || {!(_ast isEqualType createHashMap)}) exitWith {};

    if (count _cache >= PARSE_CACHE_SIZE) then {
        _cache = createHashMap;
    };

    _cache set [_text, _ast];
    missionNamespace setVariable [QGVAR(parseCache), _cache];
};

if (isNil "_ast") exitWith {nil};

+_ast
