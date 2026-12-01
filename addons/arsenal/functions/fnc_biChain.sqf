#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * At preInit, once per game: which BIS_fnc_arsenal this addon's wrapper (fnc_biArsenal.inc.sqf) hands every call on to.
 *
 * The wrapper takes BIS_fnc_arsenal's entry in CfgFunctions (A3_Bootcamp >> Inventory >> arsenal >> file). Another mod
 * may replace the vanilla arsenal the same way - S.O.G. Prairie Fire does, with tabs of its own (insignia, IDC 957/958
 * and lists 987/988). Of two addons that set that file, the one loaded last wins and the other's value is gone from the
 * merged config: when this addon loads after such a mod, the wrapper ran BI's file, the other mod's code never ran,
 * and its extra tabs lay unmanaged over the right column (Discord report on 0.7.33 with S.O.G., every biArsenal mode).
 *
 * So the wrapper hands on to the file the entry had before this addon took it, found here:
 *   1. A file named in the entry itself, aio_wraps = "\path\fn_arsenal.sqf" - for a small compat addon (loaded after
 *      this one and the other mod) or the other mod itself, if the search below cannot find it.
 *   2. Else every other addon that touched the entry (configSourceAddonList; BI's own A3_ ones and this mod's left
 *      out): its PBO is looked up by its name among the loaded ones (allAddonsInfo - "vn\ui_f_vietnam\" for
 *      ui_f_vietnam, "z\tag\addons\name\" for tag_name), its own config read on its own (loadConfig of its config.bin
 *      or config.cpp), and the file it gives the entry taken - or its category's file + "\fn_arsenal.sqf". A path BI's
 *      library would not have taken for a BIS function (initFunctions: no "a3" at its start and a backslash after it)
 *      is skipped, as the library skips it. Of several, the last in the list wins, as the last loaded would have.
 *   3. Else BI's own file, included in the wrapper as before.
 * The file must exist (fileExists); it is compiled final into uiNamespace aio_arsenal_biChained once per game, which
 * the wrapper reads at every call. Only while this addon's wrapper is the one in force (fnc_checkBIOverride): when the
 * other mod won the entry, its code runs anyway, and the safety net (fnc_biSafetyNet) does the rest.
 *
 * Another addon touched the entry and its config could not be read (an encrypted PBO loadConfig cannot read, a PBO
 * named unlike its CfgPatches class), or it names a file that does not exist: BI's file runs, as before, the RPT says
 * so, and uiNamespace aio_arsenal_biLost is true - the controls such a mod adds beyond BI's 27 tabs are hidden on each
 * open (fnc_biHideStray), so that at least BI's right column works. An addon whose config was read and that sets no
 * file only adds to the entry: no loss.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * The file the wrapper hands on to, "" for BI's own <STRING>
 *
 * Example:
 * call aio_arsenal_fnc_biChain;
 *
 * Public: No
 */

// Once per game: the config does not change while the game runs, and uiNamespace outlives the mission.
if (uiNamespace getVariable [QGVAR(biChainDone), false]) exitWith {
    uiNamespace getVariable [QGVAR(biChainFile), ""]
};

uiNamespace setVariable [QGVAR(biChainDone), true];
uiNamespace setVariable [QGVAR(biChainFile), ""];
uiNamespace setVariable [QGVAR(biLost), false];

private _entry = configFile >> "CfgFunctions" >> "A3_Bootcamp" >> "Inventory" >> "arsenal";
private _slash = toString [92];

// A path BI's function library takes for a BIS function (initFunctions.sqf: "a3" at index 0 or 1, or no backslash
// after the first character).
private _fnc_allowed = {
    params ["_path"];

    private _lower = toLowerANSI _path;
    private _a3 = _lower find "a3";

    _path isNotEqualTo "" && {(_a3 in [0, 1]) || {(_lower find _slash) <= 0}}
};

// 1. Named in the entry.
private _named = getText (_entry >> "aio_wraps");
private _file = "";

