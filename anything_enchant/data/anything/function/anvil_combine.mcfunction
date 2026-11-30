data modify storage anything:anvil book_ench set from entity @e[type=item,distance=..1,limit=1,nbt={Item:{id:"minecraft:enchanted_book"}}] Item.components."minecraft:stored_enchantments"
data modify storage anything:anvil queue set from storage anything:anvil all_enchants

scoreboard players set #changed book_lvl 0
function anything:anvil_loop

execute if score #changed book_lvl matches 1.. run playsound minecraft:block.anvil.use block @a ~ ~ ~ 1 1
execute if score #changed book_lvl matches 1.. run kill @e[type=item,distance=..1,limit=1,nbt={Item:{id:"minecraft:enchanted_book"}}]
