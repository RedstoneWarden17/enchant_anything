scoreboard players set #stack_cnt item_lvl 0
execute store result score #stack_cnt item_lvl run data get entity @s Item.count 1

execute if score #stack_cnt item_lvl matches 1 run function anything:anvil_combine
execute if score #stack_cnt item_lvl matches 2.. run function anything:anvil_split_and_combine