if (_named isNotEqualTo "") then {
    if (fileExists _named) then {
        _file = _named;
    } else {
        WARNING_1("BIS_fnc_arsenal: aio_wraps names %1 - no such file.",_named);
    };
};

// 2. The other addons that touched the entry.
private _own = toLowerANSI QUOTE(PREFIX) + "_";
private _others = (configSourceAddonList _entry) select {
    private _lower = toLowerANSI _x;
    (_lower select [0, 3]) isNotEqualTo "a3_" && {(_lower select [0, count _own]) isNotEqualTo _own}
};

private _lost = [];

if (_file isEqualTo "" && {_others isNotEqualTo []}) then {
    // PBO prefixes by the CfgPatches names they may carry: the last folder, and the first or the second folder joined
    // to it with an underscore.
    private _byName = createHashMap;

    {
        private _prefix = _x select 0;
        private _parts = (toLowerANSI _prefix) splitString _slash;

        if (_parts isNotEqualTo []) then {
            private _last = _parts select -1;
            private _keys = [_last];

            if (count _parts > 1) then {_keys pushBack ((_parts select 0) + "_" + _last)};
            if (count _parts > 2) then {_keys pushBack ((_parts select 1) + "_" + _last)};

            {
                private _list = _byName getOrDefault [_x, []];
                _list pushBackUnique _prefix;
                _byName set [_x, _list];
            } forEach _keys;
        };
    } forEach allAddonsInfo;

    {
        private _patch = _x;
        private _read = false;
        private _hit = "";

        {
            private _prefix = _x;

            if ((_prefix select [count _prefix - 1]) isNotEqualTo _slash) then {_prefix = _prefix + _slash};

            {
                // Kept in a variable while it is read: a config loadConfig gives is gone once nothing holds it.
                private _config = loadConfig (_prefix + _x);

                if (!isNull _config && {isClass (_config >> "CfgPatches" >> _patch)}) exitWith {
                    _read = true;

                    private _path = getText (_config >> "CfgFunctions" >> "A3_Bootcamp" >> "Inventory" >> "arsenal" >> "file");

                    if (_path isEqualTo "") then {
                        private _category = getText (_config >> "CfgFunctions" >> "A3_Bootcamp" >> "Inventory" >> "file");

                        if (_category isNotEqualTo "") then {_path = _category + _slash + "fn_arsenal.sqf"};
                    };

                    if ([_path] call _fnc_allowed) then {_hit = _path};
                };
            } forEach ["config.bin", "config.cpp"];

            if (_read) exitWith {};
        } forEach (_byName getOrDefault [toLowerANSI _patch, []]);

        switch (true) do {
            case (!_read): {
                _lost pushBack _patch;
            };
            case (_hit isEqualTo ""): {
                INFO_1("BIS_fnc_arsenal: %1 adds to its entry without a file of its own.",_patch);
            };
            case (fileExists _hit): {
                INFO_2("BIS_fnc_arsenal: %1 replaces it with %2.",_patch,_hit);
                _file = _hit;
            };
            default {
                WARNING_2("BIS_fnc_arsenal: %1 names %2 - no such file.",_patch,_hit);
                _lost pushBack _patch;
            };
        };
    } forEach _others;
};

if (_file isEqualTo "") exitWith {
    if (_lost isNotEqualTo []) then {
        uiNamespace setVariable [QGVAR(biLost), true];
        WARNING_1("BIS_fnc_arsenal: no file found of %1 that changed it - BI's own runs and their extra arsenal tabs are hidden.",_lost);
    };

    ""
};

// Compiled once, final: the wrapper calls it with BI's arguments, as it would include the file.
uiNamespace setVariable [QGVAR(biChained), compileFinal preprocessFileLineNumbers _file];
uiNamespace setVariable [QGVAR(biChainFile), _file];

INFO_1("BIS_fnc_arsenal: the wrapper hands on to %1.",_file);

_file
