# Cooldown ticks
execute if score @s breach_dash_cd matches 1.. run scoreboard players remove @s breach_dash_cd 1
execute if score @s breach_guard_cd matches 1.. run scoreboard players remove @s breach_guard_cd 1

# 1. Breach Helmet (#2): Anti-Crit Visor (heals back bonus crit damage when hit by a mid-air attacker)
execute if data entity @s Inventory[{Slot:103b}].components."minecraft:enchantments"."minecraft:breach" if entity @s[nbt={HurtTime:10s}] if entity @e[distance=..5,type=!item,nbt={OnGround:0b}] run effect give @s minecraft:instant_health 1 0 true

# 2. Breach Chestplate (#3): Emergency Phase-Guard (triggers ONLY on the tick HP crosses from >= 6 down to = 2 blocks
execute if data entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:breach" if score @s fall_dist matches 200.. if entity @s[nbt={OnGround:1b}] run function anything:breach_boots_slam
