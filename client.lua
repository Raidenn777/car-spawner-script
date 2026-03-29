-- This registers the command /adder
RegisterCommand('adder', function()
    -- 1. Get the player 
    local ped = PlayerPedId()

    -- 2. Get the player's location (Typo fixed: Entity)
    local pos = GetEntityCoords(ped)

    -- 3. Request the model (Typo fixed: Model)
    local model = "adder"
    RequestModel(model)

    -- 4. Wait for the model to load (Typo fixed: Model)
    while not HasModelLoaded(model) do
        Wait(500)
    end

    -- 5. Create a vehicle
    CreateVehicle(GetHashKey(model), pos.x, pos.y, pos.z, GetEntityHeading(ped), true, false)

    -- 6. Tell the chat (This must be OUTSIDE the CreateVehicle line)
    TriggerEvent('chat:addMessage', {
        color = {0, 255, 0},
        multiline = false,
        args = {'Me', 'Spawned an Adder!'}
    })
end, false) -- The RegisterCommand ends here