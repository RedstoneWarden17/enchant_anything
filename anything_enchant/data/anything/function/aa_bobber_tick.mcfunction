# Fishing Rod with Aqua Affinity: pulls hooked entities/items straight to thrower & speeds up bites
execute if entity @p[distance=..32] if items entity @p weapon.* minecraft:fishing_rod[minecraft:enchantments~[{enchantment:"minecraft:aqua_affinity"}]] run function anything:aa_bobber_boost
