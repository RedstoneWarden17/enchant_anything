# 1. On the arrow's first tick, give it a 1.2x speed boost if fired from an Aqua Affinity bow/crossbow
execute if data entity @s weapon.components."minecraft:enchantments"."minecraft:aqua_affinity" unless entity @s[tag=aa_arrow_init] run function anything:aa_arrow_save

# 2. While inside water, disable gravity so it flies straight without sinking
execute if entity @s[tag=aa_arrow_init] if block ~ ~ ~ minecraft:water run data modify entity @s NoGravity set value 1b

# 3. Once it exits water (or is fired on land), restore normal gravity
execute if entity @s[tag=aa_arrow_init] unless block ~ ~ ~ minecraft:water run data modify entity @s NoGravity set value 0b
