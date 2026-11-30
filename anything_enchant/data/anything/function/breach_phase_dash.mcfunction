scoreboard players set @s breach_dash_cd 60
particle minecraft:sonic_boom ~ ~1 ~ 0 0 0 0 1
playsound minecraft:entity.enderman.teleport player @a ~ ~ ~ 1 1.3
execute as @e[distance=..4,type=!player,type=!item] run damage @s 3 minecraft:magic by @p
tp @s ^ ^0.2 ^4
