--!nocheck
--[[

    Murmur Entity Types

    Griffin Dalby
    2025.11.07

]]

local __types = {}

--[[$ ENTITY $]]--
--[[ This section provides types for the "entity" object, which combines
    all behaviors into a cohesive module. ]]
local entity = {}
entity.__index = entity

--#region entity
export type _self_entity = {
    drives: DriveManager,
    goals: {}
}
export type MurmurEntity = typeof(setmetatable({}, entity))
--#endregion

--[[ DRIVES ]]--
--[[ This section provides IDrives & Drive objects, which control what
    drives the entity to do certain actions. ]]
--#region
local drive_manager, drive = {}, {}
drive_manager.__index = drive_manager
drive.__index = drive

--#region drive_manager

--> Parameters
export type _drive_settings = { inital: number, rate: number, curve: string, bounds: {number} }

--> Manager
export type _self_drive_manager = {
    drives: {[string]: EntityDrive}
}
export type DriveManager = typeof(setmetatable({}, drives))

function drive_manager:with(name: string, settings: _drive_settings)
    : DriveManager end

--#endregion

--#region drive

export type _self_drive = {
    name: string,
    settings: _drive_settings,

    value: number,
    rate: number,
    curve: (v: number, r: number, dt: number) -> number,
    bounds: {number}
}
export type EntityDrive = typeof(setmetatable({}, drive))

--#endregion
--#endregion

return __types