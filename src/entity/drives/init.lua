--!strict
--[[

    Murmur Entity Drives

    Griffin Dalby
    2025.11.07

    "Drives" are the foundations of Murmur entities, as all other
    behaviors build off of the values drives provide.

    A "Drive" is a continuous parameter that:
      1. Changes over time (decay / growth)
      2. Can be affected by stimuli
      3. Can be affected by actions
      4. Influences goal utilities
    
    This module provides exports for both DriveManager and singleton 
    Drive instance.

--]]

--]] Modules
local DriveManager = require(script.drive_manager)
local Drive = require(script.drive)

--]] Exports
return {
    newManager = DriveManager.new,
    newDrive = Drive.new
}