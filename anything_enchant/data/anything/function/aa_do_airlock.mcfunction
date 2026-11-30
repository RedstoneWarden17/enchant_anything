# Keep an air pocket clear with a marker and per-tick water removal. Vanilla has no block
# that is simultaneously invisible, non-colliding, water-proof, and unbreakable in Survival.
# Merge nearby placements into the same pocket to avoid accumulating markers.
execute unless entity @e[type=minecraft:marker,tag=aa_air_pocket,distance=..5] run summon minecraft:marker ~ ~ ~ {Tags:["aa_air_pocket"]}

# Remove the placed water-displacing block that triggered the pocket.
setblock ~ ~ ~ minecraft:air

# Clear immediately; aa_air_pocket_tick repeats these fills every tick while loaded.
function anything:aa_air_pocket_tick
playsound minecraft:block.beacon.activate block @a ~ ~ ~ 1 1.5
