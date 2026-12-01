#include "script_component.hpp"

ADDON = false;

#include "XEH_PREP.hpp"

// Mike Force's armor function as it came, and the wrapper put in its place (fnc_patchArmor). Its "init" builds armor
// bars on the vanilla inventory and starts with an unguarded waitUntil {!isNull findDisplay 602}; spawned from Mike
// Force's InventoryOpened handler on every opening, it waited for a display this window never lets open - one more
// scheduled script that never ended per opening. The wrapper leaves "init" out; every other case is Mike Force's own
// (its "refresh" already asks whether 602 is open).
GVAR(armorCalc) = {0};
GVAR(armorCalcWrapper) = {
    if ((_this param [0, "init"]) isEqualTo "init") exitWith {0};

    _this call GVAR(armorCalc)
};

ADDON = true;
