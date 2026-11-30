particle minecraft:explosion_emitter ~ ~ ~ 0 0 0 1 1
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 2 1

gamerule show_death_messages false
scoreboard players reset @a dup_victim

gamerule show_death_messages false
execute as @e[distance=..6,type=!item] run damage @s 45 anything:duplicate_enchant
gamerule show_death_messages true
execute as @a[scores={dup_victim=1..}] run tellraw @a ["",{"selector":"@s"},{"text":" didn't realise an enchantment was already taken"}]
scoreboard players reset @a dup_victim
gamerule show_death_messages true

kill @s
