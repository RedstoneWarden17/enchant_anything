tag @s add chan_pearl_init
tag @s add chan_pearl

scoreboard players add #next_id pearl_id 1
scoreboard players operation @s pearl_id = #next_id pearl_id

summon minecraft:marker ~ ~ ~ {Tags:["pearl_origin","new_origin"]}
scoreboard players operation @e[type=marker,tag=new_origin,limit=1] pearl_id = @s pearl_id
tag @e[type=marker,tag=new_origin] remove new_origin
