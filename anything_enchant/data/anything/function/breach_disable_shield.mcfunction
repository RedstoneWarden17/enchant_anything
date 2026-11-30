# Temporarily replaces blocking shield or applies brief cooldown visual/sound
execute if items entity @s weapon.offhand minecraft:shield run playsound minecraft:item.shield.break player @a ~ ~ ~ 1 1
execute if items entity @s weapon.mainhand minecraft:shield run playsound minecraft:item.shield.break player @a ~ ~ ~ 1 1
effect give @s minecraft:weakness 2 0 true
