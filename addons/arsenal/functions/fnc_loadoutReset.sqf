#include "..\script_component.hpp"
#include "..\defines.hpp"
/*
 * Author: Miss Heda
 * A loadout was set on the soldier the open arsenal is dressing (CBA_loadoutSet for ACE's unit, a saved loadout loaded
 * in Antistasi's arsenal): his three containers are new objects with other contents. The places and the loadout noted
 * before are stale for them and dropped (fnc_keepPlaces would write the old arrangement to them, and add what the old
 * gear held), nothing is moved out for LOADOUT_QUIET_FRAMES frames while the new things are still added and placed
 * (fnc_stageOverflow), and the panel is looked at again a frame later (fnc_settle).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * None
 *
 * Example:
 * [] call aio_arsenal_fnc_loadoutReset;
 *
 * Public: No
 */

if (!GVAR(attached)) exitWith {};

GVAR(kept) = [];
GVAR(keptAt) = 0;
GVAR(keptLoadout) = [];
GVAR(loadoutFrame) = diag_frameNo + LOADOUT_QUIET_FRAMES;

[] call FUNC(settle);
