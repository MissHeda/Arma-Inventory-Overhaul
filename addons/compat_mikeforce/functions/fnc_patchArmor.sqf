#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Puts the wrapper of XEH_preInit in the place of Mike Force's vn_mf_fnc_armor_calc, whose "init" would wait for the
 * vanilla inventory forever (see there). Only while that function can be changed: Mike Force compiles its functions
 * so (allowFunctionsRecompile = 1); a mission that compiles them final keeps its own, and the RPT says once that its
 * waiting scripts stay. A function that is already the wrapper is left as it is; one made anew is wrapped again.
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Wrapped now <BOOL>
 *
 * Example:
 * call aio_compat_mikeforce_fnc_patchArmor;
 *
 * Public: No
 */

if (isNil "vn_mf_fnc_armor_calc" || {!(vn_mf_fnc_armor_calc isEqualType {})}) exitWith {false};
if (vn_mf_fnc_armor_calc isEqualTo GVAR(armorCalcWrapper)) exitWith {false};

if (isFinal "vn_mf_fnc_armor_calc") exitWith {
    if (isNil QGVAR(armorFinalTold)) then {
        GVAR(armorFinalTold) = true;
        INFO("Mike Force: its armor function is final - each inventory opening leaves a script waiting for the vanilla inventory.");
    };

    false
};

GVAR(armorCalc) = vn_mf_fnc_armor_calc;
vn_mf_fnc_armor_calc = GVAR(armorCalcWrapper);

true
