import crafttweaker.item.IIngredient;
import crafttweaker.item.IItemStack;
import crafttweaker.liquid.ILiquidStack;


import mods.thermalexpansion.Pulverizer;
import mods.immersiveengineering.Crusher as IECrusher;
import mods.extrautils2.Crusher as EUCrusher;
import mods.appliedenergistics2.Grinder;
import mods.enderio.SagMill;
import mods.roots.Mortar;
import mods.integrateddynamics.MechanicalSqueezer;


/*
IECrusher.addRecipe(dust, ingot, 4000);
	AACrusher.addRecipe(dust, ingot);
	Grinder.addRecipe(dust, ingot, 4);
	mods.thermalexpansion.Pulverizer.addRecipe(dust, ingot, 2000);
	EUCrusher.add(dust, ingot);
	mods.enderio.SagMill.addRecipe([dust], [1.0], ingot);
	mods.mekanism.crusher.addRecipe(ingot, dust);
*/

//sawdust
mods.extrautils2.Crusher.add(<mekanism:sawdust> * 4, <minecraft:log>);
mods.immersiveengineering.Crusher.addRecipe(<mekanism:sawdust> * 4, <minecraft:log>, 4000);
mods.mekanism.crusher.addRecipe(<minecraft:log>, <mekanism:sawdust> * 4);

//obsidian
mods.extrautils2.Crusher.add(<thermalfoundation:material:770> * 4, <minecraft:obsidian>);

//quartz
mods.extrautils2.Crusher.add(<appliedenergistics2:material:3>, <minecraft:quartz>);

//diamond
mods.extrautils2.Crusher.add(<mekanism:otherdust>, <minecraft:diamond>);

//coal
mods.extrautils2.Crusher.add(<thermalfoundation:material:768>, <minecraft:coal>);

//certus
mods.extrautils2.Crusher.add(<appliedenergistics2:material:2>, <appliedenergistics2:material>);
mods.immersiveengineering.Crusher.addRecipe(<appliedenergistics2:material:2>, <appliedenergistics2:material>, 4000);

//black quartz
mods.extrautils2.Crusher.add(<actuallyadditions:item_dust:7>, <actuallyadditions:item_misc:5>);
mods.mekanism.crusher.addRecipe(<actuallyadditions:item_misc:5>, <actuallyadditions:item_dust:7>);
mods.enderio.SagMill.addRecipe([<actuallyadditions:item_dust:7>], [1.0], <actuallyadditions:item_misc:5>);

//emerald
mods.extrautils2.Crusher.add(<prodigytech:emerald_dust>, <minecraft:emerald>);

//lapis
mods.extrautils2.Crusher.add(<enderio:item_material:32>, <minecraft:dye:4>);

//constantan
mods.mekanism.crusher.addRecipe(<thermalfoundation:material:164>, <thermalfoundation:material:100>);
mods.enderio.SagMill.addRecipe([<thermalfoundation:material:100>], [1.0], <thermalfoundation:material:164>);

//ferramic
mods.extrautils2.Crusher.add(<prodigytech:ferramic_dust>, <prodigytech:ferramic_ingot>);
mods.mekanism.crusher.addRecipe(<prodigytech:ferramic_ingot>, <prodigytech:ferramic_dust>);
mods.enderio.SagMill.addRecipe([<prodigytech:ferramic_dust>], [1.0], <prodigytech:ferramic_ingot>);

//energion
mods.extrautils2.Crusher.add(<prodigytech:energion_dust>, <prodigytech:energion_crystal_seed>);
mods.mekanism.crusher.addRecipe(<prodigytech:energion_crystal_seed>, <prodigytech:energion_dust>);
mods.enderio.SagMill.addRecipe([<prodigytech:energion_dust>], [1.0], <prodigytech:energion_crystal_seed>);