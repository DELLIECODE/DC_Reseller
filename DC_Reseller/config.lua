Config = {}

Config.Locales = {
    ['nothing_to_exchange'] = "~r~Tu n'as rien à échanger.",
    ['invalid_exchange'] = "~r~Erreur : échange invalide.",
    ['not_enough_items'] = "~r~Tu n'as pas assez d'objets.",
    ['exchange_success'] = "Échange effectué : %sx %s",
    ['menu_title'] = "Échanges",
    ['exchange_title'] = "Échange",
    ['can_exchange'] = "Tu as : %sx %s\n➡️ Échanger : %sx %s → %sx %s",
    ['need_items'] = "Requis : %sx %s"
}

Config.ExchangePoints = {

    reseller = {
        label = "Isa",
        ped = "mp_f_cardesign_01",
        coords = vector4(-98.3414, -2358.0217, 9.3647-1, 84.8060),

        exchanges = {
            {
                label = "Revendre brique de weed",
                give = { item = "weed_brick", count = 1 },
                receive = { type = "item", item = "black_money", count = 350 }
            },
            {
                label = "Revendre de weed haute qualité",
                give = { item = "high_quality_weed_brick", count = 1 },
                receive = { type = "item", item = "black_money", count = 500 }
            },
            {
                label = "Revendre brique de Coke",
                give = { item = "cooked_coke_brick", count = 1 },
                receive = { type = "item", item = "black_money", count = 2200 }
            },
            {
                label = "Revendre brique de Coke haute qualité",
                give = { item = "high_quality_coke_brick", count = 1 },
                receive = { type = "item", item = "money", count = 3000 }
            }
        }
    },
    casino = {
        label = "Molly",
        ped = "ig_molly",
        coords = vector4(929.7408, 39.4249, 80.8990-1, 349.4655),

        exchanges = {
            {
                label = "2 demi-jetons → 1 jeton",
                give = { item = "demijeton", count = 2 },
                receive = { type = "item", item = "jeton", count = 1 }
            }
        }
    }
}
