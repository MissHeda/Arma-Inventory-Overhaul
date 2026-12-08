#include "..\script_component.hpp"
/*
 * Author: Miss Heda
 * Keeps the engine's stamina as it was although this mod's config raised a person's whole load
 * (CfgInventoryGlobalVariable >> maxSoldierLoad, SOLDIER_LOAD instead of 1000) so that a plain "unit canAdd class"
 * no longer says no above 1000. The engine's stamina counts loadCoef * loadAbs / maxSoldierLoad (measured: 60 s of
 * it times one minus that, a forced walk at one and above): with the limit a hundred times higher a unit would
 * never tire of its load. So the unit's trait "loadCoef" is raised by the same factor (aio_storage_soldierScale),
 * and stamina, the forced walk and what the trait is for stay what they were.
 *
 * What others set is kept: a trait that is not what was set here last is somebody else's word (a mission's "half
 * the load" for a class, a respawn's fresh 1) and becomes the unit's own value, which is then scaled. ACE's
 * movement writes the trait as well, from a value it noted once (ace_movement_loadCoef) and the virtual load
 * (1 + virtual load / maxSoldierLoad): that note is the unit's own value here too and is written before the
 * first scaling, so ACE never takes a scaled trait for the unit's own; the virtual load's share is counted
 * against 1000 as before. A value at or above half the factor cannot be a unit's own (1.9 is a unit that
 * cannot move) and is taken for a scaled one that lost its note.
 *
 * Only where the unit is local (a trait is its owner's to set). Asked every frame for the player with "only if
 * somebody else wrote" - one getUnitTrait against the note, so ACE's write lasts a frame - and every LIFT_WATCH
 * seconds in full. Nothing to do where another mod's maxSoldierLoad won over this one's (the factor is 1 then).
 *
 * Arguments:
 * 0: Unit, local here <OBJECT>
 * 1: Work it out anew even if the trait is what was set last <BOOL> (default: true)
 *
 * Return Value:
 * The trait was set <BOOL>
 *
 * Example:
 * [player] call aio_storage_fnc_soldierLoad;
 *
 * Public: No
 */

params [["_unit", objNull, [objNull]], ["_full", true, [true]]];

private _scale = missionNamespace getVariable [QGVAR(soldierScale), 1];

// A dead body carries nothing to tire of: the engine gives its trait as NaN (seen for a player killed in a vehicle).
if (_scale <= 1 || {isNull _unit} || {!alive _unit} || {!local _unit} || {!(_unit isKindOf "CAManBase")}) exitWith {false};

private _current = _unit getUnitTrait "loadCoef";

// A trait that is no number, or no finite one (NaN): nothing here can be right then.
if (!(_current isEqualType 0) || {!finite _current}) exitWith {false};

(_unit getVariable [QGVAR(loadCoef), [1, -1]]) params [["_own", 1, [0]], ["_set", -1, [0]]];

// A note that holds NaN (written from such a trait by an older version) is no note.
if (!finite _own || {!finite _set}) then {
    _own = 1;
    _set = -1;
};

private _foreign = _set < 0 || {abs (_current - _set) > COEF_MARGIN * (_set max 1)};

if (!_foreign && {!_full}) exitWith {false};

private _ace = !isNil QACEFUNC(movement,handleVirtualMass);
private _aceOwn = _unit getVariable [QACEGVAR(movement,loadCoef), -1];

if (_foreign) then {
    _own = _current;

    // ACE's own write, from its note and the virtual load: the note is the unit's own value.
    if (_ace && {_aceOwn >= 0}) then {
        private _virtual = 0;

        {
            _virtual = _virtual + (_x getVariable [QACEGVAR(movement,vLoad), 0]);
        } forEach [_unit, uniformContainer _unit, vestContainer _unit, backpackContainer _unit];

        private _aceWrites = (1 + _virtual / SOLDIER_LOAD) * _aceOwn;

        if (abs (_current - _aceWrites) <= COEF_MARGIN * (_aceWrites max 1)) then {
            _own = _aceOwn;
        };
    };
};

// A scaled value that lost its note (the unit came from a machine that did not send it).
if (_own >= _scale / 2) then {
    _own = _own / _scale;
};

// ACE notes the trait it finds at its first look and builds on it ever after: the unit's own value, not a scaled one.
if (_ace && {_aceOwn isNotEqualTo _own}) then {
    _unit setVariable [QACEGVAR(movement,loadCoef), _own, true];
};

// ACE's virtual load, against the load the game's config had.
private _virtual = 0;

if (_ace) then {
    {
        _virtual = _virtual + (_x getVariable [QACEGVAR(movement,vLoad), 0]);
    } forEach [_unit, uniformContainer _unit, vestContainer _unit, backpackContainer _unit];
};

private _want = _scale * _own * ((1 + _virtual / VANILLA_SOLDIER_LOAD) max 0);

// Another mod's virtual load or note that is no finite number: no value is better than NaN in the engine.
if (!finite _want) exitWith {false};

if (!_foreign && {abs (_current - _want) <= COEF_MARGIN * (_want max 1)}) exitWith {false};

_unit setUnitTrait ["loadCoef", _want];

// What the engine made of it is what is compared next time. Public: it travels with the unit to its next owner.
_unit setVariable [QGVAR(loadCoef), [_own, _unit getUnitTrait "loadCoef"], true];

true
