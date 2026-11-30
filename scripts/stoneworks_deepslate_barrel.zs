import mods.modularmachinery.RecipeBuilder;

import crafttweaker.item.IItemStack;
import crafttweaker.item.WeightedItemStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.liquid.ILiquidStack;

function addBarrelRecipe(out as IItemStack, cat as IItemStack, iin as WeightedItemStack[], fin as ILiquidStack[], time_tick as int, energy as int){
    var rec = RecipeBuilder.newBuilder(out.name, "deepslate_barrel", time_tick);
    if (energy != 0) {rec.addEnergyPerTickInput(energy);}

    rec.addItemOutput(out);
    
    if (cat){
        rec.addItemInput(cat);
        rec.setChance(0.0);
    }

    for i in iin{
        rec.addItemInput(i.stack);
		rec.setChance(i.chance);
    }
    for ffin in fin{
        rec.addFluidInput(ffin);
    }
    rec.build();
}

addBarrelRecipe(<minecraft:cobblestone> * 16, <minecraft:cobblestone>, [], [<liquid:lava> * 250, <liquid:water> * 250], 10, 0);
addBarrelRecipe(<minecraft:stone> * 16, <minecraft:stone>, [], [<liquid:lava> * 250, <liquid:water> * 250], 10, 0);
addBarrelRecipe(<minecraft:obsidian> * 16, <minecraft:obsidian>, [], [<liquid:lava> * 250, <liquid:water> * 250], 10, 0);

addBarrelRecipe(<minecraft:purpur_block> * 16, null, [<minecraft:chorus_fruit_popped> * 4], [<liquid:andesite> * 250], 10, 0);

addBarrelRecipe(<minecraft:clay> * 8, null, [<exnihilocreatio:block_dust> * 4], [<liquid:water> * 1000], 10, 0);
addBarrelRecipe(<appliedenergistics2:sky_stone_block> * 4, null, [<appliedenergistics2:material:45> * 3], [<liquid:lava> * 1000], 10, 0);

addBarrelRecipe(<caves_n_cliffs:cobbled_deepslate> * 16, null, [<quark:slate>, <minecraft:cobblestone>], [], 10, 0);
addBarrelRecipe(<caves_n_cliffs:dripstone_block> * 16, null, [<minecraft:hardened_clay>, <chisel:waterstone>], [], 10, 0);
addBarrelRecipe(<caves_n_cliffs:calcite> * 16, <caves_n_cliffs:calcite>, [<prodigytech:ash>], [<liquid:andesite> * 250], 10, 0);

addBarrelRecipe(<quark:marble> * 16, <quark:marble>, [<prodigytech:ash>], [<liquid:andesite> * 250], 10, 0);
addBarrelRecipe(<quark:limestone> * 16, <quark:limestone>, [<prodigytech:ash>], [<liquid:andesite> * 250], 10, 0);
addBarrelRecipe(<quark:jasper> * 16, null, [<minecraft:hardened_clay>], [<liquid:clay> * 144], 10, 0);
addBarrelRecipe(<quark:slate> * 16, <quark:slate>, [<prodigytech:ash>], [<liquid:andesite> * 250], 10, 0);

addBarrelRecipe(<quark:biome_cobblestone> * 16, null, [<tconstruct:seared:1>, <thermalfoundation:material:771>], [<liquid:andesite> * 250], 10, 0);
addBarrelRecipe(<quark:biome_cobblestone:1> * 16, null, [<tconstruct:seared:1>, <mod_lavacow:shattered_ice>], [<liquid:andesite> * 250], 10, 0);


addBarrelRecipe(<quark:elder_prismarine> * 16, <quark:elder_prismarine>, [<contenttweaker:prismatic_clay>], [], 10, 0);
addBarrelRecipe(<quark:gravisand> * 16, <quark:gravisand>, [<minecraft:sand>], [<liquid:ender> * 250], 10, 0);

addBarrelRecipe(<contenttweaker:iron_sand> * 8, null, [<minecraft:sand> * 4], [<liquid:rot> * 1000], 10, 0);
addBarrelRecipe(<contenttweaker:gold_sand> * 8, null, [<contenttweaker:dried_gravel> * 4], [<liquid:andesite> * 1000], 10, 0);

addBarrelRecipe(<contenttweaker:burned_slimedirt> * 16, <contenttweaker:burned_slimedirt>, [], [<liquid:lava> * 250, <liquid:blueslime> * 250], 10, 0);

{
    var rec = RecipeBuilder.newBuilder("rot", "deepslate_barrel", 10);

    rec.addOutput(<liquid:rot> * 1000);
    
    rec.addItemInput(<biomesoplenty:flesh>);
    rec.setChance(0.0);

    rec.addFluidInput( <liquid:water> * 1000);
    
    rec.build();
}
{
    var rec = RecipeBuilder.newBuilder("witchwater", "deepslate_barrel", 10);

    rec.addOutput(<liquid:witchwater> * 1000);
    
    rec.addItemInput(<minecraft:mycelium>);
    rec.setChance(0.0);

    rec.addFluidInput( <liquid:water> * 1000);
    
    rec.build();
}
{
    var rec = RecipeBuilder.newBuilder("rot", "deepslate_barrel", 10);

    rec.addOutput(<liquid:rot> * 1000);
    
    rec.addItemInput(<biomesoplenty:flesh>);
    rec.setChance(0.0);

    rec.addFluidInput( <liquid:water> * 1000);
    
    rec.build();
}














