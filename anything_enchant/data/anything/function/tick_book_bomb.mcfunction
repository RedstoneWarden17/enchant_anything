scoreboard players remove @s bomb_timer 1

particle minecraft:enchant ~ ~ ~ 0.3 0.3 0.3 0.5 5
execute if score @s bomb_timer matches 40 run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 1.0
execute if score @s bomb_timer matches 20 run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 1.5
execute if score @s bomb_timer matches 10 run playsound minecraft:block.note_block.pling master @a ~ ~ ~ 1 2.0

execute if score @s bomb_timer matches ..0 run function anything:detonate_book_bomb
