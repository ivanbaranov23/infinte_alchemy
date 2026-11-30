import crafttweaker.item.IItemStack;
import crafttweaker.liquid.ILiquidStack;
import crafttweaker.oredict.IOreDictEntry;
import crafttweaker.item.WeightedItemStack;

import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeModifierBuilder;



scripts.content_machines.addAssemblerRecipe(
	[<contenttweaker:rotor>], 
	[
		<contenttweaker:crystal_metal_plate> * 4,
		<contenttweaker:living_motor>,
		<contenttweaker:ev_coil> * 4,
		<contenttweaker:tablet_evil>,
		<requious:advanced_mixer>,
		<bloodmagic:demon_extras:13> * 2
	], <liquid:watertight_steel> * 1500,
	20, 10000
);
scripts.content_machines.addAssemblerRecipe(
	[<contenttweaker:rotor2>], 
	[
		<contenttweaker:kikeridan_plate> * 4,
		<contenttweaker:rotor>,
		<contenttweaker:electric_core> * 4,
		<contenttweaker:vortexed_ingot>,
		<requious:advanced_mixer> * 4,
		<bloodmagic:demon_extras:13> * 2
	], <liquid:watertight_steel> * 1500,
	20, 10000
);
scripts.content_machines.addAssemblerRecipe(
	[<contenttweaker:rotor>], 
	[
		<contenttweaker:crystal_metal_plate> * 4,
		<contenttweaker:living_motor>,
		<contenttweaker:ev_coil> * 4,
		<contenttweaker:tablet_evil>,
		<requious:advanced_mixer>,
		<bloodmagic:demon_extras:13> * 2
	], <liquid:watertight_steel> * 1500,
	20, 10000
);











<ore:rocketFuelA>.addItems([
    <contenttweaker:singularity_dust>,
    <contenttweaker:moon_dust>,
    <contenttweaker:fuel_coral>
]);

<ore:rocketFuelB>.addItems([
    <extendedcrafting:singularity_custom:29>,
    <contenttweaker:polonium_dust>
]);





{var rec = RecipeBuilder.newBuilder("leap", "super_mixer", 20 * 1);

    rec.addEnergyPerTickInput(256000);

    rec.addItemInput(<alchemistry:ingot:52> * 4);
    rec.addItemInput(<taiga:vibranium_ingot> * 4);
    rec.addItemInput(<botania:manaresource:3>);
    rec.addItemInput(<contenttweaker:awaken_witherite> * 8);
    rec.addFluidInput(<liquid:yellow> * 2000);
    rec.addGridPowerInput(100);

    
    rec.addFluidOutput(<liquid:leap> * 10000);

    rec.build();
}



{//giriktan line
    var rec = RecipeBuilder.newBuilder("giriktan", "super_mixer", 20 * 1);

    rec.addEnergyPerTickInput(2560000);

    rec.addInputs(
        <mysticalagriculture:giriktan_essence> * 4,
        <contenttweaker:polymer_dust>,
        <bloodmagic:component:9>,
        <contenttweaker:flesh_spurt>
    );
    rec.addInputs(
        <liquid:ethanol> * 1000,
        <liquid:butene> * 1000,
        <liquid:evil_formate> * 1000,
        <liquid:evil_blood> * 1000
    );
    rec.addGasInput(<gas:evil_nitrate> * 2000);
    
    rec.addFluidOutput(<liquid:giriktanol> * 1000);
    rec.addFluidOutput(<liquid:giriktanol2> * 1000);
    rec.addFluidOutput(<liquid:giriktanol3> * 1000);
    rec.addFluidOutput(<liquid:giriktanol4> * 1000);
    rec.addFluidOutput(<liquid:giriktanol5> * 1000);

    rec.build();

}


{//red coal
    var rec = RecipeBuilder.newBuilder("red_coal", "super_mixer", 10 * 1);

    rec.addEnergyPerTickInput(256000);

    rec.addItemInput(<moretcon:carbonpile> * 128);
    rec.addInput(<alchemistry:ingot:33> * 8);
    rec.addItemInput(<projectred-core:resource_item:200> * 4);
    rec.addFluidInput(<liquid:hot_redstone> * 1000);
    rec.addGridPowerInput(100);

    
    rec.addOutput(<extrautils2:ingredients:4> * 256);

    rec.build();
}

{//methane
    var rec = RecipeBuilder.newBuilder("methane", "super_mixer", 10 * 1);

    rec.addEnergyPerTickInput(256000);

    rec.addItemInput(<contenttweaker:reagent_pollution>);
    rec.addInput(<extendedcrafting:singularity_custom:113>);

    
    rec.addOutput(<liquid:methane> * 20000);

    rec.build();
}


