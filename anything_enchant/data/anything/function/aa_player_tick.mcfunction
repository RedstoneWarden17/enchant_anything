# 1. Progressive Dolphin's Grace on non-helmet armor (Chest, Legs, Feet)
scoreboard players set @s aa_pieces 0
execute if data entity @s Inventory[{Slot:102b}].components."minecraft:enchantments"."minecraft:aqua_affinity" run scoreboard players add @s aa_pieces 1
execute if data entity @s Inventory[{Slot:101b}].components."minecraft:enchantments"."minecraft:aqua_affinity" run scoreboard players add @s aa_pieces 1
execute if data entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:aqua_affinity" run scoreboard players add @s aa_pieces 1

execute if score @s aa_pieces matches 1 run effect give @s minecraft:dolphins_grace 2 0 true
execute if score @s aa_pieces matches 2 run effect give @s minecraft:dolphins_grace 2 1 true
execute if score @s aa_pieces matches 3 run effect give @s minecraft:dolphins_grace 2 2 true

# Remember whether Aqua Affinity is held, including the tick after its last placeable item is used.
tag @s remove holding_aa
execute if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantment:"minecraft:aqua_affinity"}]] run tag @s add holding_aa
execute if items entity @s weapon.offhand *[minecraft:enchantments~[{enchantment:"minecraft:aqua_affinity"}]] run tag @s add holding_aa

# 2. Sponges: drain water in a 3-block radius while held.
execute if items entity @s weapon.* minecraft:sponge[minecraft:enchantments~[{enchantment:"minecraft:aqua_affinity"}]] run fill ~-3 ~-3 ~-3 ~3 ~3 ~3 minecraft:air replace minecraft:water
execute if items entity @s weapon.* minecraft:wet_sponge[minecraft:enchantments~[{enchantment:"minecraft:aqua_affinity"}]] run fill ~-3 ~-3 ~-3 ~3 ~3 ~3 minecraft:air replace minecraft:water

# 3. Other held Aqua Affinity items grant Conduit Power for 1s.
execute if items entity @s weapon.* *[minecraft:enchantments~[{enchantment:"minecraft:aqua_affinity"}]] unless items entity @s weapon.* #anything:non_special_aa run effect give @s minecraft:conduit_power 2 0 true
