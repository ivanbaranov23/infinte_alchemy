import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.item.WeightedItemStack;

recipes.addShaped("ia_pot_seeds", <contenttweaker:potential_seeds> * 3, [
    [<contenttweaker:burn_powder> | <tconstruct:firewood:1>, <contenttweaker:entangled_particles>, <contenttweaker:burn_powder> | <tconstruct:firewood:1>],
    [<twilightforest:liveroot>, <mowziesmobs:foliaath_seed>, <twilightforest:liveroot>],
    [<contenttweaker:burn_powder> | <tconstruct:firewood:1>, <contenttweaker:entangled_particles>, <contenttweaker:burn_powder> | <tconstruct:firewood:1>]
]);
<contenttweaker:potential_seeds>.addTooltip("Too potential to use");

mods.enderio.AlloySmelter.addRecipe(<contenttweaker:base_seeds> * 4, [
    <contenttweaker:potential_seeds> * 2,
    <actuallyadditions:item_crystal_empowered:5> * 64,
    <twilightforest:block_storage:2> * 32
], 100 * 1000);
mods.enderio.AlloySmelter.addRecipe(<contenttweaker:base_seeds> * 6, [
    <contenttweaker:potential_seeds> * 2,
    <actuallyadditions:item_crystal_empowered:5> * 64,
    <extendedcrafting:singularity_custom:11>
], 100 * 1000);


mods.aether_legacy.Enchanter.registerEnchantment(<contenttweaker:base_seeds>, <mysticalagriculture:crafting:16>, 20 * 60 * 1);
<mysticalagriculture:crafting:16>.addTooltip("1 minute in the altar");

{
    recipes.addShaped("ia_craftseed1", <mysticalagriculture:crafting:17>, [
        [<contenttweaker:steelwood_ingot>, <mysticalagriculture:crafting:33>, <contenttweaker:steelwood_ingot>],
        [<mysticalagriculture:crafting:33>, <mysticalagriculture:crafting:16>, <mysticalagriculture:crafting:33>],
        [<contenttweaker:steelwood_ingot>, <mysticalagriculture:crafting:33>, <contenttweaker:steelwood_ingot>]
    ]);
    recipes.addShaped("ia_craftseed2", <mysticalagriculture:crafting:18>, [
        [<contenttweaker:titanworm_steel_ingot>, <mysticalagriculture:crafting:34>, <contenttweaker:titanworm_steel_ingot>],
        [<mysticalagriculture:crafting:34>, <mysticalagriculture:crafting:17>, <mysticalagriculture:crafting:34>],
        [<contenttweaker:titanworm_steel_ingot>, <mysticalagriculture:crafting:34>, <contenttweaker:titanworm_steel_ingot>]
    ]);
    recipes.addShaped("ia_craftseed3", <mysticalagriculture:crafting:19>, [
        [<contenttweaker:boarsteel_block> | <moretcon:ingotatronium>, <mysticalagriculture:crafting:35>, <contenttweaker:boarsteel_block> | <moretcon:ingotatronium>],
        [<mysticalagriculture:crafting:35>, <mysticalagriculture:crafting:18>, <mysticalagriculture:crafting:35>],
        [<contenttweaker:boarsteel_block> | <moretcon:ingotatronium>, <mysticalagriculture:crafting:35>, <contenttweaker:boarsteel_block> | <moretcon:ingotatronium>]
    ]);
    recipes.addShaped("ia_craftseed4", <mysticalagriculture:crafting:20>, [
        [<mysticalagriculture:crafting:36>, <mysticalagriculture:crafting:36>, <mysticalagriculture:crafting:36>],
        [<mysticalagriculture:crafting:36>, <mysticalagriculture:crafting:19>, <mysticalagriculture:crafting:36>],
        [<mysticalagriculture:crafting:36>, <mysticalagriculture:crafting:36>, <mysticalagriculture:crafting:36>]
    ]);
    recipes.addShaped("ia_craftseed5", <mysticalagriculture:crafting:21>, [
        [<mysticalagriculture:crafting:37>, <mysticalagriculture:crafting:37>, <mysticalagriculture:crafting:37>],
        [<mysticalagriculture:crafting:37>, <mysticalagriculture:crafting:20>, <mysticalagriculture:crafting:37>],
        [<mysticalagriculture:crafting:37>, <mysticalagriculture:crafting:37>, <mysticalagriculture:crafting:37>]
    ]);

    recipes.remove(<mysticalagradditions:insanium:1>);
    mods.extendedcrafting.TableCrafting.addShaped(0, <mysticalagradditions:insanium:1>, [
        [<contenttweaker:reagent_ma>, <mysticalagradditions:insanium>, <mysticalagradditions:insanium>, <mysticalagradditions:insanium>, <contenttweaker:reagent_ma>], 
        [<mysticalagradditions:insanium>, <mysticalagradditions:storage:1>, <contenttweaker:ma_essence1>, <mysticalagradditions:storage:1>, <mysticalagradditions:insanium>], 
        [<mysticalagradditions:insanium>, <contenttweaker:ma_essence1>, <mysticalagriculture:crafting:21>, <contenttweaker:ma_essence1>, <mysticalagradditions:insanium>], 
        [<mysticalagradditions:insanium>, <mysticalagradditions:storage:1>, <contenttweaker:ma_essence1>, <mysticalagradditions:storage:1>, <mysticalagradditions:insanium>], 
        [<contenttweaker:reagent_ma>, <mysticalagradditions:insanium>, <mysticalagradditions:insanium>, <mysticalagradditions:insanium>, <contenttweaker:reagent_ma>]
    ]);
}

