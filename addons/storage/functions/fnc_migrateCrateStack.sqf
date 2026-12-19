#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Carries a value saved for 0.7.44's "Stack single items in crates and vehicles" over to 0.7.45, where the one
 * slider became a switch (aio_storage_crateStackOn) and a size (aio_storage_crateStack, 0 for no limit). In
 * 0.7.44 the slider went from 1 to 50 and 1 meant off; today a size of 1 is one a tile, which lays the tiles out
 * the same way - so nothing breaks without this. It only makes the settings say what they do: where a source
 * still holds the size 1, the switch is turned off there and the size goes back to its default, at the priority
 * the size had. A saved size of 2 and more is today's size as it is; the old default of 10 was never saved (CBA
 * keeps no value that is the default), so a server that never touched the setting gets the new default, no limit.
 *
 * Per source, as fnc_migrateSettings does it (aio_main):
 *   - the server's settings (on the server, single player included): set and stored in its profile;
 *   - the mission's (on every machine, each has the mission): set for this session - a mission cannot be written.
 * Called by CBA's event before it puts the settings into effect (XEH_preInit). Run again it finds nothing to do
 * in a profile. A cba_settings.sqf that still sets the size to 1 is read again at every start: the switch goes
 * off again (so turning it on in the menu does not last until the line is taken out of the file), and CBA does
 * not let a value from that file be changed - the size stays 1 there, which lays the tiles out the same way.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * In how many sources the switch was turned off <NUMBER>
 *
 * Example:
 * [] call aio_storage_fnc_migrateCrateStack;
 *
 * Public: No
 */

if (isNil "cba_settings_fnc_set" || {isNil "cba_settings_fnc_get"} || {isNil "cba_settings_fnc_priority"}) exitWith {0};

private _size = QGVAR(crateStack);
private _switch = QGVAR(crateStackOn);
private _count = 0;

{
    _x params ["_source", "_store"];

    // A source that does not set the size answers the default, 0.
    if (([_size, _source] call cba_settings_fnc_get) isEqualTo 1) then {
        private _priority = [_size, _source] call cba_settings_fnc_priority;

        // Each on its own: CBA answers false for a value that is the same already, which says nothing about the other.
        private _turned = [_switch, false, _priority, _source, _store] call cba_settings_fnc_set;
        private _reset = [_size, 0, _priority, _source, _store] call cba_settings_fnc_set;

        if (_turned || {_reset}) then {
            _count = _count + 1;

            INFO_3("%1 was 1 (off before 0.7.45) in the %2 settings: %3 is off there now, and the size is back at no limit.",_size,_source,_switch);
        };
    };
} forEach ([["mission", false]] + ([[], [["server", true]]] select isServer));

_count
