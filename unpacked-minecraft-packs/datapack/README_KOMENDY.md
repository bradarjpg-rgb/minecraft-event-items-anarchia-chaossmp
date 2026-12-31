# Chaos Eventówki — datapack 1.21.11

Wgraj ZIP do `world/datapacks/` (nie rozpakowuj do dodatkowego folderu), następnie wykonaj `/minecraft:reload`.

Trzymaj właściwy przedmiot w głównej ręce i wykonaj komendę jako gracz:

## Krwawy Żniwiarz — CMD 30001
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:krwawy_zniwiarz
```

## Młot Tytana — CMD 30010
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:mlot_tytana
```

## Crystalowa Kusza — CMD 30011
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:crystalowa_kusza
```

## Włócznia Apokalipsy — CMD 30012
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:wlocznia_apokalipsy
```

## Kosa Dusz — CMD 30013
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:kosa_dusz
```

## Kilof Grincha — CMD 30014
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:kilof_grincha
```

## Łuk Natury — CMD 30015
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:luk_natury
```

## Trójząb Kresu — CMD 30016
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:trojzab_kresu
```

## Lodowy Trójząb — CMD 30017
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:lodowy_trojzab
```

## Sztylet Feniksa — CMD 30018
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:sztylet_feniksa
```

## Różdżka Iluzjonisty — CMD 30019
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:rozdzka_iluzjonisty
```

## Medkit — CMD 30020
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:medkit
```

## Kajdany — CMD 30021
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:kajdany
```

## Tarcza Smoczego Władcy — CMD 30022
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:tarcza_smoczego_wladcy
```

## Totem Lizakowy — CMD 30023
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:totem_lizakowy
```

## Totem Zagłady — CMD 30024
```mcfunction
/minecraft:item modify entity @s weapon.mainhand chaos:totem_zaglady
```

Sprawdzenie:
```mcfunction
/data get entity @s SelectedItem.components
```

Datapack ustawia wyłącznie `minecraft:custom_model_data`; nie zmienia materiału, nazwy, enchantów ani mechaniki. Model/teksturę wybiera resource pack.
