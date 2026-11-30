scoreboard players remove #stack_cnt item_lvl 1
execute store result entity @s Item.count int 1 run scoreboard players get #stack_cnt item_lvl

execute at @s run summon minecraft:item ~ ~ ~ {Item:{id:"minecraft:stone",count:1},Tags:["anvil_single"],PickupDelay:10s}
data modify entity @e[type=item,tag=anvil_single,limit=1] Item set from entity @s Item
data modify entity @e[type=item,tag=anvil_single,limit=1] Item.count set value 1

execute as @e[type=item,tag=anvil_single,limit=1] run function anything:anvil_combine
tag @e[type=item,tag=anvil_single] remove anvil_single
