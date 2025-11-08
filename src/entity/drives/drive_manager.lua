--!strict
--[[

    Entity Drive Manager

    Griffin Dalby
    2025.11.07

    This module provides a "Drive Manager" for the Murmur entity, which
    controls the dynamic "wants & needs" of the entity (the drives.)

--]]

--]] Services
--]] Modules
local types = require(script.Parent.Parent["entity.types"])

local IDrive = require(script.Parent.drive)

--]] Sawdust
--]] Settings
--]] Constants
--]] Variables
--]] Functions
--]] Module
local DriveManager = {}
DriveManager.__index = DriveManager

function DriveManager.new() : types.DriveManager
    local self = setmetatable({} :: types._self_drive_manager, DriveManager)

    self.drives = {}

    return self
end

--[[ 
    Creates a new "drive" within the DriveManager with the specified
    name & settings, then returns self for chaining.
    
    @param name Internal reference to this drive
    @param settings Fine-tune this drive 
    @return DriveManager
]]
function DriveManager:with(name: string, settings: types._drive_settings) : types.DriveManager
    assert(self.drives[name]==nil, `There is already a drive registered under "{name}"!`)

    local new_drive = IDrive.new(name, settings)
    self.drives[name] = new_drive
    
    return self
end

--[[ 
    Updates the value of all appended drives in the DriveManager.
]]
@native
function DriveManager:update(dt: number)
    for _, drive: types.EntityDrive in self.drives do
        drive:update()
    end
end

return DriveManager