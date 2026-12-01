// The vanilla Virtual Arsenal's function, BIS_fnc_arsenal, with "Open" asked first whether this mod takes it
// (aio_arsenal_fnc_handleBIOpen) - see functions\fnc_biArsenal.inc.sqf. BI's library loads that file in
// place of its own. Everything but "Open" runs the vanilla arsenal's code untouched: the file another mod gave this
// entry before this addon took it (S.O.G. Prairie Fire's), else BI's (fnc_biChain).
//
// A mod or compat addon whose file the search in fnc_biChain cannot find names it in this same class, in an addon that
// loads after this one (requiredAddons "aio_arsenal" and the other mod's): aio_wraps = "\its\path\fn_arsenal.sqf";
// It is not set here, so that such an addon's value stays whichever loads first.
class CfgFunctions {
    class A3_Bootcamp {
        class Inventory {
            class arsenal {
                // The leading backslash is required: BI's function library ignores a custom file for a BIS
                // function unless its path starts with one or with a3 (functions_f\initFunctions.sqf:352-357).
                file = QPATHTOF(functions\fnc_biArsenal.inc.sqf);
            };
        };
    };
};
