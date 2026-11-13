import mods.modularmachinery.RecipeBuilder;
import scripts.recycler.addRecycle;

//early game
{recipes.addShaped("mm_tree_powered_compressor_controller",
		<modularmachinery:tree_powered_compressor_controller>,
		[[<contenttweaker:simple_motor>, <thermalfoundation:material:24>, <contenttweaker:simple_motor>],
		[<thermalfoundation:material:320>, <modularmachinery:blockcasing>, <thermalfoundation:material:320>],
		[<contenttweaker:simple_motor>, <minecraft:furnace>, <contenttweaker:simple_motor>],]
	);
	addRecycle(<modularmachinery:tree_powered_compressor_controller>, [
		<modularmachinery:blockcasing>, <minecraft:furnace>, 
		<minecraft:iron_ingot> * 8, <thermalfoundation:material:128> * 8, 
		<contenttweaker:simple_motor> * 4
	]);
}

//IE
{recipes.addShaped("mm_high_oven_controller", <modularmachinery:high_oven_controller>, [
		[<immersiveengineering:stone_decoration:2>, <tconstruct:smeltery_controller>, <immersiveengineering:stone_decoration:2>], 
		[<morefurnaces:furnaceblock>, <immersiveengineering:metal_decoration0:5>, <morefurnaces:furnaceblock>], 
		[<immersiveengineering:stone_decoration:2>, <tconstruct:smeltery_controller>, <immersiveengineering:stone_decoration:2>]
	]);
	addRecycle(<modularmachinery:high_oven_controller>, [
		<immersiveengineering:metal_decoration0:5>, <morefurnaces:furnaceblock> * 2, <tconstruct:smeltery_controller> * 2,
		<immersiveengineering:stone_decoration:2> * 4
	]);
}
{recipes.addShaped("mm_garden_cloche_controller", <modularmachinery:garden_cloche_controller>, [
		[<ore:plankTreatedWood>, <contenttweaker:greenhouse_lamps>, <ore:plankTreatedWood>], 
		[<botania:fertilizer>, <immersiveengineering:metal_decoration0:5>, <botania:fertilizer>], 
		[<ore:plankTreatedWood>, <extendedcrafting:singularity_custom:100>, <ore:plankTreatedWood>]
	]);
	addRecycle(<modularmachinery:garden_cloche_controller>, [
		<immersiveengineering:metal_decoration0:5>, <contenttweaker:greenhouse_lamps>, <botania:fertilizer> * 2, <extendedcrafting:singularity_custom:100>,
		<immersiveengineering:treated_wood> * 4
	]);

	recipes.addShaped("mm_garden_cloche_factory_controller", <modularmachinery:garden_cloche_factory_controller>, [
		[<modularmachinery:garden_cloche_controller>, <modularmachinery:garden_cloche_controller>, <modularmachinery:garden_cloche_controller>], 
		[<modularmachinery:garden_cloche_controller>, <contenttweaker:modular_bridge>, <modularmachinery:garden_cloche_controller>], 
		[<modularmachinery:garden_cloche_controller>, <modularmachinery:garden_cloche_controller>, <modularmachinery:garden_cloche_controller>]
	]);
	addRecycle(<modularmachinery:garden_cloche_factory_controller>, [
		<modularmachinery:garden_cloche_controller> * 8, <contenttweaker:modular_bridge>
	]);
}
{recipes.addShaped("mm_heat_engine_controller", <modularmachinery:heat_engine_controller>, [
		[<prodigytech:ferramic_block>, <prodigytech:heat_capacitor_1>, <prodigytech:ferramic_block>], 
		[<prodigytech:circuit_refined>, <extrautils2:machine>, <prodigytech:circuit_refined>], 
		[<prodigytech:ferramic_block>, <prodigytech:heat_capacitor_1>, <prodigytech:ferramic_block>]
	]);
	addRecycle(<modularmachinery:garden_cloche_controller>, [
		<extrautils2:machine>, <prodigytech:circuit_refined> * 2, <prodigytech:heat_capacitor_1> * 2, <prodigytech:ferramic_block> * 4
	]);
}
{recipes.addShaped("mm_deepslate_barrel_controller", <modularmachinery:deepslate_barrel_controller>, [
		[<caves_n_cliffs:deepslate_tiles>, <exnihilocreatio:block_barrel1>, <caves_n_cliffs:deepslate_tiles>], 
		[<projectred-core:resource_item>, <immersiveengineering:metal_decoration0:5>, <projectred-core:resource_item>], 
		[<caves_n_cliffs:deepslate_tiles>, <exnihilocreatio:block_barrel1>, <caves_n_cliffs:deepslate_tiles>]
	]);
	addRecycle(<modularmachinery:deepslate_barrel_controller>, [
		<immersiveengineering:metal_decoration0:5>, <projectred-core:resource_item> * 2, <exnihilocreatio:block_barrel1> * 2, <caves_n_cliffs:deepslate_tiles> * 4
	]);
}

