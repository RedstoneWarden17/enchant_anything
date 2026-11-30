# ================= MAINHAND =================
scoreboard players set @s prot_lvl 0
execute if data entity @s SelectedItem.components."minecraft:enchantments"."minecraft:fire_protection" unless data entity @s SelectedItem.components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:fire_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s weapon.mainhand anything:fp_1
execute if score @s prot_lvl matches 2 run item modify entity @s weapon.mainhand anything:fp_2
execute if score @s prot_lvl matches 3 run item modify entity @s weapon.mainhand anything:fp_3
execute if score @s prot_lvl matches 4.. run item modify entity @s weapon.mainhand anything:fp_4

scoreboard players set @s prot_lvl 0
execute if data entity @s SelectedItem.components."minecraft:enchantments"."minecraft:blast_protection" unless data entity @s SelectedItem.components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:blast_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s weapon.mainhand anything:bp_1
execute if score @s prot_lvl matches 2.. run item modify entity @s weapon.mainhand anything:bp_2

scoreboard players set @s prot_lvl 0
execute if data entity @s SelectedItem.components."minecraft:enchantments"."minecraft:protection" unless data entity @s SelectedItem.components."minecraft:attribute_modifiers" store result score @s prot_lvl run data get entity @s SelectedItem.components."minecraft:enchantments"."minecraft:protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s weapon.mainhand anything:prot_1
execute if score @s prot_lvl matches 2 run item modify entity @s weapon.mainhand anything:prot_2
execute if score @s prot_lvl matches 3 run item modify entity @s weapon.mainhand anything:prot_3
execute if score @s prot_lvl matches 4.. run item modify entity @s weapon.mainhand anything:prot_4

# ================= OFFHAND (-106b) =================
scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:-106b}].components."minecraft:enchantments"."minecraft:fire_protection" unless data entity @s Inventory[{Slot:-106b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:-106b}].components."minecraft:enchantments"."minecraft:fire_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s weapon.offhand anything:fp_1
execute if score @s prot_lvl matches 2 run item modify entity @s weapon.offhand anything:fp_2
execute if score @s prot_lvl matches 3 run item modify entity @s weapon.offhand anything:fp_3
execute if score @s prot_lvl matches 4.. run item modify entity @s weapon.offhand anything:fp_4

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:-106b}].components."minecraft:enchantments"."minecraft:blast_protection" unless data entity @s Inventory[{Slot:-106b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:-106b}].components."minecraft:enchantments"."minecraft:blast_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s weapon.offhand anything:bp_1
execute if score @s prot_lvl matches 2.. run item modify entity @s weapon.offhand anything:bp_2

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:-106b}].components."minecraft:enchantments"."minecraft:protection" unless data entity @s Inventory[{Slot:-106b}].components."minecraft:attribute_modifiers" store result score @s prot_lvl run data get entity @s Inventory[{Slot:-106b}].components."minecraft:enchantments"."minecraft:protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s weapon.offhand anything:prot_1
execute if score @s prot_lvl matches 2 run item modify entity @s weapon.offhand anything:prot_2
execute if score @s prot_lvl matches 3 run item modify entity @s weapon.offhand anything:prot_3
execute if score @s prot_lvl matches 4.. run item modify entity @s weapon.offhand anything:prot_4

# ================= ARMOR: HEAD (103b) =================
scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:103b}].components."minecraft:enchantments"."minecraft:fire_protection" unless data entity @s Inventory[{Slot:103b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:103b}].components."minecraft:enchantments"."minecraft:fire_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.head anything:fp_1
execute if score @s prot_lvl matches 2 run item modify entity @s armor.head anything:fp_2
execute if score @s prot_lvl matches 3 run item modify entity @s armor.head anything:fp_3
execute if score @s prot_lvl matches 4.. run item modify entity @s armor.head anything:fp_4

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:103b}].components."minecraft:enchantments"."minecraft:blast_protection" unless data entity @s Inventory[{Slot:103b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:103b}].components."minecraft:enchantments"."minecraft:blast_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.head anything:bp_1
execute if score @s prot_lvl matches 2.. run item modify entity @s armor.head anything:bp_2

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:103b}].components."minecraft:enchantments"."minecraft:protection" unless data entity @s Inventory[{Slot:103b}].components."minecraft:attribute_modifiers" store result score @s prot_lvl run data get entity @s Inventory[{Slot:103b}].components."minecraft:enchantments"."minecraft:protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.head anything:prot_1
execute if score @s prot_lvl matches 2 run item modify entity @s armor.head anything:prot_2
execute if score @s prot_lvl matches 3 run item modify entity @s armor.head anything:prot_3
execute if score @s prot_lvl matches 4.. run item modify entity @s armor.head anything:prot_4

