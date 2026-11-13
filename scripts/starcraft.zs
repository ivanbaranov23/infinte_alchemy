
mods.extendedcrafting.TableCrafting.addShaped(0, <contenttweaker:hollow_star>, [
	[null, null, <contenttweaker:star_alloy_ingot>, null, null], 
	[null, <contenttweaker:trollsteinn_gem>, <contenttweaker:star_polymer>, <contenttweaker:trollsteinn_gem>, null], 
	[<contenttweaker:star_alloy_ingot>, <contenttweaker:star_polymer>, <contenttweaker:cursed_star>, <contenttweaker:star_polymer>, <contenttweaker:star_alloy_ingot>], 
	[null, <contenttweaker:trollsteinn_gem>, <contenttweaker:star_polymer>, <contenttweaker:trollsteinn_gem>, null], 
	[null, null, <contenttweaker:star_alloy_ingot>, null, null]
]);
mods.extendedcrafting.TableCrafting.addShaped(0, <contenttweaker:hollow_star>, [
	[null, null, <contenttweaker:star_alloy_ingot>, null, null], 
	[null, <contenttweaker:trollsteinn_gem>, <contenttweaker:star_polymer>, <contenttweaker:trollsteinn_gem>, null], 
	[<contenttweaker:star_alloy_ingot>, <contenttweaker:star_polymer>, <contenttweaker:star_core>, <contenttweaker:star_polymer>, <contenttweaker:star_alloy_ingot>], 
	[null, <contenttweaker:trollsteinn_gem>, <contenttweaker:star_polymer>, <contenttweaker:trollsteinn_gem>, null], 
	[null, null, <contenttweaker:star_alloy_ingot>, null, null]
]);


mods.enderio.SagMill.addRecipe(
    [<contenttweaker:phantasmagorial_dust> * 16, <moretcon:hydrogenrichredstonepowder> * 16, <contenttweaker:star_core>], 
    [0.9, 0.9, 0.1], 
    <contenttweaker:phantasmagorial_star>, "MULTIPLY_OUTPUT", 4000000
);
mods.alchemistry.Dissolver.addRecipe(<contenttweaker:star_core>, false, 1,
    [
        [100, <contenttweaker:neutronium_element> * 16]
    ]
);