//XU
recipes.addShaped("mm_research_station_controller", <modularmachinery:research_station_controller>, [
	[<ore:bookshelf>, <contenttweaker:power_core_active>, <ore:bookshelf>], 
	[<contenttweaker:power_core_active>, <extrautils2:machine>, <contenttweaker:power_core_active>], 
	[<ore:bookshelf>, <extendedcrafting:singularity_custom:1>, <ore:bookshelf>]
]);
addRecycle(<modularmachinery:research_station_controller>, [
	<extrautils2:machine>, <contenttweaker:power_core_active> * 3, <extendedcrafting:singularity_custom:1>,
	<ore:bookshelf>.firstItem * 4
]);
recipes.addShaped("mm_gp_gen_controller", <modularmachinery:gp_gen_controller>, [
	[<contenttweaker:lapis_tile>, <immersiveengineering:metal_decoration0:6>, <contenttweaker:lapis_tile>], 
	[<contenttweaker:resonating_plate>, <thermalexpansion:frame:64>, <contenttweaker:resonating_plate>], 
	[<contenttweaker:lapis_tile>, <immersiveengineering:metal_decoration0:6>, <contenttweaker:lapis_tile>]
]);
addRecycle(<modularmachinery:gp_gen_controller>, [
	<thermalexpansion:frame:64>, <contenttweaker:resonating_plate> * 2, <immersiveengineering:metal_decoration0:6> * 2, <contenttweaker:lapis_tile> * 4
]);
recipes.addShaped("fish_tank_controller", <modularmachinery:fish_tank_controller>, [
	[<minecraft:sea_lantern>, <mysticalagriculture:inferium_fishing_rod>, <minecraft:sea_lantern>], 
	[<harvestcraft:watertrap>, <thermalexpansion:frame:64>, <harvestcraft:watertrap>], 
	[<minecraft:sea_lantern>, <thermalexpansion:device:4>, <minecraft:sea_lantern>]
]);
addRecycle(<modularmachinery:fish_tank_controller>, [
	<thermalexpansion:frame:64>,<thermalexpansion:device:4>, <minecraft:sea_lantern> * 4, <harvestcraft:watertrap> * 2
]);
recipes.addShaped("fish_tank_factory_controller", <modularmachinery:fish_tank_factory_controller>, [
	[<modularmachinery:fish_tank_controller>, <modularmachinery:fish_tank_controller>, <modularmachinery:fish_tank_controller>], 
	[<modularmachinery:fish_tank_controller>, <contenttweaker:modular_bridge>, <modularmachinery:fish_tank_controller>], 
	[<modularmachinery:fish_tank_controller>, <modularmachinery:fish_tank_controller>, <modularmachinery:fish_tank_controller>]
]);
addRecycle(<modularmachinery:fish_tank_factory_controller>, [
	<modularmachinery:fish_tank_controller> * 8, <contenttweaker:modular_bridge>
]);

//TE
{
	recipes.addShaped("mm_large_sifter", <modularmachinery:large_sifter_controller>, [
		[<ore:foodNoodles>, <thermalexpansion:augment:497>, <ore:foodNoodles>], 
		[<contenttweaker:mushroomite_plate>, <excompressum:auto_heavy_sieve>, <contenttweaker:mushroomite_plate>], 
		[<ore:foodNoodles>, <thermalexpansion:augment:497>, <ore:foodNoodles>]
	]);
	addRecycle(<modularmachinery:large_sifter_controller>, [
		<excompressum:auto_heavy_sieve>,<thermalexpansion:augment:497> * 2, <contenttweaker:mushroomite_ingot> * 8
	]);

	recipes.addShaped("mm_large_sifter_factory_controller", <modularmachinery:large_sifter_factory_controller>, [
		[<modularmachinery:large_sifter_controller>, <modularmachinery:large_sifter_controller>, <modularmachinery:large_sifter_controller>], 
		[<modularmachinery:large_sifter_controller>, <contenttweaker:modular_bridge>, <modularmachinery:large_sifter_controller>], 
		[<modularmachinery:large_sifter_controller>, <modularmachinery:large_sifter_controller>, <modularmachinery:large_sifter_controller>]
	]);
	addRecycle(<modularmachinery:large_sifter_factory_controller>, [
		<modularmachinery:large_sifter_controller> * 8, <contenttweaker:modular_bridge>
	]);
}
recipes.addShaped("mm_plant_station_controller", <modularmachinery:plant_station_controller>, [
	[<betternether:cincinnasite_forged>, <erebus:planks_petrified_wood>, <betternether:cincinnasite_forged>], 
	[<contenttweaker:geb_godshard>, <thermalexpansion:frame>, <contenttweaker:geb_godshard>], 
	[<betternether:cincinnasite_forged>, <erebus:planks_petrified_wood>, <betternether:cincinnasite_forged>]
]);
addRecycle(<modularmachinery:plant_station_controller>, [
	<thermalexpansion:frame>,<erebus:planks_petrified_wood> * 2, <betternether:cincinnasite_forged> * 4, <contenttweaker:geb_godshard> * 2
]);

recipes.addShaped("bug_hill_controller", <modularmachinery:bug_hill_controller>, [
	[<erebus:materials:15>, <excompressum:auto_heavy_sieve>, <erebus:materials:15>], 
	[<twilightforest:borer_essence>, <thermalexpansion:frame>, <twilightforest:borer_essence>], 
	[<erebus:materials:15>, <thermalexpansion:device:9>, <erebus:materials:15>]
]);
addRecycle(<modularmachinery:bug_hill_controller>, [
	<thermalexpansion:frame>,<twilightforest:borer_essence> * 2, <excompressum:auto_heavy_sieve>, <thermalexpansion:device:9>, <erebus:materials:15> * 4
]);

