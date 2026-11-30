tag @s add active_marker
scoreboard players set #found pearl_id 0
execute as @e[type=ender_pearl,tag=chan_pearl] if score @s pearl_id = @e[type=marker,tag=active_marker,limit=1] pearl_id run scoreboard players set #found pearl_id 1
tag @s remove active_marker

execute if score #found pearl_id matches 0 run function anything:channeling_pearl_ring
execute if score #found pearl_id matches 0 run kill @s