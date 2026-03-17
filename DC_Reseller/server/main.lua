local ESX = exports['es_extended']:getSharedObject()
local itemLabelCache = {}

local function getItemLabel(name)
    if not name then return '???' end
    if itemLabelCache[name] then return itemLabelCache[name] end

    local label = ESX.GetItemLabel and ESX.GetItemLabel(name) or nil
    itemLabelCache[name] = label or name
    return itemLabelCache[name]
end


local function notify(src, msg, nType)
    TriggerClientEvent('esx:showNotification', src, msg, nType or 'info')
end


local function giveReward(xPlayer, reward, times)
    times = times or 1

    if type(reward) == 'table' and reward[1] then
        for _, r in ipairs(reward) do
            giveReward(xPlayer, r, times)
        end
        return
    end

    if type(reward) ~= 'table' then return end

    if reward.type == 'item' then
        local itemName = reward.item
        local amount = (reward.count or 0) * times
        if itemName and amount > 0 then
            xPlayer.addInventoryItem(itemName, amount)
        end
    elseif reward.type == 'account' then
        local accountName = reward.item
        local amount = (reward.count or 0) * times
        if accountName and amount > 0 then
            xPlayer.addAccountMoney(accountName, amount)
        end
    else
        print(('[exchange] Unknown reward type: %s'):format(tostring(reward.type)))
    end
end

RegisterNetEvent('exchange:openMenu', function(pointId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    local point = Config.ExchangePoints[pointId]
    if not point or not point.exchanges then return end

    local ped = GetPlayerPed(src)
    local coords = GetEntityCoords(ped)
    local dist = #(coords - point.coords.xyz)
    if dist > 10.0 then return end

    local options = {}

    for i, ex in ipairs(point.exchanges) do
        local giveItem = ex.give.item
        local need = tonumber(ex.give.count) or 1
        if need <= 0 then need = 1 end

        local invItem = xPlayer.getInventoryItem(giveItem)
        local have = invItem and invItem.count or 0

        local times = math.floor(have / need)
        local can = times > 0

        local giveLabel = invItem and invItem.label or getItemLabel(giveItem)
        local receiveLabel = getItemLabel(ex.receive.item)
        local receiveCount = ex.receive.count or 0

        local desc
        if can then
            desc = Config.Locales['can_exchange']:format(
                have,
                giveLabel,
                times * need,
                giveLabel,
                times * receiveCount,
                receiveLabel
            )
        else
            desc = Config.Locales['need_items']:format(need, giveLabel)
        end

        options[#options+1] = {
            index = i, 
            title = ex.label,
            description = desc,
            disabled = not can,
            icon = 'money-bill'
        }
    end

    TriggerClientEvent(
        'exchange:showMenu',
        src,
        pointId,
        options,
        point.label
    )
end)


RegisterNetEvent('exchange:do', function(pointId, index)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    local point = Config.ExchangePoints and Config.ExchangePoints[pointId]
    if not point then return end

    local ped = GetPlayerPed(src)
    local coords = GetEntityCoords(ped)
    local dist = #(coords - point.coords.xyz)
    if dist > 10.0 then return end

    local ex = point.exchanges and point.exchanges[index]
    if not ex or not ex.give or not ex.receive then return end

    local giveItem = ex.give.item
    local need = tonumber(ex.give.count) or 1
    if need <= 0 then need = 1 end

    local invItem = giveItem and xPlayer.getInventoryItem(giveItem) or nil
    local have = invItem and invItem.count or 0

    if have < need then
        notify(src, Config.Locales['not_enough_items'], 'error')
        return
    end

    local times = math.floor(have / need)
    if times <= 0 then
        notify(src, Config.Locales['not_enough_items'], 'error')
        return
    end

    local toRemove = times * need

    xPlayer.removeInventoryItem(giveItem, toRemove)

    giveReward(xPlayer, ex.receive, times)

    local giveLabel = invItem and invItem.label or getItemLabel(giveItem)
    notify(src, Config.Locales['exchange_success']:format(toRemove, giveLabel), 'success')
end)
