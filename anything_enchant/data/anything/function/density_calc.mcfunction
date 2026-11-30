advancement revoke @s only anything:density_hit
execute if score @s fall_dist matches 150.. unless items entity @s weapon.mainhand minecraft:mace if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantment:"minecraft:density"}]] run function anything:density_prep
