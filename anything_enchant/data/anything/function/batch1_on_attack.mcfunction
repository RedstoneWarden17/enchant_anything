advancement revoke @s only anything:batch1_combat

# 1. Aqua Affinity Hydro-Blade (+3 water bonus damage when attacker is in water or rain)
execute if data entity @s SelectedItem.components."minecraft:enchantments"."minecraft:aqua_affinity" if predicate anything:in_water_or_rain positioned ^ ^ ^2 as @e[distance=..3,type=!player,limit=1,sort=nearest] run damage @s 3 minecraft:drown by @p

# 2. Breach Shield-Breaker (any non-armor item, melee or ranged -> disables target's shield!)
execute if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantment:"minecraft:breach"}]] unless items entity @s weapon.mainhand #anything:all_armor positioned ^ ^ ^2 as @e[distance=..4,limit=1,sort=nearest] run function anything:breach_disable_shield
