#define COMPONENT compat_antistasi_arsenal
#define COMPONENT_BEAUTIFIED AIO - Antistasi Arsenal
#include "\z\aio\addons\main\script_mod.hpp"
#include "\z\aio\addons\main\script_macros.hpp"

// The vanilla arsenal's tab indices JNA keeps its stock by (IDC_RSCDISPLAYARSENAL_TAB_* of BI's defineResinclDesign.inc):
// the magazines of the open container's cargo tab and the list of all magazines - both counted in rounds, not magazines.
#define JNA_TAB_CARGOMAG 21
#define JNA_TAB_CARGOMAGALL 26

// JNA's file that loads a saved loadout, as this addon runs it (fnc_loadInventory).
#define JNA_FILE_LOADINVENTORY "\x\A3A\addons\jeroen_arsenal\JNA\fn_arsenal_loadInventory.sqf"
// How long the grid panel keeps still while JNA loads a saved loadout, at most (fnc_loadInventory): its file runs
// scheduled, a few frames as a rule; should it break off, the panel goes on after this many frames.
#define LOAD_QUIET_FRAMES 600

// One empty list per tab, as JNA's jna_dataList and jn_fnc_arsenal_cargoToArray have them.
#define JNA_EMPTY [[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
