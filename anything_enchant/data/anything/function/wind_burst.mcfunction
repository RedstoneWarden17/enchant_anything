advancement revoke @s only anything:wind_burst_hit
execute if score @s fall_dist matches 150.. unless items entity @s weapon.mainhand minecraft:mace if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantment:"minecraft:wind_burst"}]] at @s run summon minecraft:wind_charge ~ ~-0.2 ~ {Motion:[0.0,-1.0,0.0]}
execute if score @s fall_dist matches 150.. unless items entity @s weapon.mainhand minecraft:mace if items entity @s weapon.mainhand *[minecraft:enchantments~[{enchantment:"minecraft:wind_burst"}]] run effect give @s minecraft:slow_falling 1 0 true
