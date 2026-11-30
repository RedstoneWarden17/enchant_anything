# 1. Tag the attacker so they are 100% excluded from damage & fire
tag @s add chan_owner

# 2. Thunder sound at the attacker's location
playsound minecraft:entity.lightning_bolt.thunder master @a ~ ~ ~ 2 1.0
playsound minecraft:entity.lightning_bolt.impact master @a ~ ~ ~ 1 1.0

# 3. Summon 16 vertical particle lightning bolts at 3 blocks around the attacker
execute rotated 0 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 22.5 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 45 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 67.5 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 90 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 112.5 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 135 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 157.5 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 180 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 202.5 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 225 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 247.5 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 270 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 292.5 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 315 0 positioned ^ ^ ^3 run function anything:draw_bolt
execute rotated 337.5 0 positioned ^ ^ ^3 run function anything:draw_bolt

# 4. Deal 5.0 lightning damage (credited to attacker) + ignite every enemy within 3 blocks (excluding attacker!)
execute as @e[distance=..3,tag=!chan_owner,type=!minecraft:item,type=!minecraft:experience_orb,type=!minecraft:arrow] run damage @s 5 minecraft:lightning_bolt by @p[tag=chan_owner]
execute as @e[distance=..3,tag=!chan_owner,type=!minecraft:item,type=!minecraft:experience_orb,type=!minecraft:arrow] run data modify entity @s Fire set value 100s

# 5. Clean up attacker tag
tag @s remove chan_owner
