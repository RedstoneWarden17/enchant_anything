scoreboard players set #book book_lvl 0
scoreboard players set #item item_lvl 0
scoreboard players set #did_upgrade book_lvl 0

$execute store result score #book book_lvl run data get storage anything:anvil book_ench."$(ench)" 1
$execute store result score #item item_lvl run data get entity @s Item.components."minecraft:enchantments"."$(ench)" 1

execute if score #book book_lvl matches 1.. if score #book book_lvl = #item item_lvl run scoreboard players set #did_upgrade book_lvl 1
execute if score #did_upgrade book_lvl matches 1 run scoreboard players add #item item_lvl 1

execute if score #book book_lvl matches 1.. if score #book book_lvl > #item item_lvl run scoreboard players set #did_upgrade book_lvl 1
execute if score #book book_lvl matches 1.. if score #book book_lvl > #item item_lvl run scoreboard players operation #item item_lvl = #book book_lvl

execute if score #did_upgrade book_lvl matches 1 run scoreboard players set #changed book_lvl 1
execute if score #did_upgrade book_lvl matches 1 store result storage anything:macro final_lvl int 1 run scoreboard players get #item item_lvl
execute if score #did_upgrade book_lvl matches 1 run function anything:anvil_write_ench with storage anything:macro