//mek
recipes.addShaped("mm_compact_distill_controller", <modularmachinery:compact_distill_controller>, [
	[<immersiveengineering:metal_decoration0:5>, <contenttweaker:distill_sheetmetal>, <immersiveengineering:metal_decoration0:5>], 
	[<thermalexpansion:augment:129>, <mekanism:basicblock:8>, <thermalexpansion:augment:129>], 
	[<immersiveengineering:metal_decoration0:5>, <contenttweaker:distill_sheetmetal>, <immersiveengineering:metal_decoration0:5>]
]);
addRecycle(<modularmachinery:compact_distill_controller>, [
	<mekanism:basicblock:8>, <thermalexpansion:augment:129> * 2, 
	<immersiveengineering:metal_decoration0:5> * 4, <contenttweaker:distill_sheetmetal> * 2
]);


recipes.addShaped("mm_carmine_reactor_controller", <modularmachinery:carmine_reactor_controller>, [
	[<contenttweaker:carminium_ingot>, <redstonearsenal:material:96>, <contenttweaker:carminium_ingot>], 
	[<quantumflux:craftingpiece:5>, <actuallyadditions:block_misc:9>, <quantumflux:craftingpiece:5>], 
	[<contenttweaker:carminium_ingot>, <redstonearsenal:material:96>, <contenttweaker:carminium_ingot>]
]);
recipes.addShaped("mm_gas_column_controller", <modularmachinery:gas_column_controller>, [
	[<contenttweaker:osgloridium_processor>, <mekanism:gastank>.withTag({'tier': 3}), <contenttweaker:osgloridium_processor>], 
	[<mekeng:gas_interface>, <mekanism:basicblock:14>, <mekeng:gas_interface>], 
	[<contenttweaker:osgloridium_processor>, <actuallyadditions:block_misc:9>, <contenttweaker:osgloridium_processor>]
]);
recipes.addShaped("mm_tar_pit_controller", <modularmachinery:tar_pit_controller>, [
	[<contenttweaker:tungsten_plate>, <mekanism:gastank>.withTag({tier: 3}), <contenttweaker:tungsten_plate>], 
	[<openblocks:tank>.withTag({tank: {FluidName: "tar", Amount: 16000}}), <mekanism:basicblock:8>, <openblocks:tank>.withTag({tank: {FluidName: "tar", Amount: 16000}})], 
	[<contenttweaker:tungsten_plate>, <contenttweaker:arkenium_plate>, <contenttweaker:tungsten_plate>]
]);

//AA
recipes.addShaped("mm_cincinnasite_blaster_controller", <modularmachinery:cincinnasite_blaster_controller>, [
	[<actuallyadditions:item_misc:8>, <betternether:cincinnasite_forged>, <actuallyadditions:item_misc:8>], 
	[<betternether:cincinnasite_forged>, <actuallyadditions:block_misc:9>, <betternether:cincinnasite_forged>], 
	[<actuallyadditions:item_misc:8>, <betternether:cincinnasite_forge>, <actuallyadditions:item_misc:8>]
]);
recipes.addShaped("mm_explosion_compressor_controller", <modularmachinery:explosion_compressor_controller>, [
	[<ore:plateRefinedObsidian>, <bigreactors:reactorcasing>, <ore:plateRefinedObsidian>], 
	[<mekanism:obsidiantnt>, <actuallyadditions:block_misc:9>, <mekanism:obsidiantnt>], 
	[<ore:plateRefinedObsidian>, <bigreactors:reactorcasing>, <ore:plateRefinedObsidian>]
]);
recipes.addShaped("mm_biolab_controller", <modularmachinery:biolab_controller>, [
	[<mekanism:plasticblock:15>, <actuallyadditions:block_crystal_empowered:2>, <mekanism:plasticblock:15>], 
	[<contenttweaker:medical_alloy_plate>, <actuallyadditions:block_misc:9>, <contenttweaker:medical_alloy_plate>], 
	[<mekanism:plasticblock:15>, <modularmachinery:garden_cloche_controller>, <mekanism:plasticblock:15>]
]);
recipes.addShaped("mm_pworld_oregen", <modularmachinery:pworld_oregen_controller>, [
	[<contenttweaker:mitanium_block>, <extendedcrafting:singularity:26>, <contenttweaker:mitanium_block>], 
	[<extendedcrafting:singularity:24>, <actuallyadditions:block_misc:9>, <extendedcrafting:singularity:24>], 
	[<contenttweaker:mitanium_block>, <extendedcrafting:singularity:19>, <contenttweaker:mitanium_block>]
]);
recipes.addShaped("mm_worm_pit_controller", <modularmachinery:worm_pit_controller>, [
	[<contenttweaker:sandworm_chitin>, <quantumflux:craftingpiece:5>, <contenttweaker:sandworm_chitin>], 
	[<contenttweaker:enspiced_spicy_bioblend>, <actuallyadditions:block_misc:9>, <contenttweaker:enspiced_spicy_bioblend>], 
	[<contenttweaker:sandworm_chitin>, <contenttweaker:stomper>, <contenttweaker:sandworm_chitin>]
]);
recipes.addShaped("mm_ingot_caster_controller", <modularmachinery:ingot_caster_controller>, [
	[<mekanism:controlcircuit:2>, <tconstruct:cast_custom>, <mekanism:controlcircuit:2>], 
	[<moreplates:osmiridium_gear>, <actuallyadditions:block_misc:9>, <moreplates:osmiridium_gear>], 
	[<mekanism:controlcircuit:2>, <simplyjetpacks:metaitemmods:30>, <mekanism:controlcircuit:2>]
]);

