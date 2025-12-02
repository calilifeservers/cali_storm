Config = {}

-- Toggle debug mode (true to enable, false to disable)
Config.DebugMode = false

-- Enable or disable blackout functionality
Config.BlackoutEnabled = true


-- Weather schedule configuration
Config.WeatherSchedule = {
    {startHour = 22, startMinute = 59, endHour = 23, endMinute = 10, weather = "RAIN", message = "Rain has started—drive carefully!", blackout = false, playSound = false, repeatSound = false, repeatSeconds = nil, soundFile = "tornado", soundVolume = nil},
    {startHour = 23, startMinute = 10, endHour = 23, endMinute = 15, weather = "THUNDER", message = "Heavy Storm rolling in, take cover!", blackout = false, playSound = false, repeatSound = false, repeatSeconds = 0, soundFile = "tornado", soundVolume = nil},
	{startHour = 23, startMinute = 15, endHour = 23, endMinute = 20, weather = "THUNDER", message = "There goes the power!", blackout = true, playSound = true, repeatSound = true, repeatSeconds = 120, soundFile = "tornado", soundVolume = 0.4},
	{startHour = 23, startMinute = 20, endHour = 23, endMinute = 25, weather = "THUNDER", message = "Are you still here?", blackout = false, playSound = false, repeatSound = false, repeatSeconds = nil, soundFile = "tornado", soundVolume = nil},
	{startHour = 23, startMinute = 25, endHour = 23, endMinute = 30, weather = "THUNDER", message = "You have been warned, proceed at your own risk!", blackout = true, playSound = true, repeatSound = true, repeatSeconds = 120, soundFile = "tornado", soundVolume = 0.6},
}