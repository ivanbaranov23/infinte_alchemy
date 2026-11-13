
recipes.remove(<ae2fc:ingredient_buffer>);
recipes.addShaped("ia_ae2_ingredient_buffer", <ae2fc:ingredient_buffer>, [
	[<contenttweaker:fluix_steel_ingot>, <fluiddrawers:tank>, <contenttweaker:fluix_steel_ingot>], 
	[<appliedenergistics2:material:44>, <thermalexpansion:frame>, <appliedenergistics2:material:43>], 
	[<contenttweaker:fluix_steel_ingot>, <ironchest:iron_chest>, <contenttweaker:fluix_steel_ingot>]
]);

recipes.remove(<ae2fc:fluid_discretizer>);
recipes.addShaped("ia_fluid_discretizer", <ae2fc:fluid_discretizer>, [
	[<contenttweaker:enderium_processor>, <contenttweaker:fluxed_processor>, <contenttweaker:enderium_processor>], 
	[<appliedenergistics2:part:221>, <appliedenergistics2:condenser>, <appliedenergistics2:part:220>], 
	[<contenttweaker:enderium_processor>, <contenttweaker:fluxed_processor>, <contenttweaker:enderium_processor>]
]);
recipes.remove(<ae2fc:gas_discretizer>);
recipes.addShaped("ia_gas_discretizer", <ae2fc:gas_discretizer>, [
	[<contenttweaker:osgloridium_processor>, <contenttweaker:fluxed_processor>, <contenttweaker:osgloridium_processor>], 
	[<mekeng:gas_storage_bus>, <appliedenergistics2:condenser>, <appliedenergistics2:part:220>], 
	[<contenttweaker:osgloridium_processor>, <contenttweaker:fluxed_processor>, <contenttweaker:osgloridium_processor>]
]);