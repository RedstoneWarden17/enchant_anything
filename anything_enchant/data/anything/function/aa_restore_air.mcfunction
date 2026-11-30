# Restores +2 oxygen bubbles (60 air ticks; max is 300)
scoreboard players set #air aa_pieces 0
execute store result score #air aa_pieces run data get entity @s Air 1
scoreboard players add #air aa_pieces 60
execute if score #air aa_pieces matches 301.. run scoreboard players set #air aa_pieces 300
execute store result entity @s Air short 1 run scoreboard players get #air aa_pieces
