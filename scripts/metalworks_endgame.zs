import crafttweaker.item.IItemStack;
import crafttweaker.item.WeightedItemStack;
import crafttweaker.oredict.IOreDictEntry;

import mod.mekanism.gas.IGasStack;

import crafttweaker.data.IData;

import mods.ctutils.utils.Math;

import mods.modularmachinery.RecipeBuilder;
import mods.modularmachinery.RecipeModifierBuilder;
import mods.mmce_complement.RedstoneInterface;

import mods.modularmachinery.MMEvents;
import mods.modularmachinery.MachineStructureFormedEvent;
import mods.modularmachinery.MachineTickEvent;
import mods.modularmachinery.ControllerGUIRenderEvent;
import mods.modularmachinery.RecipeFinishEvent;

{//endgame

    recipes.remove(<avaritia:resource:1>);
    recipes.addShapeless("ia_crystal_matrix_uncompress", <avaritia:resource:1> * 9, [
        <avaritia:block_resource:2>
    ]);
    mods.extendedcrafting.CombinationCrafting.addRecipe(
        <avaritia:resource:1> * 2, 1024000 * 100, 1024000 * 5, <contenttweaker:super_alloy_base_ingot>,
        [
            <contenttweaker:prism>,
            <contenttweaker:cursed_star>,
            <contenttweaker:star_polymer>,
            <contenttweaker:moon_gear>,

            <avaritia:resource>,
            <avaritia:resource>,
            <avaritia:resource>,
            <avaritia:resource>
        ]
    );


    {//neutronium

        recipes.addShaped("ia_neutronium_sheetmetal", <contenttweaker:neutronium_sheetmetal> * 4, [
            [<avaritia:resource:2>, <moreplates:neutronium_plate>, <avaritia:resource:2>], 
            [<moreplates:neutronium_plate>, <contenttweaker:living_steel_sheetmetal>, <moreplates:neutronium_plate>], 
            [<avaritia:resource:2>, <moreplates:neutronium_plate>, <avaritia:resource:2>]
        ]);

        recipes.remove(<avaritia:resource:2>);
        recipes.remove(<avaritia:resource:3>);
        mods.tconstruct.Melting.removeRecipe(<liquid:neutronium>, <avaritia:resource:2>);

        recipes.addShaped("ia_neutronium_dust", <contenttweaker:neutronium_dust>, [
            [<avaritia:resource:2>, <avaritia:resource:2>, <avaritia:resource:2>],
            [<avaritia:resource:2>, <avaritia:resource:2>, <avaritia:resource:2>],
            [<avaritia:resource:2>, <avaritia:resource:2>, <avaritia:resource:2>]
        ]);

        /*{
            var rec = RecipeBuilder.newBuilder("neutronium", "tignalum_oven", 10 * 20);
            rec.addEnergyPerTickInput(128 * 1000 * 1000);

            rec.addItemOutput(<avaritia:resource:3>).setChance(0.0);
            rec.addItemOutput(<avaritia:resource:3>).setChance(0.0);
            rec.addItemOutput(<avaritia:resource:3>).setChance(0.0);
            rec.addItemOutput(<avaritia:resource:3>).setChance(0.0);

            rec.addInput(<avaritia:resource:2>);
            rec.addInput(<contenttweaker:vanadium_alloy_ingot>);
            rec.addInput(<liquid:kikeridan> * 16);
            rec.addInput(<liquid:pride> * 100);
            rec.addGasInput(<gas:neutron_active> * 100);

            
            for item,stat in {
                <mysticalagradditions:neutronium_essence>: 0.25,
                <contenttweaker:neutron>: 0.25,
                <contenttweaker:neutronium_element>: 0.25
            } as float[IItemStack]
            {
                rec.addCatalystInput(
                        item,
                        ["Output item chance +" ~ stat*100 ~ "%"],
                        [RecipeModifierBuilder.create(
                            "modularmachinery:item", "output", stat, 0, true
                        ).build()]
                ).setChance(0.5);
            }

            

            rec.build();
        }*/

        mods.enderio.AlloySmelter.addRecipe(<avaritia:resource:3> * 2, 
            [
                <avaritia:resource:3>,
                <contenttweaker:neutronium_positive> * 2,
                <contenttweaker:neutronium_negative> * 2
            ], 32 * 1000 * 1000
        );
    }

    //ultimate
    mods.enderio.SagMill.addRecipe(
        [<extendedcrafting:material:32> * 64, <extendedcrafting:material:32> * 32, <contenttweaker:gularity> * 32], 
        [1.0, 0.5, 0.5], 
        <extendedcrafting:singularity_ultimate>, "CHANCE_ONLY", 250 * 1000 * 1000
    );

    mods.extendedcrafting.CombinationCrafting.addRecipe(
        <contenttweaker:ssa_ingot>, 1024000 * 100, 1024000 * 5, <contenttweaker:super_alloy_base_ingot>,
        [
            <extendedcrafting:singularity_custom:52>,
            <contenttweaker:draconic_gem>,
            <extendedcrafting:material:32>,
            <contenttweaker:ma_essence6>,

            <avaritia:resource:4>,
            
            <avaritia:resource:4>,
            <avaritia:resource:4>,
            <avaritia:resource:4>
        ]
    );
    mods.extendedcrafting.CombinationCrafting.addRecipe(
        <contenttweaker:ssa_ingot> * 3, 1024000 * 100, 1024000 * 5, <contenttweaker:super_alloy_base_ingot>,
        [
            <extendedcrafting:singularity_custom:52>,
            <contenttweaker:draconic_gem>,
            <extendedcrafting:material:32>,
            <contenttweaker:ma_essence6>,
            <tconevo:metal:10>,

            <avaritia:resource:4>,
            <avaritia:resource:4>,
            <avaritia:resource:4>
        ]
    );
}




