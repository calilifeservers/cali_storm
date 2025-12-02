-- Variable to track current weather
local currentWeather = nil
local blackoutState = false
local lastWeatherRange = nil
local lastSoundPlayedTime = {}

-- Function: Check the current server time and verify weather
function checkServerTimeForWeather()
    local serverHour = tonumber(os.date("%H"))   -- Get server hour
    local serverMinute = string.format("%02d", tonumber(os.date("%M"))) -- Format minute to always show two digits

    -- Debug: Print current time in the console if debug mode is enabled
    if Config.DebugMode then
        print("Current Server Time: " .. serverHour .. ":" .. serverMinute)
    end

    for _, range in ipairs(Config.WeatherSchedule) do
        -- Debug: Print the configured weather range if debug mode is enabled
        if Config.DebugMode then
            print("Checking Range: " .. range.startHour .. ":" .. range.startMinute .. " to " .. range.endHour .. ":" .. range.endMinute)
            print("Configured Weather: " .. range.weather)
        end

        -- Check if current time falls within the range
        if isTimeInRange(serverHour, serverMinute, range.startHour, range.startMinute, range.endHour, range.endMinute) then
            -- If weather doesn't match, update it
            if currentWeather ~= range.weather then
                currentWeather = range.weather
                TriggerEvent("qb-weathersync:server:setWeather", currentWeather) -- Update weather
				TriggerEvent('qb-weathersync:server:RequestStateSync')
                TriggerClientEvent("QBCore:Notify", -1, {type = "warning", text = range.message}) -- Send notification
                if Config.DebugMode then
                    print("Weather changed to: " .. currentWeather) -- Debug: Log weather change
                end
            elseif Config.DebugMode then
                print("Weather is already set to: " .. currentWeather) -- Debug: Log no change
            end
			
			-- Play sound if entering a new range OR if repeatSound is enabled
                if range.playSound then
                    local lastPlayed = lastSoundPlayedTime[range]
                    local repeatMs = (range.repeatSeconds and range.repeatSeconds * 1000) or math.huge -- Convert seconds to milliseconds
					local volume = range.soundVolume or 1.0 -- Default to 1.0 if not set

                    if lastWeatherRange ~= range or (range.repeatSound and os.time() - (lastPlayed or 0) >= (repeatMs / 1000)) then
                        TriggerClientEvent("InteractSound_CL:PlayOnAll", -1, range.soundFile, volume)
                        lastSoundPlayedTime[range] = os.time()
                        lastWeatherRange = range
						if Config.DebugMode then print("Tornado Siren was played at: " .. tostring(lastSoundPlayedTime)) end
					end
                end
			
			-- Handle blackout state
            if Config.BlackoutEnabled and blackoutState ~= range.blackout then
                blackoutState = range.blackout
                TriggerEvent("qb-weathersync:server:toggleBlackout", blackoutState)
                if Config.DebugMode then print("Blackout state set to: " .. tostring(blackoutState)) end
            end

            return -- Exit once we find the matching range
        end
    end

    -- Debug: If no range matches, print that no weather change occurred
    if Config.DebugMode then
        print("No matching weather range found.")
    end
end

-- Helper Function: Check if current time is within a specified range
function isTimeInRange(currentHour, currentMinute, startHour, startMinute, endHour, endMinute)
    local currentTime = currentHour * 60 + currentMinute
    local startTime = startHour * 60 + startMinute
    local endTime = endHour * 60 + endMinute

    if startTime < endTime then
        -- Normal range (e.g., 23:00 to 23:30)
        return currentTime >= startTime and currentTime < endTime
    else
        -- Overnight range (e.g., 23:30 to 00:00)
        return currentTime >= startTime or currentTime < endTime
    end
end

-- Periodic Check: Run the check every minute
CreateThread(function()
    while true do
        checkServerTimeForWeather()
        Wait(60000) -- Wait for 1 minute before checking again
    end
end)