#include "script_component.hpp"

class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "aio_items"
        };
        author = "Miss Heda";
        url = ECSTRING(main,URL);
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"

// A person's whole load the engine's canAdd stops at (1000 in the game's config): far above anything the grid
// holds, so the cells decide. The engine's stamina divides by it too - fnc_soldierLoad makes up for that.
class CfgInventoryGlobalVariable {
    maxSoldierLoad = SOLDIER_LOAD;
};
