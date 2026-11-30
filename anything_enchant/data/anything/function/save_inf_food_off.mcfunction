tag @s add had_inf_food_off
data modify storage anything:inv off set from entity @s Inventory[{Slot:-106b}]
data modify storage anything:inv off.count set value 1
