# DC_Reseller

**DC_Reseller** est un script simple et efficace pour FiveM (ESX) permettant aux joueurs d'échanger des objets contre d'autres objets ou de l'argent (sale, propre) via des PNJ interactifs positionnés sur la carte.

Idéal pour la revente de drogue, l'échange de jetons de casino, le marché noir, etc.

## 🌟 Fonctionnalités

- Multi-points de revente configurables facilement.
- Calcul automatique : les joueurs peuvent échanger tout leur stock d'un coup.
- Interface utilisateur fluide avec **ox_lib** (context menu).
- Interactions immersives avec les PNJ via **ox_target**.
- **Sécurité avancée** : Vérification de la distance côté serveur pour éviter la triche via les menus de mods.
- Prise en charge des récompenses de type "item" et "account" (argent, argent sale).
- Entièrement traduisible (Locales dans le `config.lua`).

## 📋 Prérequis

Ce script nécessite l'installation des ressources suivantes sur votre serveur :

- [es_extended](https://github.com/esx-framework/esx_core) (Framework ESX)
- [ox_lib](https://github.com/overextended/ox_lib) (Menus contextuels)
- [ox_target](https://github.com/overextended/ox_target) (Interactions)

## 📥 Installation

1. Téléchargez ou clonez ce dossier dans le dossier des resources de votre serveur.
2. Renommez le dossier en `DC_Reseller` (s'il ne l'est pas déjà).
3. Ajoutez `ensure DC_Reseller` dans votre fichier `server.cfg`.

## ⚙️ Configuration

Vous pouvez personnaliser presque tout dans le fichier `config.lua` :
- `Config.Locales` : Textes et dialogues du script pour le rendre bilingue si besoin.
- `Config.ExchangePoints` : Positions des PNJ, modèles (ped), et la liste des objets à donner/recevoir.

**Exemple de configuration d'un PNJ avec un échange d'objet vers de l'argent sale:**
```lua
reseller = {
    label = "Isa (Revendeuse)",
    ped = "mp_f_cardesign_01",
    coords = vector4(-98.3414, -2358.0217, 8.3647, 84.8060),

    exchanges = {
        {
            label = "Revendre brique de weed",
            give = { item = "weed_brick", count = 1 },
            receive = { type = "item", item = "black_money", count = 350 } 
            -- Note: Si votre serveur utilise un très vieux ESX sans inventaire as items,
            -- utilisez 'type = "account"' et 'item = "black_money"'.
        }
    }
}
```

## 🛠 Support & Licence

Script créé par **Dellie Code**.
Libre de droits et open-source. N'hésitez pas à proposer des améliorations ou créer des forks !

## DISCORD
https://discord.gg/XnkrNnqFtK


<img width="934" height="767" alt="Capture d&#39;écran 2026-03-17 134019" src="https://github.com/user-attachments/assets/3d727d3b-3128-4ab7-9418-b5e60a1b29c6" />

