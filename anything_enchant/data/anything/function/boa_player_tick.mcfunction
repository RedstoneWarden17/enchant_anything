# 1. Arthropod-repellent armor (Slowness IV + pushback)
execute if data entity @s Inventory[{Slot:103b}].components."minecraft:enchantments"."minecraft:bane_of_arthropods" run function anything:boa_armor_aura
execute if data entity @s Inventory[{Slot:102b}].components."minecraft:enchantments"."minecraft:bane_of_arthropods" run function anything:boa_armor_aura
execute if data entity @s Inventory[{Slot:101b}].components."minecraft:enchantments"."minecraft:bane_of_arthropods" run function anything:boa_armor_aura
execute if data entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:bane_of_arthropods" run function anything:boa_armor_aura

# 2. 3x3 Cobweb Cleaver (any held BoA item)
execute if data entity @s SelectedItem.components."minecraft:enchantments"."minecraft:bane_of_arthropods" run fill ~-1 ~ ~-1 ~1 ~2 ~1 minecraft:air replace minecraft:cobweb

# 3. Non-weapon/non-armor BoA items: Wither I aura on nearby arthropods
execute if items entity @s weapon.* *[minecraft:enchantments~[{enchantment:"minecraft:bane_of_arthropods"}]] unless items entity @s weapon.* #anything:all_weapons unless items entity @s weapon.* #anything:all_armor run effect give @e[type=#minecraft:arthropod,distance=..6] minecraft:wither 2 0 true
