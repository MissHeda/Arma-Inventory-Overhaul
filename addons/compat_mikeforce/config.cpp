#include "script_component.hpp"

// For Mike Force, S.O.G. Prairie Fire's game mode (Savage Game Design; a mission, with forks that copy its files). It has
// no CfgPatches class to depend on, so this addon always loads and does nothing outside a Mike Force mission
// (fnc_isLoaded, asked at postInit: the mission's CfgItemInteractions and its function vn_mf_fnc_consume).
//
// Mike Force eats, drinks and takes medicine from the vanilla inventory: food, drinks and medicine are magazines of
// 100 "rounds", and a double click on one in the uniform, vest or backpack list (LBDblClick on IDC 619/633/638 of
// display 602, functions\core\ui\fn_armor_calc.sqf "init") opens its own menu (fn_ui_sub_menu.sqf) with the rows of
// the mission's CfgItemInteractions >> <class> >> interactActions[]. This window never lets display 602 open, so none
// of that ran. Here the same rows are rows of the window's right-click menu (aio_gui_fnc_addMenuEntry), doing what
// that menu's buttons do (fnc_menuRun). A double click follows the player's setting (aio_gui_doubleClick, fnc_init).
class CfgPatches {
    class ADDON {
        name = COMPONENT_NAME;
        units[] = {};
        weapons[] = {};
        requiredVersion = REQUIRED_VERSION;
        requiredAddons[] = {
            "cba_main",
            "aio_main",
            "aio_storage",
            "aio_gui"
        };
        author = "Miss Heda";
        url = ECSTRING(main,URL);
        VERSION_CONFIG;
    };
};

#include "CfgEventHandlers.hpp"
