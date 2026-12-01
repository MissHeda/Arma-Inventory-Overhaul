#include "script_component.hpp"

if (!hasInterface) exitWith {};

// The mission's config and its functions are there by now. Outside Mike Force nothing more happens.
if !(call FUNC(init)) exitWith {};

// Mike Force's armor function, wrapped now and again whenever a recompile made it anew (allowFunctionsRecompile is
// on in Mike Force's description.ext).
call FUNC(patchArmor);
[{call FUNC(patchArmor)}, MF_PATCH_EVERY] call CBA_fnc_addPerFrameHandler;
