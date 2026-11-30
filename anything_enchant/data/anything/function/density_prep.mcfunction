scoreboard players reset @s density_lvl
execute store result score @s density_lvl run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:density" 1

scoreboard players operation @s exact_dmg = @s fall_dist
scoreboard players operation @s exact_dmg *= @s density_lvl
scoreboard players set #two_hundred exact_dmg 200
scoreboard players operation @s exact_dmg /= #two_hundred exact_dmg

execute if score @s exact_dmg matches 1.. store result storage anything:macro dmg float 1 run scoreboard players get @s exact_dmg
execute if score @s exact_dmg matches 1.. positioned ^ ^ ^2 as @e[distance=..3,type=!player,limit=1,sort=nearest] run function anything:density_apply with storage anything:macro

execute if score @s exact_dmg matches 1.. at @s run playsound minecraft:item.mace.smash_ground_heavy player @a ~ ~ ~ 1 1
execute if score @s exact_dmg matches 1.. run effect give @s minecraft:slow_falling 1 0 true
