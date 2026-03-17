local ESX = exports.es_extended:getSharedObject()


RegisterNetEvent('exchange:showMenu', function(pointId, serverOptions, title)
    if not serverOptions or #serverOptions == 0 then
        ESX.ShowNotification(Config.Locales['nothing_to_exchange'])
        return
    end

    local options = {}

    for _, opt in ipairs(serverOptions) do
        options[#options+1] = {
            title = opt.title or Config.Locales['exchange_title'],
            description = opt.description,
            icon = opt.icon or 'money-bill',
            disabled = opt.disabled == true,

            onSelect = function()
                if opt.index then
                    TriggerServerEvent('exchange:do', pointId, opt.index)
                else
                    ESX.ShowNotification(Config.Locales['invalid_exchange'])
                end
            end
        }
    end

    lib.registerContext({
        id = 'exchange_menu_' .. pointId,
        title = title or Config.Locales['menu_title'],
        options = options
    })

    lib.showContext('exchange_menu_' .. pointId)
end)

CreateThread(function()
    for pointId, data in pairs(Config.ExchangePoints) do
        RequestModel(data.ped)
        while not HasModelLoaded(data.ped) do Wait(0) end

        local ped = CreatePed(4, data.ped, data.coords.xyz, data.coords.w, false, true)
        SetEntityInvincible(ped, true)
        FreezeEntityPosition(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)

        exports.ox_target:addLocalEntity(ped, {
            {
                label = data.label,
                icon = 'fa-solid fa-money-bill',
                onSelect = function()
                    TriggerServerEvent('exchange:openMenu', pointId)
                end
            }
        })
    end
end)