{recipes.addShaped("mm_plankton_tank_controller", <modularmachinery:plankton_tank_controller>, [
		[<minecraft:prismarine:2>, <minecraft:prismarine:2>, <minecraft:prismarine:2>], 
		[<contenttweaker:biocell_plankton>, <actuallyadditions:block_misc:9>, <contenttweaker:biocell_plankton>], 
		[<minecraft:prismarine:2>, <immersiveengineering:metal_device0:5>, <minecraft:prismarine:2>]
	]);
	addRecycle(<modularmachinery:plankton_tank_controller>, [
		<actuallyadditions:block_misc:9>, <immersiveengineering:metal_device0:5>, <minecraft:prismarine:2> * 5,
		<contenttweaker:biocell_plankton> * 2
	]);
}

//MA
recipes.addShaped("mm_essence_extractor_controller", <modularmachinery:essence_extractor_controller>, [
	[<immersiveengineering:metal_device1:6>, <contenttweaker:essence_pump1>, <immersiveengineering:metal_device1:6>], 
	[<industrialforegoing:tree_fluid_extractor>, <mysticalagriculture:crafting:4>, <industrialforegoing:tree_fluid_extractor>], 
	[<immersiveengineering:metal_device1:6>, <mysticalagriculture:mystical_machine_frame>, <immersiveengineering:metal_device1:6>]
]);
recipes.addShaped("mm_mystical_alloyer_controller", <modularmachinery:mystical_alloyer_controller>, [
	[<moreplates:dark_steel_plate>, <contenttweaker:bilim_block>, <moreplates:dark_steel_plate>], 
	[<moreplates:prudentium_plate>, <mysticalagriculture:mystical_machine_frame>, <moreplates:prudentium_plate>], 
	[<moreplates:dark_steel_plate>, <contenttweaker:crucible>, <moreplates:dark_steel_plate>]
]);

//EIO
recipes.addShaped("mm_large_cobblegen_controller", <modularmachinery:large_cobblegen_controller>, [
	[<ore:plateDarkSteel>, <thermalexpansion:machine:15>, <ore:plateDarkSteel>], 
	[<thermalexpansion:machine:15>, <ore:itemSimpleMachineChassi>, <thermalexpansion:machine:15>], 
	[<ore:plateDarkSteel>, <twilightforest:giant_cobblestone>, <ore:plateDarkSteel>]
]);
recipes.addShaped("mm_bonsai_controller", <modularmachinery:bonsai_controller>, [
	[<actuallyadditions:block_misc:4>, <engineersdecor:small_tree_cutter>, <actuallyadditions:block_misc:4>], 
	[<bonsaitrees:bonsaipot:1>, <enderio:item_material>, <bonsaitrees:bonsaipot:1>], 
	[<actuallyadditions:block_misc:4>, <engineersdecor:small_tree_cutter>, <actuallyadditions:block_misc:4>]
]);
recipes.addShaped("mm_lava_fabricator_controller", <modularmachinery:lava_fabricator_controller>, [
	[<netherite:netheriteblock>, <contenttweaker:crucible>, <netherite:netheriteblock>], 
	[<moretcon:repitem:3>, <enderio:item_material:1>, <moretcon:repitem:3>], 
	[<netherite:netheriteblock>, <industrialforegoing:lava_fabricator>, <netherite:netheriteblock>]
]);
{recipes.addShaped("mm_sprook_pasture_controller", <modularmachinery:sprook_pasture_controller>, [
		[<moreplates:soularium_gear>, <contenttweaker:sprooks1>, <moreplates:soularium_gear>], 
		[<simplyjetpacks:metaitemmods:12>, <enderio:item_material:53>, <simplyjetpacks:metaitemmods:12>], 
		[<moreplates:soularium_gear>, <enderio:item_capacitor_crystalline>, <moreplates:soularium_gear>]
	]);
	addRecycle(<modularmachinery:sprook_pasture_controller>, [
		<enderio:item_material:53>, <contenttweaker:sprooks1>, <enderio:item_capacitor_crystalline>, <enderio:item_alloy_ingot:7> * 32,
		<simplyjetpacks:metaitemmods:12> * 2
	]);

	recipes.addShaped("mm_sprook_home", <contenttweaker:sprook_home>, [
		[<cookingforblockheads:fridge>, <simplyjetpacks:metaitemmods:12>, <cookingforblockheads:sink>], 
		[<cookingforblockheads:oven>, <simplyjetpacks:metaitemmods:12>, <cookingforblockheads:cooking_table>], 
		[<immersivepetroleum:stone_decoration>, <immersivepetroleum:stone_decoration>, <immersivepetroleum:stone_decoration>]
	]);
}
recipes.addShaped("mm_air_collector_controller", <modularmachinery:air_collector_controller>, [
	[<enderio:item_material:73>, <enderio:item_capacitor_crystalline>, <enderio:item_material:73>], 
	[<contenttweaker:peridotite_sheet>, <enderio:item_material:66>, <contenttweaker:peridotite_sheet>], 
	[<enderio:item_material:73>, <contenttweaker:shu_godshard>, <enderio:item_material:73>]
]);
recipes.addShaped("mm_cooling_tower_controller", <modularmachinery:cooling_tower_controller>, [
	[<contenttweaker:ice_shard_block>, <aether_legacy:freezer>, <contenttweaker:ice_shard_block>], 
	[<enderio:item_capacitor_crystalline>, <thermalfoundation:material:1025>, <enderio:item_capacitor_crystalline>], 
	[<contenttweaker:awakened_umberrack_bricks>, <enderio:item_material:1>, <contenttweaker:awakened_umberrack_bricks>]
]);
recipes.addShaped("mm_large_washer_controller", <modularmachinery:large_washer_controller>, [
	[<contenttweaker:boarsteel_block>, <contenttweaker:osram_plate>, <contenttweaker:boarsteel_block>], 
	[<mekanism:machineblock2:7>, <enderio:item_material:1>, <mekanism:machineblock2:7>], 
	[<contenttweaker:boarsteel_block>, <mekanism:electrolyticcore>, <contenttweaker:boarsteel_block>]
]);
recipes.addShaped("mm_large_crystallizer_controller", <modularmachinery:large_crystallizer_controller>, [
	[<enderio:block_alloy_endergy:1>, <ae2stuff:grower>, <enderio:block_alloy_endergy:1>], 
	[<mekanism:machineblock2:8>, <enderio:item_material:1>, <mekanism:machineblock2:8>], 
	[<enderio:block_alloy_endergy:1>, <ae2stuff:grower>, <enderio:block_alloy_endergy:1>]
]);