var tier_seed as IItemStack[int] = {
    1: <mysticalagriculture:crafting:17>,
    2: <mysticalagriculture:crafting:18>,
    3: <mysticalagriculture:crafting:19>,
    4: <mysticalagriculture:crafting:20>,
    5: <mysticalagriculture:crafting:21>,
    6: <mysticalagradditions:insanium:1>
};
var tier_power as int[int] = {
    0: 10000,
    1: 100000,
    2: 1000000,
    3: 10000000,
    4: 100000000,
    5: 1000000000,
    6: 10000000000
};
var tier_fluid as ILiquidStack[][int] = {
    0: [],
    1: [<liquid:dirt> * 1000],
    2: [<liquid:dirt> * 2000],
    3: [<liquid:dirt> * 4000],
    4: [<liquid:dirt> * 12000],
    5: [<liquid:dirt> * 32000],
    6: [<liquid:dirt> * 128000],
    7: []
};
var seed_items as IItemStack[][IItemStack][int] = {
    1: {
        <mysticalagriculture:stone_seeds>: [<extendedcrafting:singularity_custom:2> * 4],
        <mysticalagriculture:dirt_seeds>: [
            <biomesoplenty:dirt> * 64,
            <biomesoplenty:dirt:1> * 64,
            <biomesoplenty:dirt:2> * 64,
            <minecraft:dirt:1> * 64
        ],

        <mysticalagriculture:nature_seeds>: [
            <mysticalagriculture:crafting:6>, 
            <harvestcraft:aridgarden> * 4, <harvestcraft:frostgarden> * 4, <harvestcraft:shadedgarden> * 4, <harvestcraft:soggygarden> * 4, <harvestcraft:tropicalgarden> * 4, <harvestcraft:windygarden> * 4
        ],
        <mysticalagriculture:wood_seeds>: [
            <mysticalagriculture:nature_essence> * 64,
            <extendedcrafting:singularity_custom:100> * 4,
            <integrateddynamics:menril_log> * 64,
            <twilightforest:ironwood_ingot> * 64
        ],

        <mysticalagriculture:water_seeds>: [
            <cookingforblockheads:sink> * 4, <extrautils2:passivegenerator:3> * 4, <mekanism:machineblock:12> * 4
        ],
        <mysticalagriculture:ice_seeds>: [
            <mysticalagriculture:water_essence> * 64, 
            <thermalexpansion:machine:14>,
            <extendedcrafting:singularity_custom:14>
        ],
        <mysticalagriculture:fire_seeds>: [
            <mysticalagriculture:water_essence> * 64, <contenttweaker:inversion_dust> * 4, <projectred-expansion:machine2:4> * 16,
            <tconstruct:firewood:1> * 16, <twilightforest:fiery_blood> * 16, <extrautils2:passivegenerator:5> * 4
        ],
        <mysticalagriculture:nether_seeds>: [
            <mysticalagriculture:crafting:8>,
            <extrautils2:compressednetherrack:3>, <extendedcrafting:singularity_custom:25>, <extendedcrafting:singularity:4>, <biomesoplenty:flesh> * 256
        ],

        <mysticalagriculture:menril_seeds>: [
            <mysticalagriculture:nature_essence> * 64,
            <contenttweaker:menril_steel_ingot> * 256,
            <integrateddynamics:crystalized_menril_block> * 256
        ],

        <mysticalagriculture:limestone_seeds>: [
            <mysticalagriculture:stone_essence> * 64,
            <atum:limestone> * 256,
            <quark:limestone> * 256,
            <chisel:limestone2:7> * 256,
            <contenttweaker:relic_ingot> * 64
        ],

        <mysticalagriculture:fertilizer_seeds>: [
            <industrialforegoing:fertilizer> * 64,
            <xreliquary:mob_ingredient:9> * 64,
            <botania:fertilizer> * 64,
            <mysticalagriculture:nature_essence> * 64
        ]
    },
    2: {
        <mysticalagriculture:iron_seeds>: [<extendedcrafting:singularity:1> * 4],
        <mysticalagriculture:copper_seeds>: [<extendedcrafting:singularity:17> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:tin_seeds>: [<extendedcrafting:singularity:18> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:nickel_seeds>: [<extendedcrafting:singularity:25> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:aluminum_seeds>: [<extendedcrafting:singularity:16> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:zinc_seeds>: [<extendedcrafting:singularity:20> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:cobalt_seeds>: [<extendedcrafting:singularity:65> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:ardite_seeds>: [<extendedcrafting:singularity:64> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:antimony_seeds>: [<extendedcrafting:singularity_custom:73> * 4, <mysticalagriculture:iron_essence> * 64],

        <mysticalagriculture:karmesine_seeds>: [<extendedcrafting:singularity_custom:84> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:ovium_seeds>: [<extendedcrafting:singularity_custom:85> * 4, <mysticalagriculture:iron_essence> * 64],
        <mysticalagriculture:jauxum_seeds>: [<extendedcrafting:singularity_custom:86> * 4, <mysticalagriculture:iron_essence> * 64],

        <mysticalagriculture:saltpeter_seeds>: [<thermalfoundation:material:772> * 256, <thermalfoundation:material:1026> * 256],
        <mysticalagriculture:silicon_seeds>: [<appliedenergistics2:material:5> * 256, <projectred-core:resource_item:301> * 64, <mysticalagriculture:saltpeter_essence> * 64],
        <mysticalagriculture:sulfur_seeds>: [<thermalfoundation:material:771> * 256, <contenttweaker:cool_sulfur> * 64, <mysticalagriculture:saltpeter_essence> * 64],

        <mysticalagriculture:coal_seeds>: [<extendedcrafting:singularity> * 4],
        <mysticalagriculture:nether_quartz_seeds>: [<extendedcrafting:singularity_custom:25> * 4, <mysticalagriculture:coal_essence> * 64, <mysticalagriculture:nether_essence> * 64],
        <mysticalagriculture:certus_quartz_seeds>: [<extendedcrafting:singularity_custom:26> * 4, <mysticalagriculture:coal_essence> * 64],
        <mysticalagriculture:lapis_lazuli_seeds>: [<extendedcrafting:singularity:2> * 4, <mysticalagriculture:coal_essence> * 64],
        <mysticalagriculture:jade_seeds>: [<extendedcrafting:singularity_custom:6> * 4, <mysticalagriculture:coal_essence> * 64],

        <mysticalagriculture:redstone_seeds>: [<extendedcrafting:singularity:3> * 4, <mysticalagriculture:saltpeter_essence> * 64],
        <mysticalagriculture:electrotine_seeds>: [<extendedcrafting:singularity_custom:28> * 4, <mysticalagriculture:redstone_essence> * 64],
        <mysticalagriculture:glowstone_seeds>: [<extendedcrafting:singularity:4> * 4, <mysticalagriculture:redstone_essence> * 64],
        <mysticalagriculture:grains_of_infinity_seeds>: [<enderio:item_material:20> * 256, <mysticalagriculture:redstone_essence> * 64]
    },
    3: {
        <mysticalagriculture:gold_seeds>: [<extendedcrafting:singularity:5> * 4],
        <mysticalagriculture:osmium_seeds>: [<extendedcrafting:singularity_custom:5> * 4],

        <mysticalagriculture:osram_seeds>: [<extendedcrafting:singularity_custom:112> * 4]
    },
    4: {
        <mysticalagriculture:neodymium_seeds>: [<contenttweaker:neodymium_singularity> * 4],

        <mysticalagriculture:palladium_seeds>: [<extendedcrafting:singularity_custom:30> * 4]
    }
};

{//0
    recipes.addShaped("ia_slimy_bone_seeds", <mysticalagriculture:slimy_bone_seeds> * 4, [
        [<contenttweaker:lich_bone>, <mod_lavacow:silky_sludge>], 
        [<mod_lavacow:intestine>, <minecraft:wheat_seeds>]
    ]);
    mods.immersiveengineering.AlloySmelter.addRecipe(
        <mysticalagriculture:slimy_bone_seeds>, 
        <mod_lavacow:intestine> * 64,
        <contenttweaker:quest_coin>,
        4000
    );
    mods.thermalexpansion.InductionSmelter.addRecipe(
        <mysticalagriculture:slimy_bone_seeds>, 
        <mod_lavacow:intestine> * 64,
        <contenttweaker:quest_coin>,
        40000
    );


    recipes.addShaped("nature_cluster", <mysticalagriculture:crafting:6>, [
        [<botania:cocoon>, <harvestcraft:cookedtofaconitem>], 
        [<contenttweaker:cacti_foci>, <additionalcompression:cropsugarcane_compressed:2>]
    ]);
}
{//1
    mods.thermalexpansion.Transposer.addFillRecipe(
        <mysticalagriculture:dye_seeds>, <mysticalagriculture:crafting:17>, <liquid:rainbow> * 1000, 2000
    );
    recipes.addShapeless("ia_early_dye_seeds", <mysticalagriculture:dye_seeds> * 4, [
        <contenttweaker:quest_coin>, <mysticalagriculture:bilim_seeds>, <ore:dye>, <ore:dye>
    ]);
}

for tier in seed_items{
    for seed,ing in seed_items[tier]{
        var rec = mods.modularmachinery.RecipeBuilder.newBuilder("myst_agri_" ~ tier ~ "_" ~ seed.name, "plant_station", 10 * 20);
        rec.addEnergyPerTickInput(tier_power[tier]);

        rec.addItemOutput(seed);
        

        rec.addItemInput(tier_seed[tier]);
        for i in ing{
            rec.addItemInput(i);
        }
        
        for fl in tier_fluid[tier]
            rec.addFluidInput(fl);

        rec.build();
    }
}
