particle minecraft:sonic_boom ~ ~0.2 ~ 0 0 0 0 1
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 0.8 1.5
execute as @e[distance=..4,type=!player,type=!item] run damage @s 4 minecraft:magic by @p
