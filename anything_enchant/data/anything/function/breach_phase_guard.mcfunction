scoreboard players set @s breach_guard_cd 400
particle minecraft:sonic_boom ~ ~1 ~ 0 0 0 0 1
playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 1 1.4
execute as @e[distance=..5,type=!player,type=!item] at @s facing entity @p feet run tp @s ^ ^0.4 ^-3.5
