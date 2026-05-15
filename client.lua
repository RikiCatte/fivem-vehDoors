local forceopen = false

RegisterCommand("opendoors", function()
    local veh = GetVehiclePedIsIn(PlayerPedId(), false)
    if veh and DoesEntityExist(veh) then
        for d = 0, 3 do
            SetVehicleDoorOpen(veh, d, false, true)
        end
        forceopen = true
        while forceopen and IsPedInAnyVehicle(PlayerPedId(), false) do 
            for d = 0, 3 do
                SetVehicleDoorOpen(veh, d, false, false)
            end
            Wait(50)
        end
    end
end, false)

RegisterCommand("closedoors", function()
    local veh = GetVehiclePedIsIn(PlayerPedId(), false)
    if veh and DoesEntityExist(veh) then
        forceopen = false
        for d = 0, 3 do
            SetVehicleDoorShut(veh, d, false)
        end
    end
end, false)