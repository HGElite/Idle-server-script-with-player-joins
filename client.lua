Citizen.CreateThread(function()
    while true do
        Citizen.Wait(5000)
        TriggerServerEvent('idleShutdown:checkStatus')
    end
end)

RegisterNetEvent('idleShutdown:notify')
AddEventHandler('idleShutdown:notify', function(message)
    -- Display a notification to the player (optional)
    SetNotificationTextEntry("STRING")
    AddTextComponentString(message)
    DrawNotification(false, false)
end)