recipes.addShaped("mm_energy_infuser_controller", <modularmachinery:energy_infuser_controller>, [
	[<thermalexpansion:machine:9>, <enderio:block_industrial_insulation>, <thermalexpansion:machine:9>], 
	[<immersiveengineering:metal_device1:8>, <enderio:item_material:54>, <immersiveengineering:metal_device1:8>], 
	[<thermalexpansion:machine:9>, <contenttweaker:ev_coil>, <thermalexpansion:machine:9>]
]);


recipes.addShaped("mm_tingalum_oven_controller", <modularmachinery:tignalum_oven_controller>, [
	[<contenttweaker:tignalum_blast_brick>, <prodigytech:heat_capacitor_3>, <contenttweaker:tignalum_blast_brick>], 
	[<immersiveengineering:metal_device1>, <actuallyadditions:block_misc:8>, <immersiveengineering:metal_device1>], 
	[<contenttweaker:tignalum_blast_brick>, <modularmachinery:high_oven_controller>, <contenttweaker:tignalum_blast_brick>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:large_chemical_injector_controller>, [
	[<moretcon:blockblightsteel>, <moretcon:ingotblightsteel>, <mekanism:machineblock2:3>, <moretcon:ingotblightsteel>, <moretcon:blockblightsteel>], 
	[<moretcon:ingotblightsteel>, <mekanism:gasupgrade>, <mekanism:gasupgrade>, <mekanism:gasupgrade>, <moretcon:ingotblightsteel>], 
	[<mekanism:machineblock2:3>, <mekanism:gasupgrade>, <enderio:item_material:66>, <mekanism:gasupgrade>, <mekanism:machineblock2:3>], 
	[<moretcon:ingotblightsteel>, <mekanism:gasupgrade>, <mekanism:gasupgrade>, <mekanism:gasupgrade>, <moretcon:ingotblightsteel>], 
	[<moretcon:blockblightsteel>, <moretcon:ingotblightsteel>, <mekanism:machineblock2:3>, <moretcon:ingotblightsteel>, <moretcon:blockblightsteel>]
]);

//bloodmagic
recipes.addShaped("mm_blood_meat_infuser_controller", <modularmachinery:blood_meat_infuser_controller>, [
	[<contenttweaker:blood_bronze_plate>, <industrialforegoing:meat_feeder>, <contenttweaker:blood_bronze_plate>], 
	[<industrialforegoing:ore_washer>, <contenttweaker:blood_frame>, <industrialforegoing:ore_washer>], 
	[<contenttweaker:blood_bronze_plate>, <contenttweaker:tignalum_gear>, <contenttweaker:blood_bronze_plate>]
]);
scripts.content_machines.addBioAssemblerRecipe(
    [<modularmachinery:blood_meat_infuser_factory_controller>], null,
	[
		<modularmachinery:blood_meat_infuser_controller> * 8,
		<contenttweaker:mana_frame>,
		<modularmachinery:blockparallelcontroller>
	],
	[],
	null,
	20, 1000
);

recipes.addShaped("mm_blood_meat_fermenter_controller", <modularmachinery:blood_meat_fermenter_controller>, [
	[<contenttweaker:blood_bronze_plate>, <industrialforegoing:meat_feeder>, <contenttweaker:blood_bronze_plate>], 
	[<industrialforegoing:ore_fermenter>, <contenttweaker:blood_frame>, <industrialforegoing:ore_fermenter>], 
	[<contenttweaker:blood_bronze_plate>, <contenttweaker:tignalum_gear>, <contenttweaker:blood_bronze_plate>]
]);
scripts.content_machines.addBioAssemblerRecipe(
    [<modularmachinery:blood_meat_fermenter_factory_controller>], null,
	[
		<modularmachinery:blood_meat_fermenter_controller> * 8,
		<contenttweaker:mana_frame>,
		<modularmachinery:blockparallelcontroller>
	],
	[],
	null,
	20, 1000
);

recipes.addShaped("mm_will_machine_controller", <modularmachinery:will_machine_controller>, [
	[<taiga:violium_block>, <tconevo:metal:34>, <taiga:violium_block>], 
	[<contenttweaker:glass_cloth>, <contenttweaker:soul_frame>, <contenttweaker:glass_cloth>], 
	[<taiga:violium_block>, <tconevo:metal:34>, <taiga:violium_block>]
]);

recipes.addShaped("mm_regen_chamber_controller", <modularmachinery:regen_chamber_controller>, [
	[<tconevo:metal:28>, <contenttweaker:solar_potion_zinc_gear>, <tconevo:metal:28>], 
	[<bloodmagic:component:31>, <contenttweaker:blood_frame>, <bloodmagic:component:31>], 
	[<tconevo:metal:28>, <contenttweaker:solar_potion_zinc_gear>, <tconevo:metal:28>]
]);

recipes.addShaped("mm_luck_extractor_controller", <modularmachinery:luck_extractor_controller>, [
	[<tconevo:metal:18>, <minecraft:potion>.withTag({Potion: "cofhcore:luck4"}), <tconevo:metal:18>], 
	[<minecraft:potion>.withTag({Potion: "cofhcore:luck4"}), <industrialforegoing:tree_fluid_extractor>, <minecraft:potion>.withTag({Potion: "cofhcore:luck4"})], 
	[<contenttweaker:alchemical_brass_plate>, <contenttweaker:soul_frame>, <contenttweaker:alchemical_brass_plate>]
]);

scripts.content_machines.addBioAssemblerRecipe(
    [<modularmachinery:blood_altar_controller>], null,
	[
		<contenttweaker:blood_frame>,
		<contenttweaker:bloody_gearbox> * 4,
		<contenttweaker:tank2> * 4,
		<contenttweaker:slate_6> * 4,
		<bloodmagic:blood_rune:3> * 4,
		<bloodmagic:blood_rune:6> * 4
	],
	[],
	<contenttweaker:research_magic2>,
	20, 1000
);

mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:super_mixer_controller>, [
	[<tconevo:metal:28>, <requious:advanced_mixer>, <tconevo:metal:28>, <requious:advanced_mixer>, <tconevo:metal:28>], 
	[<requious:advanced_mixer>, <contenttweaker:living_motor>, <contenttweaker:slate_6>, <contenttweaker:living_motor>, <requious:advanced_mixer>], 
	[<tconevo:metal:28>, <contenttweaker:bloody_circuit>, <contenttweaker:blood_frame>, <contenttweaker:bloody_circuit>, <tconevo:metal:28>], 
	[<requious:advanced_mixer>, <contenttweaker:living_motor>, <contenttweaker:slate_6>, <contenttweaker:living_motor>, <requious:advanced_mixer>], 
	[<tconevo:metal:28>, <requious:advanced_mixer>, <tconevo:metal:28>, <requious:advanced_mixer>, <tconevo:metal:28>]
]);

//botania
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:mana_bifuser_controller>, [
	[<moreplates:manasteel_gear>, <moreplates:manasteel_plate>, <moreplates:manasteel_plate>, <moreplates:manasteel_plate>, <moreplates:manasteel_gear>], 
	[<moreplates:manasteel_plate>, <modularmachinery:energy_infuser_controller>, <contenttweaker:flesh_support>, <modularmachinery:energy_infuser_controller>, <moreplates:manasteel_plate>], 
	[<botania:bellows>, <botania:pool>, <contenttweaker:mana_frame>, <botania:pool>, <botania:bellows>], 
	[<botania:quartztypeelf>, <modularmachinery:energy_infuser_controller>, <contenttweaker:flesh_support>, <modularmachinery:energy_infuser_controller>, <botania:quartztypeelf>], 
	[<botania:quartztypeelf>, <botania:quartztypeelf>, <botania:quartztypeelf>, <botania:quartztypeelf>, <botania:quartztypeelf>]
]);
mods.botania.ElvenTrade.addRecipe(
	[<modularmachinery:flower_controller>], [
		<contenttweaker:mana_frame>,
		<extendedcrafting:singularity_custom:11>,
		<contenttweaker:terracrux>,
		<contenttweaker:plasma_gen>,
		<contenttweaker:plasma_gen>
	]
);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:rune_cutter_controller>, [
	[<contenttweaker:pure_metal>, <contenttweaker:vibralcum_plate>, <contenttweaker:vibralcum_plate>, <contenttweaker:vibralcum_plate>, <contenttweaker:vibralcum_plate>, <contenttweaker:vibralcum_plate>, <contenttweaker:pure_metal>], 
	[<contenttweaker:rune_base>, <thermalfoundation:material:657>, <thermalfoundation:material:657>, <thermalfoundation:material:657>, <thermalfoundation:material:657>, <thermalfoundation:material:657>, <contenttweaker:rune_base>], 
	[<contenttweaker:rune_base>, <thermalfoundation:material:657>, <contenttweaker:gem_steel_plate>, <contenttweaker:rune_mana_chip>, <contenttweaker:gem_steel_plate>, <thermalfoundation:material:657>, <contenttweaker:rune_base>], 
	[<contenttweaker:rune_base>, <thermalfoundation:material:657>, <extendedcrafting:singularity_custom:63>, <contenttweaker:mana_frame>, <extendedcrafting:singularity_custom:63>, <thermalfoundation:material:657>, <contenttweaker:rune_base>], 
	[<contenttweaker:rune_base>, <thermalfoundation:material:657>, <contenttweaker:gem_steel_plate>, <contenttweaker:rune_mana_chip>, <contenttweaker:gem_steel_plate>, <thermalfoundation:material:657>, <contenttweaker:rune_base>], 
	[<contenttweaker:rune_base>, <thermalfoundation:material:657>, <thermalfoundation:material:657>, <thermalfoundation:material:657>, <thermalfoundation:material:657>, <thermalfoundation:material:657>, <contenttweaker:rune_base>], 
	[<contenttweaker:pure_metal>, <contenttweaker:vibralcum_plate>, <contenttweaker:vibralcum_plate>, <contenttweaker:vibralcum_plate>, <contenttweaker:vibralcum_plate>, <contenttweaker:vibralcum_plate>, <contenttweaker:pure_metal>]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:rune_cracker_controller>, [
	[<botania:quartztypesunny>, <botania:quartz:6>, <botania:quartz:6>, <botania:quartz:6>, <botania:quartz:6>, <botania:quartz:6>, <botania:quartztypesunny>], 
	[<botania:quartz:6>, <contenttweaker:rune_base>, <contenttweaker:improved_rune_base>, <contenttweaker:laser>, <contenttweaker:improved_rune_base>, <contenttweaker:rune_base>, <botania:quartz:6>], 
	[<botania:quartz:6>, <contenttweaker:rune_base>, <contenttweaker:laser_mirror>, <contenttweaker:laser_mirror>, <contenttweaker:laser_mirror>, <contenttweaker:rune_base>, <botania:quartz:6>], 
	[<botania:quartz:6>, <contenttweaker:rune_base>, <actuallyadditions:item_drill:3>, <contenttweaker:mana_frame>, <actuallyadditions:item_drill:3>, <contenttweaker:rune_base>, <botania:quartz:6>], 
	[<botania:quartz:6>, <contenttweaker:rune_base>, <contenttweaker:laser_mirror>, <contenttweaker:laser_mirror>, <contenttweaker:laser_mirror>, <contenttweaker:rune_base>, <botania:quartz:6>], 
	[<botania:quartz:6>, <contenttweaker:rune_base>, <contenttweaker:improved_rune_base>, <contenttweaker:improved_rune_base>, <contenttweaker:improved_rune_base>, <contenttweaker:rune_base>, <botania:quartz:6>], 
	[<botania:quartztypesunny>, <botania:quartz:6>, <botania:quartz:6>, <botania:quartz:6>, <botania:quartz:6>, <botania:quartz:6>, <botania:quartztypesunny>]
]);
{
	mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:sin_burner_controller>, [
		[<contenttweaker:shadowglass_cloth>, <contenttweaker:shadowglass_cloth>, <contenttweaker:lazy_chip>, <contenttweaker:shadowglass_cloth>, <contenttweaker:shadowglass_cloth>], 
		[<contenttweaker:shadowglass_cloth>, <contenttweaker:elf_mana_circuit>, <contenttweaker:death_metal_plate>, <contenttweaker:elf_mana_circuit>, <contenttweaker:shadowglass_cloth>], 
		[<contenttweaker:sin_nickel_ingot>, <contenttweaker:elemental_essence>, <contenttweaker:mana_frame>, <contenttweaker:elemental_essence>, <contenttweaker:sin_nickel_ingot>], 
		[<contenttweaker:shadowglass_cloth>, <contenttweaker:elf_mana_circuit>, <contenttweaker:death_metal_plate>, <contenttweaker:elf_mana_circuit>, <contenttweaker:shadowglass_cloth>], 
		[<contenttweaker:shadowglass_cloth>, <contenttweaker:shadowglass_cloth>, <contenttweaker:lazy_chip>, <contenttweaker:shadowglass_cloth>, <contenttweaker:shadowglass_cloth>]
	]);

}