{var rec = RecipeBuilder.newBuilder("flower_plasma", "super_mixer", 20 * 1);

    rec.addEnergyPerTickInput(2560000);

    rec.addItemOutputs(
        <contenttweaker:methyst_dust>, <contenttweaker:methyst_dirty_dust>
    );
    rec.addItemInputs(
        <contenttweaker:activated_biopower> * 4,
        <moretcon:gemelectarite> * 2,
        <contenttweaker:methyst> * 2,
        <mysticalagriculture:crafting:6>
    );
    rec.addItemInput(<contenttweaker:plasma_gen>).setChance(0.0);
    
    rec.addFluidInputs(
        <liquid:biotite> * 1500,
        <liquid:fire> * 50
    );
    rec.addManaInput(10000, false);

    rec.addCatalystInput(
        <contenttweaker:flower_nether_eye> * 4,
        ["Output fluid x1.5"],
        [
            RecipeModifierBuilder.create("modularmachinery:fluid", "output", 1.5, 1, false).build()
        ]
    ).setChance(0.5);
    rec.addCatalystInput(
        <moretcon:gemechostone> * 4,
        ["Output fluid x1.5"],
        [
            RecipeModifierBuilder.create("modularmachinery:fluid", "output", 1.5, 1, false).build()
        ]
    ).setChance(0.5);
    
    
    rec.addFluidOutput(<liquid:flowers> * 3000);

    rec.build();

}
{var rec = RecipeBuilder.newBuilder("society", "super_mixer", 20 * 1);

    rec.addEnergyPerTickInput(25600000);

    rec.addItemOutputs(
        <contenttweaker:gaia_catalyst_used>
    );
    rec.addItemInputs(
        <contenttweaker:gaia_catalyst>
    );
    
    rec.addFluidInputs(
        <liquid:society> * 2000,
        <liquid:vile> * 2000
    );

    rec.addCatalystInput(
        <contenttweaker:joker_fish> * 4,
        ["Output fluid x1.5"],
        [
            RecipeModifierBuilder.create("modularmachinery:fluid", "output", 1.5, 1, false).build()
        ]
    ).setChance(0.5);
    
    
    rec.addFluidOutput(<liquid:society2> * 2000);

    rec.build();

}

{//sarahanium
    var rec = RecipeBuilder.newBuilder("sarahanium", "super_mixer", 20 * 1);

    rec.addEnergyPerTickInput(256 * 100 * 1000);

    rec.addItemOutputs(
        <contenttweaker:gaia_catalyst_used>,
        <contenttweaker:sarahanium> * 4
    );
    rec.addItemInputs(
        <contenttweaker:gaia_catalyst>,
        <contenttweaker:sarahanium_base> * 4,
        <contenttweaker:c14_dust> * 16,
        <contenttweaker:terra_base_dust> * 16
    );
    
    rec.addWillInput(
        "CORROSIVE", 50
    );
    

    rec.build();
}
mods.enderio.AlloySmelter.addRecipe(<contenttweaker:sarahanium_compressed>, 
    [
        <contenttweaker:sarahanium>,
        <contenttweaker:illagerite_compressed> * 16,
        <mekanism:compressedobsidian> * 16
    ], 5 * 1000 * 1000
);

{//phantasm
    var rec = RecipeBuilder.newBuilder("phantasm", "super_mixer", 20 * 1);

    rec.addEnergyPerTickInput(256 * 100 * 1000);

    rec.addOutputs(
        <liquid:phantasm> * 100,
        <contenttweaker:gargeruby> * 4
    );
    rec.addItemInputs(
        <contenttweaker:phantasmagorial_dust>,
        <contenttweaker:inverse_gargeruby> * 4

    );
    rec.addInput(<liquid:methane> * 100000);
    rec.addInput(<liquid:enriched_diesel2> * 10000);
    
    rec.addWillInput(
        "STEADFAST", 50
    );
    

    rec.build();
}
{//phantasm2
    var rec = RecipeBuilder.newBuilder("phantasm2", "super_mixer", 20 * 1);

    rec.addEnergyPerTickInput(256 * 100 * 1000);

    rec.addOutputs(
        <liquid:phantasm> * 100,
        <contenttweaker:gargeruby> * 4
    );
    rec.addItemInputs(
        <contenttweaker:phantasmagorial_dust>,
        <contenttweaker:inverse_gargeruby> * 4

    );
    rec.addInput(<liquid:methane> * 100000);
    rec.addInput(<liquid:flowers> * 10000);
    
    rec.addWillInput(
        "STEADFAST", 50
    );
    

    rec.build();
}