for ore,sing in {
    <minecraft:gold_ore>: <extendedcrafting:singularity:5>,
    <minecraft:iron_ore>: <extendedcrafting:singularity:1>,
    <minecraft:coal_ore>: <extendedcrafting:singularity>,
    <minecraft:lapis_ore>: <extendedcrafting:singularity:2>,
    <minecraft:diamond_ore>: <extendedcrafting:singularity:6>,
    <minecraft:redstone_ore>: <extendedcrafting:singularity:3>,
    <minecraft:emerald_ore>: <extendedcrafting:singularity:7>,
    <mysticalworld:quartz_ore>: <extendedcrafting:singularity_custom:25>,
    <appliedenergistics2:quartz_ore>: <extendedcrafting:singularity_custom:26>,
    <actuallyadditions:block_misc:3>: <extendedcrafting:singularity_custom:27>,
    <astralsorcery:blockcustomsandore>: <extendedcrafting:singularity_custom:55>,
    <betternether:cincinnasite_ore>: <extendedcrafting:singularity_custom:7>,
    <contenttweaker:zinc_ore>: <extendedcrafting:singularity:20>,
    <contenttweaker:electrotine_ore>: <extendedcrafting:singularity_custom:28>,
    <contenttweaker:titanium_ore>: <extendedcrafting:singularity:31>,
    <contenttweaker:tungsten_ore>: <extendedcrafting:singularity:30>,
    <draconicevolution:draconium_ore>: <extendedcrafting:singularity_custom:31>,
    <netherendingores:ore_other_1:4>: <extendedcrafting:singularity:65>,
    <netherendingores:ore_other_1:2>: <extendedcrafting:singularity:64>,
    <mysticalworld:amethyst_ore>: <extendedcrafting:singularity_custom:37>,
    <contenttweaker:bismuth_ore>: <extendedcrafting:singularity_custom:106>,
    <contenttweaker:rhodium_ore>: <extendedcrafting:singularity_custom:103>,
    <moretcon:oreerythynite>: <extendedcrafting:singularity_custom:81>,
    <moretcon:oreetherstone>: <extendedcrafting:singularity_custom:82>,
    <moretcon:oreelectarite>: <extendedcrafting:singularity_custom:83>,
    <bigreactors:oreyellorite>: <extendedcrafting:singularity_custom:17>,
    <immersiveengineering:ore:5>: <extendedcrafting:singularity:32>,
    <mekanism:oreblock>: <extendedcrafting:singularity_custom:5>,
    <moretcon:orevoidspar>: <extendedcrafting:singularity_custom:77>,
    <moretcon:oreenderal>: <extendedcrafting:singularity_custom:78>,
    <moretcon:oregarstone>: <extendedcrafting:singularity_custom:76>,
    <moretcon:oregravitonium>: <extendedcrafting:singularity_custom:99>,
    <moretcon:orebloodstone>: <extendedcrafting:singularity_custom:79>,
    <moretcon:oreechostone>: <extendedcrafting:singularity_custom:80>,
    <contenttweaker:gallium_ore>: <extendedcrafting:singularity_custom:63>,
    <contenttweaker:chrome_ore>: <extendedcrafting:singularity:33>,
    <contenttweaker:neodymium_ore>: <contenttweaker:neodymium_singularity>,
    <contenttweaker:caelumite_ore>: <extendedcrafting:singularity_custom:98>,
    <quark:biotite_ore>: <extendedcrafting:singularity_custom:29>,
    <thermalfoundation:ore>: <extendedcrafting:singularity:17>,
    <thermalfoundation:ore:1>: <extendedcrafting:singularity:18>,
    <thermalfoundation:ore:2>: <extendedcrafting:singularity:22>,
    <thermalfoundation:ore:3>: <extendedcrafting:singularity:23>,
    <thermalfoundation:ore:4>: <extendedcrafting:singularity:16>,
    <thermalfoundation:ore:5>: <extendedcrafting:singularity:25>,
    <thermalfoundation:ore:6>: <extendedcrafting:singularity:34>,
    <thermalfoundation:ore:7>: <extendedcrafting:singularity:35>,
    <thermalfoundation:ore:8>: <extendedcrafting:singularity:29>,
    <taiga:karmesine_ore>: <extendedcrafting:singularity_custom:84>,
    <taiga:ovium_ore>: <extendedcrafting:singularity_custom:85>,
    <taiga:jauxum_ore>: <extendedcrafting:singularity_custom:86>,
    <taiga:palladium_ore>: <extendedcrafting:singularity_custom:30>,
    <taiga:eezo_ore>: <extendedcrafting:singularity_custom:34>,
    <atum:relic_ore>: <extendedcrafting:singularity_custom:32>,
    <netherendingores:ore_other_1:6>: <extendedcrafting:singularity_custom:36>,
    <erebus:ore_jade>: <extendedcrafting:singularity_custom:6>,

    <contenttweaker:germanium_ore>: <extendedcrafting:singularity_custom:102>,
    <contenttweaker:arsenic_ore>: <extendedcrafting:singularity_custom:111>,
    <contenttweaker:molybdenum_ore>: <extendedcrafting:singularity_custom:74>,
    <contenttweaker:tantalite_ore>: <extendedcrafting:singularity_custom:75>,

    <taiga:osram_ore>: <extendedcrafting:singularity_custom:112>
} as IItemStack[IItemStack] {
    var rec = RecipeBuilder.newBuilder(sing.name ~ "_" ~ ore.name, "deepslate_barrel", 20 * 5);
    rec.addEnergyPerTickInput(10 * 1000);

    rec.addItemOutput(ore * 64);
    rec.addItemOutput(<contenttweaker:singularity_dust>);
    rec.setChance(0.5);
    
    rec.addItemInput(sing);
	rec.addInput(<contenttweaker:burn_powder> * 4);
	rec.addInput(<contenttweaker:research_ores>);
	rec.setChance(0.0);
	rec.addInput(<gas:explosion_stone_glue> * 1000);
    
    rec.build();
}