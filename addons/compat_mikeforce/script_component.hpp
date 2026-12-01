#define COMPONENT compat_mikeforce
#define COMPONENT_BEAUTIFIED AIO - Mike Force
#include "\z\aio\addons\main\script_mod.hpp"
#include "\z\aio\addons\main\script_macros.hpp"

// The slots of CBA's item context menu Mike Force's menu stands for: the player's own uniform, vest and backpack (it
// hooks only those three lists of the vanilla inventory, fn_armor_calc.sqf "init").
#define MF_SLOTS ["UNIFORM_CONTAINER", "VEST_CONTAINER", "BACKPACK_CONTAINER"]

// Mike Force's class of CfgItemInteractions that only holds the rows every magazine gets (its ammo repack): left out,
// the window has a repack of its own.
#define MF_REPACK_CLASS "allammosettings"

// How often Mike Force's armor function is looked at, to be wrapped again if a recompile made it anew (fnc_patchArmor),
// in seconds.
#define MF_PATCH_EVERY 2
