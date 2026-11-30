execute as @e[type=item,nbt={Item:{id:"minecraft:enchanted_book"}}] at @s unless data entity @s Item.components."minecraft:custom_data".Original run function anything:check_ground_book
execute as @a at @s run function anything:check_player_books
execute as @e[type=minecraft:item_display,tag=dup_book_bomb] at @s run function anything:tick_book_bomb