RedstoneInterface.newRedstone("neutronium_maker", "positive").build();
RedstoneInterface.newRedstone("neutronium_maker", "negative").build();

MMEvents.onStructureFormed("neutronium_maker", function(event as MachineStructureFormedEvent) {
    var range as int = 15 + 0 + 1;
    var value1 as int = ((Math.floor(Math.random() * range) + 0) as IData).asInt();
    var value2 as int = ((Math.floor(Math.random() * range) + 0) as IData).asInt();
    event.controller.customData = {
        charge_positive: value1,
        charge_negative: value2
    };
});
MMEvents.onMachinePreTick("neutronium_maker", function(event as MachineTickEvent) {
    event.controller.setRedstone("positive", event.controller.customData.charge_positive.asInt());
    event.controller.setRedstone("negative", event.controller.customData.charge_negative.asInt());
});
MMEvents.onControllerGUIRender("neutronium_maker", function(event as ControllerGUIRenderEvent) {
    event.extraInfo = [
        "positive: " ~ event.controller.customData.charge_positive.asInt(), 
        "negative: " ~ event.controller.customData.charge_negative.asInt()
    ];
});



{//neutronium maker
    {//making
        var rec = RecipeBuilder.newBuilder("neutronium_making", "neutronium_maker", 10);
        rec.addEnergyPerTickInput(128 * 1000 * 1000);

        rec.addItemOutput(<avaritia:resource:3> * 40).addItemModifier(function(controller, item) {
            if (controller.customData.charge_positive.asInt() == controller.customData.charge_negative.asInt()){
                return <avaritia:resource:3>;
            }
            return null;
        });
        rec.addItemOutput(<contenttweaker:neutronium_positive> * 40).addItemModifier(function(controller, item) {
            if (controller.customData.charge_positive.asInt() > controller.customData.charge_negative.asInt()){
                return <contenttweaker:neutronium_positive>;
            }
            return null;
        });
        rec.addItemOutput(<contenttweaker:neutronium_negative> * 40).addItemModifier(function(controller, item) {
            if (controller.customData.charge_positive.asInt() < controller.customData.charge_negative.asInt()){
                return <contenttweaker:neutronium_negative>;
            }
            return null;
        });

        rec.addInput(<avaritia:resource:2> * 40);
        rec.addInput(<contenttweaker:vanadium_alloy_ingot> * 10);
        rec.addInput(<liquid:kikeridan> * 160);
        rec.addInput(<liquid:pride> * 1000);
        rec.addGasInput(<gas:neutron_active> * 10000);

        rec.addFinishHandler(function(event as RecipeFinishEvent) {
            var range as int = 15 + 0 + 1;
            var value1 as int = ((Math.floor(Math.random() * range) + 0) as IData).asInt();
            var value2 as int = ((Math.floor(Math.random() * range) + 0) as IData).asInt();
            event.controller.customData = {
                charge_positive: value1,
                charge_negative: value2
            };
        });        

        rec.addRecipeTooltip("Output is based on charge,", "running recipe will", "reroll it");

        rec.build();
    }
    {//making
        var rec = RecipeBuilder.newBuilder("neutronium_adding", "neutronium_maker", 5);
        rec.addEnergyPerTickInput(128 * 1000 * 1000);

        rec.addInput(<contenttweaker:proton>);

        rec.addFinishHandler(function(event as RecipeFinishEvent) {
            event.controller.customData = {
                charge_positive: event.controller.customData.charge_positive.asInt() + 1,
                charge_negative: event.controller.customData.charge_negative.asInt() - 0
            };
        });        
        rec.addRecipeTooltip("+1 to positive charge");

        rec.build();
    }
    {//making
        var rec = RecipeBuilder.newBuilder("neutronium_removing", "neutronium_maker", 5);
        rec.addEnergyPerTickInput(128 * 1000 * 1000);

        rec.addInput(<contenttweaker:anti_proton>);

        rec.addFinishHandler(function(event as RecipeFinishEvent) {
            event.controller.customData = {
                charge_positive: event.controller.customData.charge_positive.asInt() - 0,
                charge_negative: event.controller.customData.charge_negative.asInt() + 1
            };
        });        
        rec.addRecipeTooltip("+1 to negative charge");

        rec.build();
    }
}