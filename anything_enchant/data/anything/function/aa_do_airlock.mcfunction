# Fill the 11x11x11 area with invisible, non-waterloggable Structure Voids so water NEVER flows back in!
fill ~-5 ~-5 ~-5 ~5 ~5 ~5 minecraft:structure_void replace minecraft:water
fill ~-5 ~-5 ~-5 ~5 ~5 ~5 minecraft:structure_void replace minecraft:kelp
fill ~-5 ~-5 ~-5 ~5 ~5 ~-5 minecraft:structure_void replace minecraft:kelp_plant
fill ~-5 ~-5 ~-5 ~5 ~5 ~-5 minecraft:structure_void replace minecraft:seagrass
fill ~-5 ~-5 ~-5 ~5 ~5 ~-5 minecraft:structure_void replace minecraft:tall_seagrass

# Put an invisible Light block in the dry center (cannot be waterlogged since it's surrounded by structure_voids!)
setblock ~ ~ ~ minecraft:light[level=15]
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.5
