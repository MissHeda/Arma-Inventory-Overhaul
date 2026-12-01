#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * At preInit: checks that this addon's BIS_fnc_arsenal is the one in force (fnc_checkBIOverride) and, if it is,
 * finds the file it hands on to - another mod's that it replaced, else BI's (fnc_biChain) - and registers the safety
 * net on the vanilla arsenal's opening (fnc_biSafetyNet).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * call aio_arsenal_fnc_biInit;
 *
 * Public: No
 */

if (call FUNC(checkBIOverride)) then {
    call FUNC(biChain);
};

call FUNC(biSafetyNet);
