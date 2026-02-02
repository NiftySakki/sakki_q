local function SmoothExitCover(ped)
    if IsPedInCover(ped, false) then
        ClearPedTasks(ped)
    end
end

CreateThread(function()
    while true do
        Wait(0)

        local ped = PlayerPedId()

        if not IsPedInAnyVehicle(ped, false) then
            
            local hasWeapon, weaponHash = GetCurrentPedWeapon(ped, true)

            if hasWeapon and weaponHash ~= `WEAPON_UNARMED` then
                DisableControlAction(0, 44, true)

                if IsPedInCover(ped, false) then
                    SmoothExitCover(ped)
                end

            else
                EnableControlAction(0, 44, true)
            end
        end
    end
end)

AddEventHandler('ox_inventory:currentWeapon', function(data)
    local ped = PlayerPedId()

    if data then
        SmoothExitCover(ped)
    end
end)