//astral
mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:satellite_launch_pad_controller>, [
	[<contenttweaker:satellite_plating>, <contenttweaker:satellite_plating>, <contenttweaker:satellite_chip>, <contenttweaker:satellite_plating>, <contenttweaker:satellite_plating>], 
	[<contenttweaker:satellite_plating>, <contenttweaker:explosion_resistant_plate>, <modularmachinery:pworld_oregen_controller>, <contenttweaker:explosion_resistant_plate>, <contenttweaker:satellite_plating>], 
	[<contenttweaker:satellite_chip>, <contenttweaker:mana_star>, <contenttweaker:star_frame>, <contenttweaker:mana_star>, <contenttweaker:satellite_chip>], 
	[<contenttweaker:satellite_plating>, <contenttweaker:explosion_resistant_plate>, <modularmachinery:pworld_oregen_controller>, <contenttweaker:explosion_resistant_plate>, <contenttweaker:satellite_plating>], 
	[<contenttweaker:satellite_plating>, <contenttweaker:satellite_plating>, <contenttweaker:satellite_chip>, <contenttweaker:satellite_plating>, <contenttweaker:satellite_plating>]
]);
{var rec = RecipeBuilder.newBuilder("satellite_assembler_drone", "satellite_launch_pad", 2000);
	rec.addEnergyPerTickInput(1000000);

	rec.addItemInput(<contenttweaker:space_navigator>.withTag({target: "energy_vortex"}));

    rec.addItemInput(<contenttweaker:drone> * 32);
    rec.addItemInput(<contenttweaker:sewing_unit> * 32);
	rec.addItemInput(<contenttweaker:laser> * 32);
	rec.addItemInput(<requious:assembler> * 64);
	rec.addItemInput(<contenttweaker:conveyor_block> * 12);
	rec.addItemInput(<contenttweaker:ultimate_rune>);
	rec.addItemInput(<contenttweaker:star_frame>);
	
    rec.addItemOutput(<modularmachinery:space_assembler_controller>);
	rec.addFluidInput(<liquid:rocket_fuel> * 10000);
	

	rec.build();
}

