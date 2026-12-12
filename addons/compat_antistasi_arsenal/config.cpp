#include "script_component.hpp"

// For Antistasi Ultimate (Workshop 3020755032). It names none of that mod's addons as required: Antistasi lists every addon
// that does as an "extender" and warns about each one that does not declare its exact version (A3A_compatibility), at
// every mission start until it is updated. So this one always loads and does nothing without Antistasi (XEH_preInit
// looks for A3A_jeroen_arsenal). Antistasi's arsenal (JNA, A3A_jeroen_arsenal) is the vanilla Virtual Arsenal with a shared stock: the
// server keeps how many of each item the rebels own (jna_dataList) and every take and return goes through it. This
// addon registers that stock with the grid panel (aio_arsenal_fnc_registerPool), so the panel lies beside JNA's list
// as it does beside ACE Arsenal's, and everything it adds or takes away is counted against the stock.
class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "cba_main",
            "aio_main",
            "aio_arsenal",
            "aio_compat_antistasi"
        };
        author = "Miss Heda";
        url = ECSTRING(main,URL);
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"

// JNA's own function pointed at this addon's, as aio_compat_antistasi does for Antistasi's (its config.cpp says how the
// class merges whichever addon loads first): it runs JNA's file with its three adds into the containers changed
// (fnc_loadInventory). Without Antistasi it is never called.
//   jn_fnc_arsenal_loadInventory    a saved loadout fuller than the engine's load allows arrives whole
class CfgFunctions {
    class JN {
        class JNA {
            class arsenal_loadInventory {
                file = QPATHTOF(functions\fnc_loadInventory.sqf);
            };
        };
    };
};
