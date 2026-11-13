import crafttweaker.item.IItemStack;


function addSeeds(ess as IItemStack, seeds as IItemStack, energy_m as int){
    recipes.addShapeless("myst_reset_argicraft_data_" ~ seeds.name, seeds, [seeds]);

    mods.thermalexpansion.Insolator.addRecipe(
        seeds,
        seeds, <contenttweaker:fertilizer1>, 10000 * energy_m,
        ess, 100, 1000
    );
    mods.thermalexpansion.Insolator.addRecipe(
        seeds * 2,
        seeds, <contenttweaker:fertilizer2>, 10000 * energy_m,
        ess, 100, 1000
    );
    mods.thermalexpansion.Insolator.addRecipe(
        seeds * 4,
        seeds, <contenttweaker:fertilizer3>, 10000 * energy_m,
        ess, 100, 1000
    );
    mods.thermalexpansion.Insolator.addRecipe(
        seeds * 8,
        seeds, <contenttweaker:fertilizer4>, 10000 * energy_m,
        ess, 100, 1000
    );
    mods.thermalexpansion.Insolator.addRecipe(
        seeds * 16,
        seeds, <contenttweaker:fertilizer5>, 10000 * energy_m,
        ess, 100, 1000
    );
    mods.thermalexpansion.Insolator.addRecipe(
        seeds * 32,
        seeds, <contenttweaker:fertilizer6>, 20000 * energy_m,
        ess, 100, 1000
    );
    mods.thermalexpansion.Insolator.addRecipe(
        seeds * 64,
        seeds, <contenttweaker:fertilizer7>, 30000 * energy_m,
        ess, 100, 1000
    );

    
}


addSeeds(<mysticalagriculture:stone_essence>, <mysticalagriculture:stone_seeds>, 1);
addSeeds(<mysticalagriculture:dirt_essence>, <mysticalagriculture:dirt_seeds>, 1);
addSeeds(<mysticalagriculture:nature_essence>, <mysticalagriculture:nature_seeds>, 1);
addSeeds(<mysticalagriculture:wood_essence>, <mysticalagriculture:wood_seeds>, 1);
addSeeds(<mysticalagriculture:water_essence>, <mysticalagriculture:water_seeds>, 1);
addSeeds(<mysticalagriculture:ice_essence>, <mysticalagriculture:ice_seeds>, 1);
addSeeds(<mysticalagriculture:fire_essence>, <mysticalagriculture:fire_seeds>, 1);
addSeeds(<mysticalagriculture:nether_essence>, <mysticalagriculture:nether_seeds>, 1);
addSeeds(<mysticalagriculture:dye_essence>, <mysticalagriculture:dye_seeds>, 1);


addSeeds(<mysticalagriculture:menril_essence>, <mysticalagriculture:menril_seeds>, 1);

addSeeds(<mysticalagriculture:limestone_essence>, <mysticalagriculture:limestone_seeds>, 1);
addSeeds(<mysticalagriculture:sky_stone_essence>, <mysticalagriculture:sky_stone_seeds>, 1);

addSeeds(<mysticalagriculture:fertilizer_essence>, <mysticalagriculture:fertilizer_seeds>, 1);

//tier 2
addSeeds(<mysticalagriculture:iron_essence>, <mysticalagriculture:iron_seeds>, 2);
addSeeds(<mysticalagriculture:copper_essence>, <mysticalagriculture:copper_seeds>, 2);
addSeeds(<mysticalagriculture:tin_essence>, <mysticalagriculture:tin_seeds>, 2);
addSeeds(<mysticalagriculture:nickel_essence>, <mysticalagriculture:nickel_seeds>, 2);
addSeeds(<mysticalagriculture:aluminum_essence>, <mysticalagriculture:aluminum_seeds>, 2);
addSeeds(<mysticalagriculture:zinc_essence>, <mysticalagriculture:zinc_seeds>, 2);
addSeeds(<mysticalagriculture:cobalt_essence>, <mysticalagriculture:cobalt_seeds>, 2);
addSeeds(<mysticalagriculture:ardite_essence>, <mysticalagriculture:ardite_seeds>, 2);
addSeeds(<mysticalagriculture:antimony_essence>, <mysticalagriculture:antimony_seeds>, 2);

addSeeds(<mysticalagriculture:karmesine_essence>, <mysticalagriculture:karmesine_seeds>, 2);
addSeeds(<mysticalagriculture:ovium_essence>, <mysticalagriculture:ovium_seeds>, 2);
addSeeds(<mysticalagriculture:jauxum_essence>, <mysticalagriculture:jauxum_seeds>, 2);

addSeeds(<mysticalagriculture:saltpeter_essence>, <mysticalagriculture:saltpeter_seeds>, 2);
addSeeds(<mysticalagriculture:silicon_essence>, <mysticalagriculture:silicon_seeds>, 2);
addSeeds(<mysticalagriculture:sulfur_essence>, <mysticalagriculture:sulfur_seeds>, 2);

addSeeds(<mysticalagriculture:coal_essence>, <mysticalagriculture:coal_seeds>, 2);
addSeeds(<mysticalagriculture:nether_quartz_essence>, <mysticalagriculture:nether_quartz_seeds>, 2);
addSeeds(<mysticalagriculture:certus_quartz_essence>, <mysticalagriculture:certus_quartz_seeds>, 2);
addSeeds(<mysticalagriculture:lapis_lazuli_essence>, <mysticalagriculture:lapis_lazuli_seeds>, 2);
addSeeds(<mysticalagriculture:jade_essence>, <mysticalagriculture:jade_seeds>, 2);

addSeeds(<mysticalagriculture:redstone_essence>, <mysticalagriculture:redstone_seeds>, 2);
addSeeds(<mysticalagriculture:electrotine_essence>, <mysticalagriculture:electrotine_seeds>, 2);
addSeeds(<mysticalagriculture:glowstone_essence>, <mysticalagriculture:glowstone_seeds>, 2);
addSeeds(<mysticalagriculture:grains_of_infinity_essence>, <mysticalagriculture:grains_of_infinity_seeds>, 2);

//tier 3
addSeeds(<mysticalagriculture:gold_essence>, <mysticalagriculture:gold_seeds>, 3);
addSeeds(<mysticalagriculture:osmium_essence>, <mysticalagriculture:osmium_seeds>, 3);
addSeeds(<mysticalagriculture:osram_essence>, <mysticalagriculture:osram_seeds>, 3);


//tier 4

addSeeds(<mysticalagriculture:palladium_essence>, <mysticalagriculture:palladium_seeds>, 4);


addSeeds(<mysticalagriculture:terrasteel_essence>, <mysticalagriculture:terrasteel_seeds>, 5);
