local isLightsActive = false

-- Listen for LVC light toggles
RegisterNetEvent("lvc_ToggleLights_c")
AddEventHandler("lvc_ToggleLights_c", function(sender, state)
    if sender == GetPlayerServerId(PlayerId()) then
        isLightsActive = state

        -- Turn LVC lights on/off
        local ped = PlayerPedId()
        local vehicle = GetVehiclePedIsIn(ped, false)
        if vehicle ~= 0 then
            -- This triggers the LVC system to update the vehicle lights
            TriggerEvent("lvc:toggleLights", isLightsActive)
        end
    end
end)

local ped = PlayerPedId()
local veh = GetVehiclePedIsIn(ped, false)
local model = GetEntityModel(veh)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)

        local ped = PlayerPedId()
        local vehicle = GetVehiclePedIsIn(ped, false)
        if vehicle ~= 0 and GetPedInVehicleSeat(vehicle, -1) == ped then

            local speed = GetEntitySpeed(vehicle) * 2.23694
            local sirenOn = IsVehicleSirenOn(vehicle)
            local micActive = NetworkIsPlayerTalking(PlayerId())
            local brakeActive = IsControlPressed(0, 72)

            local coords = GetEntityCoords(ped)
            local hour, minute, second = GetClockHours(), GetClockMinutes(), GetClockSeconds()
            local year, month, day = GetClockYear(), GetClockMonth() + 1, GetClockDayOfMonth()
            local coordStr = string.format("N%.6f W%.6f", coords.x, coords.y)
            local timeStr = string.format("%02d/%02d/%d %02d:%02d:%02d", month, day, year, hour, minute, second)

-- Command to change player info
RegisterCommand("setPlayerInfo", function(source, args, raw)
    if #args >= 3 then
        playerDept = args[1]
        playerName = args[2]
        playerBadge = args[3]

        -- Optional notification on screen
        SetNotificationTextEntry("STRING")
        AddTextComponentString("Player info updated: Dept="..playerDept..", Name="..playerName..", Badge="..playerBadge)
        DrawNotification(false, false)
    else
        SetNotificationTextEntry("STRING")
        AddTextComponentString("Usage: /setPlayerInfo [Department] [Name] [Badge]")
        DrawNotification(false, false)
    end
end, false)

-- Example notification function
RegisterNetEvent('myHUD:notify')
AddEventHandler('myHUD:notify', function(msg)
    SetNotificationTextEntry("STRING")
    AddTextComponentString(msg)
    DrawNotification(false, false)
end)

            local function drawTxt(text, x, y, scale, r, g, b, a, center)
                SetTextFont(0)
                SetTextProportional(1)
                SetTextScale(scale, scale)
                SetTextColour(r, g, b, a)
                SetTextDropshadow(0, 0, 0, 0, 255)
                SetTextEdge(1, 0, 0, 0, 255)
                SetTextDropShadow()
                SetTextOutline()
                SetTextCentre(center)
                SetTextEntry("STRING")
                AddTextComponentString(text)
                DrawText(x, y)
            end

            drawTxt("MOTOROLA", 0.015, 0.02, 0.5, 255, 255, 255, 255, false)
            drawTxt("SOLUTIONS", 0.105, 0.02, 0.5, 255, 255, 255, 255, false)
            drawTxt(coordStr, 0.5, 0.02, 0.5, 255, 255, 255, 255, true)
            drawTxt(timeStr .. "  M505-022729", 0.8, topLineY, 0.4, 255,255,255,255, false)
            drawTxt(string.format("Patrol: %d MPH", math.floor(speed)), 0.175, 0.94, 0.5, 255, 255, 255, 255, false)

            drawTxt("[mic]", 0.45, 0.95, 0.5, micActive and 0 or 255, micActive and 255 or 255, micActive and 0 or 255, 255, false)
            drawTxt("[brakes]", 0.5, 0.95, 0.5, brakeActive and 0 or 255, brakeActive and 255 or 255, brakeActive and 0 or 255, 255, false)
            drawTxt("[lights]", 0.58, 0.95, 0.5, sirenOn and 0 or 255, isLightsActive and 255 or 255, sirenOn and 0 or 255, 255, false)
        end
    end
end)
