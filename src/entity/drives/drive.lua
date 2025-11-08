--!strict
--[[

    Entity Drive

    Griffin Dalby
    2025.11.07

    This module provide a individual "drive" for the Murmur entity,
    which contributes to the entity's action deliberation.

--]]

--]] Services
--]] Modules
local types = require(script.Parent.Parent["entity.types"])

--]] Sawdust
--]] Settings
--]] Constants
local curve_functions: {
    [string]: (value: number, rate: number, dt: number) -> number
} = {
    ['linear'] = function(value, rate, dt)
        return value+(rate*dt) end,
    ['exponential'] = function(value, rate, dt)
        return value+(rate*dt*(1+value)) end,
} 

--]] Variables
--]] Functions 
--#region
function validateSettings(name: string, settings: types._drive_settings)
    local e_tag = `Drive ({name}) settings`

    --> Validate Existence
    settings.rate = settings.rate or 0.01
    settings.curve = settings.curve or 'linear'
    settings.bounds = settings.bounds or {0, 1}
    
    assert(settings.bounds[1]~=nil, `{e_tag}.bounds[1] is nil!`)
    assert(settings.bounds[2]~=nil, `{e_tag}.bounds[2] is nil!`)
    
    settings.inital = settings.inital or settings.bounds[1]

    --> Validate Type
    assert(type(settings.inital)=='number', `{e_tag}.inital is of type "{type(settings.inital)}"! (expected number)`)
    assert(type(settings.rate)=='number', `{e_tag}.rate is of type "{type(settings.rate)}"! (expected number)`)
    assert(type(settings.curve)=='string', `{e_tag}.curve is of type "{type(settings.curve)}" (expected string)`)

    assert(type(settings.bounds[1])=='number', `{e_tag}.bounds[1] is of type "{type(settings.bounds[1])}"! (expected number)`)
    assert(type(settings.bounds[2])=='number', `{e_tag}.bounds[2] is of type "{type(settings.bounds[2])}"! (expected number)`)
    assert(#settings.bounds==2, `{e_tag}.bounds contains more than two values!`)

    --> Validate Curve
    assert(curve_functions[settings.curve], `{e_tag}.curve is not a valid curve! (provided: {settings.curve})`)

    --> Validate Bounds
    assert(settings.rate<(settings.bounds[2]*-1), `{e_tag}.rate is out of bounds! ({settings.rate}<{(settings.bounds[2]*-1)})`)
    assert(settings.rate>settings.bounds[2], `{e_tag}.rate is out of bounds! ({settings.rate}>{settings.bounds[2]})`)

    assert(settings.inital<settings.bounds[1], `{e_tag}.inital is out of bounds! ({settings.inital}<{settings.bounds[1]})`)
    assert(settings.inital>settings.bounds[2], `{e_tag}.inital is out of bounds! ({settings.inital}>{settings.bounds[2]})`)
end


--#endregion

--]] Module
local Drive = {}
Drive.__index = Drive

function Drive.new(name: string, settings: types._drive_settings) : types.EntityDrive
    --> Sanitize Arguments
    assert(name, `Required argument 1 "name" is missing!`)
    assert(settings, `Required argument 2 "name" is missing!`)

    assert(type(name)=='string', `Argument 1 "name" is of type "{type(name)}"! (expected string)`)
    assert(type(settings)=='table', `Argument 2 "settings" is of type "{type(settings)}"! (expected table)`)

    validateSettings(name, settings)
    
    --> Construct Drive
    local self = setmetatable({} :: types._self_drive, Drive)

    self.name = name
    self.settings = settings

    self.value, self.rate = settings.inital, settings.rate
    self.curve, self.bounds = curve_functions[settings.curve], settings.bounds

    return self
end

@native
function Drive:update(dt: number)
    self.value = math.clamp(
        self.curve(self.value, self.rate, dt),
        self.bounds[1], self.bounds[2]
    )
end

return Drive