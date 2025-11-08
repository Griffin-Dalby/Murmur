--!strict
--[[

    Murmur Entity

    Griffin Dalby
    2025.11.07

    This module provides the "Entity" object for the Murmur framework,
    an abstraction that provides multiple systems for a cohesive entity
    brain.

--]]

--]] Services
--]] Modules
local types = require(script["entity.types"])

local IDrives = require(script.drives)

--]] Sawdust
--]] Settings
--]] Constants
--]] Variables
--]] Functions
--]] Module
local entity = {}
entity.__index = entity

function entity.new() : types.MurmurEntity
    local self = setmetatable({} :: types._self_entity, entity)

    self.drives = IDrives.newManager()
    self.goals = {}

    return self
end

return entity