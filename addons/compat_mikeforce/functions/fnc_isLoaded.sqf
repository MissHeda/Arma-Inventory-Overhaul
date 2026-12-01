#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Whether the mission is Mike Force or one of its forks: its config has CfgItemInteractions and its function
 * vn_mf_fnc_consume exists. Both come with the mission's files, which the forks copy; the header's gameType
 * ("mikefrc") is not asked, a fork may change it. Only true once the mission has started (postInit).
 *
 * Arguments:
 * None
 *
 * Return Value:
 * Mike Force is running <BOOL>
 *
 * Example:
 * call aio_compat_mikeforce_fnc_isLoaded;
 *
 * Public: No
 */

isClass (missionConfigFile >> "CfgItemInteractions") && {!isNil "vn_mf_fnc_consume"}