//draconic
{//
    var rec = RecipeBuilder.newBuilder("donut_controller", "space_assembler", 200);
	rec.addEnergyPerTickInput(10 * 1000 * 1000);

    rec.addFluidInput(<liquid:circuit> * 10000);

    rec.addItemInput(<mekanism:machineblock3:1> * 64);
    rec.addItemInput(<contenttweaker:neutronium_mirror2> * 16);
	rec.addItemInput(<contenttweaker:laser> * 24);
    
    rec.addItemOutput(<modularmachinery:donut_controller>);
	rec.build();
}

{
	mods.extendedcrafting.TableCrafting.addShaped(0, <modularmachinery:neutronium_maker_controller>, [
		[<contenttweaker:ma_essence7>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:ma_essence7>], 
		[<contenttweaker:neutronium_mirror2>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:neutronium_mirror2>], 
		[<contenttweaker:neutronium_mirror2>, <contenttweaker:self_healing_polymer>, <contenttweaker:vanadium_alloy_block>, <avaritia:resource:2>, <contenttweaker:phantasmagorial_dust>, <avaritia:resource:2>, <contenttweaker:vanadium_alloy_block>, <contenttweaker:self_healing_polymer>, <contenttweaker:neutronium_mirror2>], 
		[<contenttweaker:neutronium_mirror2>, <contenttweaker:self_healing_polymer>, <avaritia:resource:2>, <contenttweaker:electricium>, <contenttweaker:electricium>, <contenttweaker:electricium>, <avaritia:resource:2>, <contenttweaker:self_healing_polymer>, <contenttweaker:neutronium_mirror2>], 
		[<contenttweaker:neutronium_mirror2>, <contenttweaker:self_healing_polymer>, <contenttweaker:phantasmagorial_dust>, <contenttweaker:electricium>, <contenttweaker:chemical_core>, <contenttweaker:electricium>, <contenttweaker:phantasmagorial_dust>, <contenttweaker:self_healing_polymer>, <contenttweaker:neutronium_mirror2>], 
		[<contenttweaker:neutronium_mirror2>, <contenttweaker:self_healing_polymer>, <avaritia:resource:2>, <contenttweaker:electricium>, <contenttweaker:electricium>, <contenttweaker:electricium>, <avaritia:resource:2>, <contenttweaker:self_healing_polymer>, <contenttweaker:neutronium_mirror2>], 
		[<contenttweaker:neutronium_mirror2>, <contenttweaker:self_healing_polymer>, <contenttweaker:vanadium_alloy_block>, <avaritia:resource:2>, <contenttweaker:phantasmagorial_dust>, <avaritia:resource:2>, <contenttweaker:vanadium_alloy_block>, <contenttweaker:self_healing_polymer>, <contenttweaker:neutronium_mirror2>], 
		[<contenttweaker:neutronium_mirror2>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:self_healing_polymer>, <contenttweaker:neutronium_mirror2>], 
		[<contenttweaker:ma_essence7>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:neutronium_mirror2>, <contenttweaker:ma_essence7>]
	]);
}


//whack
recipes.addShaped("mm_druid_circle_controller", <modularmachinery:druid_circle_controller>, [
	[<roots:chiseled_runestone>, <requious:altar>, <roots:chiseled_runestone>], 
	[<quark:glowshroom>, <contenttweaker:druidic_dust>, <quark:glowshroom>], 
	[<roots:chiseled_runestone>, <requious:altar>, <roots:chiseled_runestone>]
]);