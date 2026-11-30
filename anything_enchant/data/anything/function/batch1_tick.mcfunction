# Keep the already-created air pockets dry while their marker chunks are loaded.
execute as @e[type=minecraft:marker,tag=aa_air_pocket] at @s run function anything:aa_air_pocket_tick

execute as @a at @s run function anything:aa_player_tick
execute as @e[type=arrow] at @s run function anything:aa_arrow_tick
execute as @e[type=fishing_bobber] at @s run function anything:aa_bobber_tick

execute as @a at @s run function anything:boa_player_tick
execute as @a at @s run function anything:breach_player_tick