# ================= ARMOR: CHEST (102b) =================
scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:102b}].components."minecraft:enchantments"."minecraft:fire_protection" unless data entity @s Inventory[{Slot:102b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:102b}].components."minecraft:enchantments"."minecraft:fire_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.chest anything:fp_1
execute if score @s prot_lvl matches 2 run item modify entity @s armor.chest anything:fp_2
execute if score @s prot_lvl matches 3 run item modify entity @s armor.chest anything:fp_3
execute if score @s prot_lvl matches 4.. run item modify entity @s armor.chest anything:fp_4

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:102b}].components."minecraft:enchantments"."minecraft:blast_protection" unless data entity @s Inventory[{Slot:102b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:102b}].components."minecraft:enchantments"."minecraft:blast_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.chest anything:bp_1
execute if score @s prot_lvl matches 2.. run item modify entity @s armor.chest anything:bp_2

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:102b}].components."minecraft:enchantments"."minecraft:protection" unless data entity @s Inventory[{Slot:102b}].components."minecraft:attribute_modifiers" store result score @s prot_lvl run data get entity @s Inventory[{Slot:102b}].components."minecraft:enchantments"."minecraft:protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.chest anything:prot_1
execute if score @s prot_lvl matches 2 run item modify entity @s armor.chest anything:prot_2
execute if score @s prot_lvl matches 3 run item modify entity @s armor.chest anything:prot_3
execute if score @s prot_lvl matches 4.. run item modify entity @s armor.chest anything:prot_4

# ================= ARMOR: LEGS (101b) =================
scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:101b}].components."minecraft:enchantments"."minecraft:fire_protection" unless data entity @s Inventory[{Slot:101b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:101b}].components."minecraft:enchantments"."minecraft:fire_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.legs anything:fp_1
execute if score @s prot_lvl matches 2 run item modify entity @s armor.legs anything:fp_2
execute if score @s prot_lvl matches 3 run item modify entity @s armor.legs anything:fp_3
execute if score @s prot_lvl matches 4.. run item modify entity @s armor.legs anything:fp_4

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:101b}].components."minecraft:enchantments"."minecraft:blast_protection" unless data entity @s Inventory[{Slot:101b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:101b}].components."minecraft:enchantments"."minecraft:blast_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.legs anything:bp_1
execute if score @s prot_lvl matches 2.. run item modify entity @s armor.legs anything:bp_2

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:101b}].components."minecraft:enchantments"."minecraft:protection" unless data entity @s Inventory[{Slot:101b}].components."minecraft:attribute_modifiers" store result score @s prot_lvl run data get entity @s Inventory[{Slot:101b}].components."minecraft:enchantments"."minecraft:protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.legs anything:prot_1
execute if score @s prot_lvl matches 2 run item modify entity @s armor.legs anything:prot_2
execute if score @s prot_lvl matches 3 run item modify entity @s armor.legs anything:prot_3
execute if score @s prot_lvl matches 4.. run item modify entity @s armor.legs anything:prot_4

# ================= ARMOR: FEET (100b) =================
scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:fire_protection" unless data entity @s Inventory[{Slot:100b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:fire_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.feet anything:fp_1
execute if score @s prot_lvl matches 2 run item modify entity @s armor.feet anything:fp_2
execute if score @s prot_lvl matches 3 run item modify entity @s armor.feet anything:fp_3
execute if score @s prot_lvl matches 4.. run item modify entity @s armor.feet anything:fp_4

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:blast_protection" unless data entity @s Inventory[{Slot:100b}].components."minecraft:damage_resistant" store result score @s prot_lvl run data get entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:blast_protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.feet anything:bp_1
execute if score @s prot_lvl matches 2.. run item modify entity @s armor.feet anything:bp_2

scoreboard players set @s prot_lvl 0
execute if data entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:protection" unless data entity @s Inventory[{Slot:100b}].components."minecraft:attribute_modifiers" store result score @s prot_lvl run data get entity @s Inventory[{Slot:100b}].components."minecraft:enchantments"."minecraft:protection" 1
execute if score @s prot_lvl matches 1 run item modify entity @s armor.feet anything:prot_1
execute if score @s prot_lvl matches 2 run item modify entity @s armor.feet anything:prot_2
execute if score @s prot_lvl matches 3 run item modify entity @s armor.feet anything:prot_3
execute if score @s prot_lvl matches 4.. run item modify entity @s armor.feet anything:prot_4

