-- Configuration
local idleTime = 30 * 60 * 1000 -- 30 minutes in milliseconds
local checkInterval = 5 * 60 * 1000 -- Check every 5 minutes
local idleTimer = nil
local idleMode = false

-- Function to start idle mode
local function startIdleMode()
    print("[IdleShutdown] No players online. Entering idle mode...")
    idleMode = true
    for _, resource in ipairs(GetResources()) do
        if resource ~= GetCurrentResourceName() then -- Don't stop this resource
            StopResource(resource)
        end
    end
end

-- Function to exit idle mode
local function exitIdleMode()
    if idleMode then
        print("[IdleShutdown] Player joined! Exiting idle mode...")
        idleMode = false
        for _, resource in ipairs(GetResources()) do
            if resource ~= GetCurrentResourceName() then
                StartResource(resource)
            end
        end
    end
end

-- Periodically check player count
Citizen.CreateThread(function()
    while true do
        local playerCount = #GetPlayers()
        if playerCount == 0 and not idleTimer then
            -- Start 30-minute countdown
            idleTimer = SetTimeout(idleTime, function()
                if #GetPlayers() == 0 then
                    startIdleMode()
                end
                idleTimer = nil
            end)
            print("[IdleShutdown] Idle timer started.")
        elseif playerCount > 0 and idleTimer then
            -- Cancel timer if players join
            print("[IdleShutdown] Player joined. Canceling idle timer.")
            idleTimer = nil
        end
        Citizen.Wait(checkInterval)
    end
end)

-- Event: player connecting cancels idle mode
AddEventHandler('playerConnecting', function(name, setKickReason, deferrals)
    exitIdleMode()
end)