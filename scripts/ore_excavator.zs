#priority 99
//heavily based on 
// https://github.com/Divine-Journey-2/Divine-Journey-2
//from Divine Journey 2

import mods.immersiveengineering.Excavator;
import mods.immersivepetroleum.Reservoir;

import crafttweaker.item.IItemStack;
import crafttweaker.item.IIngredient;
import crafttweaker.liquid.ILiquidStack;

import mods.requious.Assembly;
import mods.requious.AssemblyRecipe;
import mods.requious.SlotVisual;



// Remove existing minerals
Excavator.removeMineral("Cassiterite");
Excavator.removeMineral("Coal");
Excavator.removeMineral("Copper");
Excavator.removeMineral("Cinnabar");
Excavator.removeMineral("Silt");
Excavator.removeMineral("Galena");
Excavator.removeMineral("Gold");
Excavator.removeMineral("Iron");
Excavator.removeMineral("Lapis");
Excavator.removeMineral("Lead");
Excavator.removeMineral("Magnetite");
Excavator.removeMineral("Nickel");
Excavator.removeMineral("Pyrite");
Excavator.removeMineral("Quartzite");
Excavator.removeMineral("Silver");
Excavator.removeMineral("Platinum");
Excavator.removeMineral("Iridium");
Excavator.removeMineral("Uranium");
Excavator.removeMineral("Bauxite");


// List of all relevant dimensions for the excavator, in `id: name` format
static dimensionIdentifier as string[int] = {
    -11325: game.localize("ia.dimname.deep_dark"),
    
    -1:     game.localize("ia.dimname.nether"),
    0:      game.localize("ia.dimname.overworld"),
    1:      game.localize("ia.dimname.end"),
    4:      game.localize("ia.dimname.aether"),
    7:      game.localize("ia.dimname.twilight_forest"),
    17:     game.localize("ia.dimname.atum"),
    
    66:     game.localize("ia.dimname.erebus")
    
} as string[int];
//jei item
static dim_item_hints as IItemStack[int] = {
    -11325: <extrautils2:compressedcobblestone:7>.withDisplayName(game.localize("ia.dimname.deep_dark")),
    
    -1:     <minecraft:netherrack>.withDisplayName(game.localize("ia.dimname.nether")),
    0:      <minecraft:stone>.withDisplayName(game.localize("ia.dimname.overworld")),
    1:      <minecraft:end_stone>.withDisplayName(game.localize("ia.dimname.end")),
    4:      <aether_legacy:holystone>.withDisplayName(game.localize("ia.dimname.aether")),
    7:      <twilightforest:aurora_block>.withDisplayName(game.localize("ia.dimname.twilight_forest")),
    17:     <atum:limestone>.withDisplayName(game.localize("ia.dimname.atum")),
    
    66:     <erebus:umberstone>.withDisplayName(game.localize("ia.dimname.erebus"))
};

// List of names and color codes for the rarities used, in `rarity: [name, color]` format
static rarityTable as string[][int] = {
     1: ["6", "rarest"],
     5: ["6", "extremely_rare"],
    10: ["6", "rare"],
    15: ["2", "uncommon"],
    20: ["2", "uncommon"],
    25: ["f", "common"],
    30: ["f", "common"],
    35: ["f", "very_common"],
    50: ["f", "extremely_common"],
} as string[][int];


// Add item inputs and outputs easily
function addSlots(a as Assembly, way as string, slots as int[][]) {
    for i, pair in slots {
        a.setJEIItemSlot(pair[0], pair[1], way ~ i);
    }
}

var excavator = <assembly:ie_excavator>;
excavator.addJEICatalyst(<immersiveengineering:metal_multiblock:11>);
excavator.addJEICatalyst(<immersiveengineering:metal_multiblock:12>);
excavator.addJEICatalyst(<immersiveengineering:metal_device1:7>);
excavator.setJEIItemSlot(0, 0, "core_sample", SlotVisual.itemSlot());
excavator.setJEIItemSlot(0, 1, "dim_item", SlotVisual.itemSlot());
excavator.setJEIDecoration(1, 0, "indicator_arrow", SlotVisual.arrowRight());
addSlots(excavator, "item_output", [
           [3,0], [4,0], [5,0], [6,0], [7,0], [8,0], [9,0],
    [2,1], [3,1], [4,1], [5,1], [6,1], [7,1], [8,1], [9,1]
]); // Adds 15 output slots
excavator.setJEIFluidSlot(2, 0, "fluid");

// Creates an excavator vein and adds it to JEI via a custom JEI category.
// While ores in a vein are limitless, due to restrictions, JEI can only display a maximum of 8.
function addExcavator(name as string, rarity as int, ores as string[], chances as double[], dims as int[]) as void {
    print("[ORE_EXCAVATOR] adding vein " ~ name);
    Excavator.addMineral(name, rarity, 0.005, ores, chances, dims);

    val recipe = AssemblyRecipe.create(function(container) {
        for i, entry in ores {
            val ore = oreDict.get(entry);
            if (!isNull(ore)) {
                // Multiplying the ore allows us to display the item chance
                if (!isNull(ore.firstItem)) {
                    container.addItemOutput("item_output" ~ i, ore.firstItem * (chances[i] * 100));
                }else{
                    container.addItemOutput("item_output" ~ i, <minecraft:stone> * (chances[i] * 100));
                }
            }
        }
    });


    var locations = "Generates in the ";
    var dimNames as string[] = [] as string[];
    var dim_items as IIngredient = dim_item_hints[dims[0]];

    for i, dim in dims {
        dimNames += dimensionIdentifier[dim];
        dim_items = dim_items | dim_item_hints[dim];
    }

    // A basic enumeration function, includes oxford comma
    if (dimNames.length == 1) locations = locations ~ dimNames[0];
    else if (dimNames.length == 2) locations = locations ~ dimNames[0] ~ " and " ~ dimNames[1];
    else {
        for i, dim in dimNames {
            locations = locations ~ dim;
            if (i != dimNames.length - 1) {
                locations = locations ~ ", ";
                if (i == dimNames.length - 2) locations = locations ~ "and ";
            }
        }
    }

    locations = locations ~ " Dimension";
    if (dimNames.length > 1) locations = locations ~ "s";

    recipe.requireItem("core_sample", <immersiveengineering:coresample>.withTag({
        display:{
            // The § symbol indicates special minecraft formatting
            Name: "§r§c" ~ name,
            Lore: [
                "§r§b" ~ locations,
                "§r§" ~ rarityTable[rarity][0] ~ rarityTable[rarity][1]
            ]
        },
        mineral: name,
    }));
    recipe.requireItem("dim_item", dim_items);

    <assembly:ie_excavator>.addJEIRecipe(recipe);
}

function addFluidReservoir(
        name as string, rarity as int, fluid as ILiquidStack, 
        minSize as int, maxSize as int, replenishRate as int, 
        dims as int[]
    )
{
    print("[ORE_EXCAVATOR] adding reservoir " ~ name);
    Reservoir.registerReservoir(
        name, 
        fluid, 
        minSize, maxSize, replenishRate, 
        rarity, 
        [],// dimBlacklist, 
        dims, 
        [], //string biomeBlacklist, 
        []//string biomeWhitelist
    );

    val recipe = AssemblyRecipe.create(function(container) {
        container.addFluidOutput("fluid", fluid);
        
        container.addItemOutput("item_output0", <minecraft:brown_mushroom>.withTag({
            display:{
                Name: "§r§cMinimum",
                Lore: [
                    "§r§b" ~ scripts.helper.turnNumberToString(minSize) ~ " mb"
                ]
            }
        })); 

        container.addItemOutput("item_output1", <erebus:double_plant:6>.withTag({
            display:{
                Name: "§r§cMaximum",
                Lore: [
                    "§r§b" ~ scripts.helper.turnNumberToString(maxSize) ~ " mb"
                ]
            }
        }));

        container.addItemOutput("item_output2", <biomesoplenty:mushroom:4>.withTag({
            display:{
                Name: "§r§cReplenish Rate",
                Lore: [
                    "§r§b" ~ scripts.helper.turnNumberToString(replenishRate) ~ " mb/tick"
                ]
            }
        }));
    });


    var locations = "Generates in the ";
    var dimNames as string[] = [] as string[];

    for i, dim in dims {
        dimNames += dimensionIdentifier[dim];
    }

    // A basic enumeration function, includes oxford comma
    if (dimNames.length == 1) locations = locations ~ dimNames[0];
    else if (dimNames.length == 2) locations = locations ~ dimNames[0] ~ " and " ~ dimNames[1];
    else {
        for i, dim in dimNames {
            locations = locations ~ dim;
            if (i != dimNames.length - 1) {
                locations = locations ~ ", ";
                if (i == dimNames.length - 2) locations = locations ~ "and ";
            }
        }
    }

    locations = locations ~ " Dimension";
    if (dimNames.length > 1) locations = locations ~ "s";

    recipe.requireItem("core_sample", <immersiveengineering:coresample>.withTag({
        display:{
            // The § symbol indicates special minecraft formatting
            Name: "§r§c" ~ name,
            Lore: [
                "§r§b" ~ locations,
                "§r§" ~ rarityTable[rarity][0] ~ rarityTable[rarity][1]
            ]
        },
        resType: name,
    }));

    <assembly:ie_excavator>.addJEIRecipe(recipe);
}

// Because the excavator only takes oredict entries, we have to add a unique oredict for every item we want to add


{//overworld & deep dark
    <ore:oreOverworldIron>.add(<minecraft:iron_ore>);
    <ore:oreOverworldCopper>.add(<thermalfoundation:ore>);
    <ore:oreOverworldTin>.add(<thermalfoundation:ore:1>);
    <ore:oreOverworldAluminum>.add(<thermalfoundation:ore:4>);
    <ore:oreOverworldNickel>.add(<thermalfoundation:ore:5>);
    <ore:oreOverworldZinc>.add(<contenttweaker:zinc_ore>);
    <ore:oreOverworldAntimony>.add(<contenttweaker:antimony_ore>);

    <ore:oreOverworldBauxite>.add(<immersiveengineering:ore:1>);

    <ore:oreOverworldCobalt>.add(<netherendingores:ore_other_1:4>);
    <ore:oreOverworldArdite>.add(<netherendingores:ore_other_1:2>);

    <ore:oreOverworldGold>.add(<minecraft:gold_ore>);
    <ore:oreOverworldSilver>.add(<thermalfoundation:ore:2>);
    <ore:oreOverworldLead>.add(<thermalfoundation:ore:3>);
    <ore:oreOverworldOsmium>.add(<mekanism:oreblock>);

    <ore:oreOverworldPlatinum>.add(<thermalfoundation:ore:6>);
    <ore:oreOverworldIridium>.add(<thermalfoundation:ore:7>);
    <ore:oreOverworldTitanium>.add(<contenttweaker:titanium_ore>);
    <ore:oreOverworldTungsten>.add(<contenttweaker:tungsten_ore>);
    <ore:oreOverworldUranium>.add(<immersiveengineering:ore:5>);
    <ore:oreOverworldYellorium>.add(<bigreactors:oreyellorite>);

    <ore:oreOverworldChrome>.add(<contenttweaker:chrome_ore>);
    <ore:oreOverworldNeodymium>.add(<contenttweaker:neodymium_ore>);
    <ore:oreOverworldGallium>.add(<contenttweaker:gallium_ore>);
    <ore:oreOverworldOrichalcum>.add(<contenttweaker:orichalcum_ore>);

    <ore:oreOverworldCoal>.add(<minecraft:coal_ore>);
    <ore:oreOverworldRedstone>.add(<minecraft:redstone_ore>);
    <ore:oreOverworldElectrotine>.add(<contenttweaker:electrotine_ore>);

    <ore:oreOverworldDiamond>.add(<minecraft:diamond_ore>);
    <ore:oreOverworldLapis>.add(<minecraft:lapis_ore>);
    <ore:oreOverworldQuartz>.add(<mysticalworld:quartz_ore>);
    <ore:oreOverworldCertusQuartz>.add(<appliedenergistics2:quartz_ore>);
    <ore:oreOverworldChargedCertusQuartz>.add(<appliedenergistics2:charged_quartz_ore>);
    <ore:oreOverworldBlackQuartz>.add(<actuallyadditions:block_misc:3>);
    <ore:oreOverworldGravitite>.add(<netherendingores:ore_other_1:7>);

    //taiga
    <ore:oreOverworldKarmesine>.add(<taiga:karmesine_ore>);
    <ore:oreOverworldVibranium>.add(<taiga:vibranium_ore>);

    //moretcon
    <ore:oreOverworldGarstone>.add(<moretcon:oregarstone>);

    //bop
    <ore:oreOverworldRuby>.add(<biomesoplenty:gem_ore:1>);
    <ore:oreOverworldTopaz>.add(<biomesoplenty:gem_ore:3>);
    <ore:oreOverworldAmber>.add(<biomesoplenty:gem_ore:7>);
    <ore:oreOverworldPeroidot>.add(<biomesoplenty:gem_ore:2>);
    <ore:oreOverworldMalachite>.add(<biomesoplenty:gem_ore:5>);
    <ore:oreOverworldSapphire>.add(<biomesoplenty:gem_ore:6>);
    <ore:oreOverworldTanzanite>.add(<biomesoplenty:gem_ore:4>);



    //other
    <ore:oreMagicalCopper>.add(<mysticalworld:copper_ore>);
    <ore:oreMagicalTin>.add(<mekanism:oreblock:2>);
    //<ore:oreMagicalCopper>.add(<minecraft:diamond_ore>);

    <ore:orePoorIron>.add(<contenttweaker:poor_iron_ore>);
}
{//erebus
    <ore:oreErebusCoal>.add(<erebus:ore_coal>);
    <ore:oreErebusIron>.add(<erebus:ore_iron>);
    <ore:oreErebusGold>.add(<erebus:ore_gold>);
    <ore:oreErebusLead>.add(<erebus:ore_lead>);
    <ore:oreErebusTin>.add(<erebus:ore_tin>);
    <ore:oreErebusSilver>.add(<erebus:ore_silver>);
    <ore:oreErebusAluminum>.add(<erebus:ore_aluminium>);

    <ore:oreErebusJade>.add(<erebus:ore_jade>);
    <ore:oreErebusMalachite>.add(<erebus:ore_copper>);
    <ore:oreErebusLapis>.add(<erebus:ore_lapis>);
    <ore:oreErebusEmerald>.add(<erebus:ore_emerald>);
    <ore:oreErebusQuartz>.add(<erebus:ore_quartz>);
    <ore:oreErebusPetrifiedQuartz>.add(<erebus:ore_petrified_quartz>);
    <ore:oreErebusDiamond>.add(<erebus:ore_diamond>);
    <ore:oreErebusEncrustedDiamond>.add(<erebus:ore_encrusted_diamond>);

    <ore:oreErebusTemple>.add(<erebus:ore_temple>);
    <ore:oreErebusGneiss>.add(<erebus:ore_gneiss>);
    <ore:oreErebusFossil>.add(<erebus:ore_fossil>);
    <ore:oreErebusWood>.add(<erebus:ore_petrified_wood>);

    <ore:blockErebusAmber>.add(<erebus:amber>);
    <ore:blockErebusGneiss>.add(<erebus:gneiss>);

    <ore:erebusDutchCapMushroom>.add(<erebus:dutch_cap_mushroom>);
    <ore:erebusGrandmasShoesMushroom>.add(<erebus:grandmas_shoes_mushroom>);
    <ore:erebusDarkCappedMushroom>.add(<erebus:dark_capped_mushroom>);
    <ore:erebusKaizersFingersMushroom>.add(<erebus:kaizers_fingers_mushroom>);
    <ore:erebusSarcasticCzechMushroom>.add(<erebus:sarcastic_czech_mushroom>);

    <ore:oreErebusFlolit>.add(<contenttweaker:flolit_ore>);
}
{//atum
    <ore:oreAtumCoal>.add(<atum:coal_ore>);
    <ore:oreAtumIron>.add(<atum:iron_ore>);
    <ore:oreAtumGold>.add(<atum:gold_ore>);
    <ore:oreAtumRedstone>.add(<atum:redstone_ore>);
    <ore:oreAtumLapis>.add(<atum:lapis_ore>);
    <ore:oreAtumDiamond>.add(<atum:diamond_ore>);
    <ore:oreAtumEmerald>.add(<atum:emerald_ore>);
    <ore:oreAtumRelic>.add(<atum:relic_ore>);

    <ore:oreAtumLead>.add(<contenttweaker:atum_lead_ore>);
    <ore:oreAtumZinc>.add(<contenttweaker:atum_sphalerite_ore>);

    <ore:strangeSand>.add(<atum:sand>);
    <ore:oreAtumBone>.add(<atum:bone_ore>);

    <ore:oreGodshard>.add(<contenttweaker:atum_godshardium_ore>);
}
{//nether
    <ore:oreHellIron>.add(<netherendingores:ore_nether_vanilla:4>);
    <ore:oreHellCopper>.add(<netherendingores:ore_nether_modded_1:1>);
    <ore:oreHellTin>.add(<netherendingores:ore_nether_modded_1:8>);

    <ore:oreHellNickel>.add(<netherendingores:ore_nether_modded_1:5>);
    <ore:oreHellZinc>.add(<netherendingores:ore_nether_modded_2>);
    <ore:oreHellAluminum>.add(<netherendingores:ore_nether_modded_1>);

    <ore:oreHellCobalt>.add(<tconstruct:ore>);
    <ore:oreHellArdite>.add(<tconstruct:ore:1>);

    <ore:oreHellGold>.add(<netherendingores:ore_nether_vanilla:3>);
    <ore:oreHellSilver>.add(<netherendingores:ore_nether_modded_1:7>);
    <ore:oreHellOsmium>.add(<netherendingores:ore_nether_modded_1:11>);
    <ore:oreHellLead>.add(<netherendingores:ore_nether_modded_1:3>);

    <ore:oreHellUranium>.add(<netherendingores:ore_nether_modded_1:12>);
    //<ore:oreHell>.add();

    <ore:oreHellQuartz>.add(<minecraft:quartz_ore>);
    <ore:oreHellCertus>.add(<netherendingores:ore_nether_modded_1:9>);
}
{//aether
    <ore:oreAetherAmbrosium>.add(<aether_legacy:ambrosium_ore>);
    <ore:oreAetherZanite>.add(<aether_legacy:zanite_ore>);
    <ore:oreAetherGravitite>.add(<aether_legacy:gravitite_ore>);

    <ore:oreOverworldArkenium>.add(<netherendingores:ore_other_1:9>);
}
<ore:glowshroom>.add(<quark:glowshroom>);
{//end
    <ore:oreEndBiotite>.add(<quark:biotite_ore>);

    <ore:oreTheendIron>.add(<netherendingores:ore_end_vanilla:4>);
    <ore:oreTheendCopper>.add(<netherendingores:ore_end_modded_1:1>);
    <ore:oreTheendTin>.add(<netherendingores:ore_end_modded_1:8>);

    <ore:oreTheendNickel>.add(<netherendingores:ore_end_modded_1:5>);
    <ore:oreTheendZinc>.add(<netherendingores:ore_end_modded_2>);
    <ore:oreTheendAluminum>.add(<netherendingores:ore_end_modded_1>);

    <ore:oreTheendCobalt>.add(<netherendingores:ore_other_1:5>);
    <ore:oreTheendArdite>.add(<netherendingores:ore_other_1:3>);

    <ore:oreTheendGold>.add(<netherendingores:ore_end_vanilla:3>);
    <ore:oreTheendSilver>.add(<netherendingores:ore_end_modded_1:7>);
    <ore:oreTheendOsmium>.add(<netherendingores:ore_end_modded_1:11>);
    <ore:oreTheendLead>.add(<netherendingores:ore_end_modded_1:3>);

    <ore:oreTheendOsmium>.add(<netherendingores:ore_end_modded_1:11>);
}
var mil as int = 1000000;

{//overworld
    addExcavator("OW Iron", 30, ["oreOverworldIron", "oreOverworldNickel"], [0.8, 0.2], [0, -11325]);
    addExcavator("OW Copper", 30, ["oreOverworldCopper", "oreOverworldGold"], [0.8, 0.2], [0, -11325]);
    addExcavator("OW Tin", 30, ["oreOverworldTin", "oreOverworldSilver"], [0.8, 0.2], [0, -11325]);
    addExcavator("OW Nickel", 30, ["oreOverworldNickel", "oreOverworldIron", "oreOverworldPlatinum"], [0.75, 0.2, 0.05], [0, -11325]);
    addExcavator("OW BauxiteVein", 20, ["oreOverworldBauxite", "oreOverworldAluminum", "oreOverworldGallium"], [0.78, 0.2, 0.02], [0, -11325]);
    addExcavator("OW Aluminum", 20, ["oreOverworldAluminum", "oreOverworldBauxite", "oreOverworldGallium"], [0.78, 0.2, 0.02], [0, -11325]);

    addExcavator("OW Karmesine", 20, ["oreOverworldKarmesine", "oreOverworldCopper", "oreOverworldRedstone"], [0.65, 0.2, 0.15], [0, -11325]);
    addExcavator("OW Ovium", 20, ["oreOvium", "oreOverworldLapis"], [0.85, 0.15], [0, -11325]);
    addExcavator("OW Jauxum", 20, ["oreJauxum", "oreOverworldUranium"], [0.98, 0.02], [0, -11325]);
    

    addExcavator("OW Gold", 20, ["oreOverworldGold", "blockGlowstone"], [0.9, 0.1], [0, -11325]);
    addExcavator("OW Silver", 20, ["oreOverworldSilver", "oreOverworldGalena"], [0.9, 0.1], [0, -11325]);
    addExcavator("OW Lead", 20, ["oreOverworldLead", "oreOverworldGalena"], [0.9, 0.1], [0, -11325]);
    addExcavator("OW Osmium", 20, ["oreOverworldOsmium", "oreOverworldLapis"], [0.95, 0.05], [0, -11325]);

    addExcavator("OW Galena", 20, ["oreOverworldGalena", "oreOverworldSilver", "oreOverworldLead"], [0.6, 0.2, 0.2], [0, -11325]);
    addExcavator("OW Lesmium", 20, ["oreOverworldOsmium", "oreOverworldLead"], [0.5, 0.5], [0, -11325]);

    addExcavator("OW Electrum", 20, ["oreOverworldGold", "oreOverworldSilver", "oreOverworldElectrotine"], [0.45, 0.45, 0.1], [0, -11325]);

    addExcavator("OW Coal1", 30, ["oreOverworldCoal"], [1], [0, -11325]);
    addExcavator("OW Coal2", 20, ["oreOverworldCoal", "oreOverworldDiamond"], [0.99, 0.01], [0, -11325]);
    addExcavator("OW Coal3", 20, ["oreOverworldCoal", "oreOverworldDiamond"], [0.95, 0.05], [0, -11325]);
    addExcavator("OW Redstone", 20, ["oreOverworldRedstone", "oreOverworldRuby"], [0.97, 0.03], [0, -11325]);

    addExcavator("OW Lapis1", 20, ["oreOverworldLapis", "oreOverworldElectrotine", "dustSulfur"], [0.85, 0.1, 0.05], [0, -11325]);
    addExcavator("OW Lapis2", 20, ["oreOverworldLapis", "oreOverworldCertusQuartz"], [0.85, 0.15], [0, -11325]);
    addExcavator("OW Quartz", 10, ["oreOverworldQuartz", "oreOverworldCertusQuartz", "oreOverworldBlackQuartz"], [0.65, 0.3, 0.05], [0, -11325]);
    addExcavator("OW Certus Quartz", 10, ["oreOverworldCertusQuartz", "oreOverworldChargedCertusQuartz", "oreOverworldBlackQuartz"], [0.65, 0.25, 0.1], [0, -11325]);
    
    addExcavator("OW Amber and Amber", 10, ["oreOverworldAmber", "blockErebusAmber"], [0.75, 0.25], [0, -11325]);

    addExcavator("OW Titanium and Garbage", 5, ["oreOverworldTitanium", "oreOverworldSapphire", "oreOverworldNeodymium", "oreOverworldVibranium"], [0.90, 0.07, 0.02, 0.01], [0, -11325]);

    addExcavator("OW Chrome", 10, ["oreOverworldChrome", "oreOverworldRuby", "oreOverworldRedstone"], [0.8, 0.1, 0.1], [0, -11325]);

    addFluidReservoir("OW Oil", 35, <liquid:oil>, 5*mil, 10*mil, 6, [0, -11325, 7]);
    addFluidReservoir("OW Rich Oil", 5, <liquid:oil>, 50*mil, 100*mil, 30, [0, -11325, 7]);
    addFluidReservoir("OW Lava", 25, <liquid:lava>, 5*mil, 10*mil, 6, [0]);

    addFluidReservoir("OW Sea Water", 25, <liquid:sea_water>, 5*mil, 10*mil, 6, [0]);
    addFluidReservoir("OW Mana", 5, <liquid:mana>, mil, 3*mil, 0, [0]);
}
{//erebus
    addExcavator("Erebus Raw Steel Vein", 30, ["oreErebusIron", "oreGneiss", "oreErebusCoal"], [0.7, 0.05, 0.15], [66, -11325]);
    addExcavator("Erebus Malachite", 30, ["oreErebusMalachite", "oreErebusJade", "oreErebusTin"], [0.7, 0.2, 0.1], [66, -11325]);
    addExcavator("Erebus Jade", 20, ["oreErebusJade", "oreErebusFlolit"], [0.8, 0.2], [66, -11325]);
    addExcavator("Erebus Flolit", 10, ["oreErebusFlolit", "oreErebusIron", "oreErebusSilver"], [0.7, 0.2, 0.1], [66, -11325]);
    addExcavator("Erebus Coal", 30, ["oreErebusCoal", "oreErebusDiamond", "oreErebusEncrustedDiamond"], [0.9, 0.07, 0.03], [66, -11325]);
    addExcavator("Erebus Diamond", 10, ["oreErebusCoal", "oreErebusDiamond", "oreErebusEncrustedDiamond"], [0.3, 0.6, 0.1], [66, -11325]);
    addExcavator("Erebus Lead", 20, ["oreErebusLead", "oreErebusSilver", "oreErebusQuartz"], [0.45, 0.45, 0.1], [66, -11325]);
    addExcavator("Erebus Fossil", 10, ["oreErebusFossil", "oreErebusFlolit", "oreErebusWood"], [0.85, 0.1, 0.05], [66, -11325]);
    addExcavator("Erebus Temple", 5, ["oreErebusTemple", "oreErebusLead", "oreErebusQuartz"], [0.75, 0.15, 0.1], [66, -11325]);
    
    addExcavator("Erebus Petrified", 5, ["oreErebusWood", "oreErebusPetrifiedQuartz"], [0.75, 0.25], [66, -11325]);
    addExcavator("Erebus Quartz", 15, ["oreErebusPetrifiedQuartz", "oreErebusQuartz"], [0.35, 0.65], [66, -11325]);

    addExcavator("Erebus SLAm", 10, ["oreErebusSilver", "oreErebusLapis", "oreOverworldAmber", "blockErebusAmber"], [0.5, 0.15, 0.25, 0.1], [66, -11325]);

    addFluidReservoir("Erebus Bugs", 10, <liquid:bugs>, 10000, 100000, 1, [66, -11325]);
    addFluidReservoir("Erebus Rich Mud", 20, <liquid:claymud>, 3 * mil, 7 * mil, 6, [66, -11325]);
    addFluidReservoir("Erebus Tar", 30, <liquid:tar>, mil, 5 * mil, 4, [66, -11325]);
    addFluidReservoir("Erebus Formic Acid", 20, <liquid:formic_acid>, mil, 3 * mil, 0, [66, -11325]);
    addFluidReservoir("Erebus Flolit Oil", 15, <liquid:flolit_oil>, 2 * mil, 5 * mil, 0, [66, -11325]);
}
{//atum
    addExcavator("Atum Coal", 25, ["oreAtumCoal", "oreAtumDiamond", "oreAtumEmerald"], [0.8, 0.15, 0.05], [17, -11325]);
    addExcavator("Atum Diamond", 5, ["oreAtumDiamond", "oreAtumCoal", "oreAtumEmerald"], [0.7, 0.2, 0.1], [17, -11325]);
    addExcavator("Atum Magnetite", 25, ["oreAtumIron", "oreAtumGold"], [0.85, 0.15], [17, -11325]);
    addExcavator("Atum Lapis", 10, ["oreAtumLapis", "oreAtumIron"], [0.7, 0.3], [17, -11325]);
    addExcavator("Atum Redstone", 15, ["oreAtumRedstone", "oreAtumBone", "strangeSand"], [0.75, 0.20, 0.05], [17, -11325]);
    addExcavator("Atum Gold", 15, ["oreAtumGold", "oreAtumRelic", "strangeSand"], [0.65, 0.25, 0.1], [17, -11325]);
    addExcavator("Atum Relic", 15, ["oreAtumRelic", "oreAtumGold", "strangeSand"], [0.75, 0.15, 0.1], [17, -11325]);
    //addExcavator("Atum Oil", 15, ["oreClathrateOilSand", "sand"], [0.9, 0.1], [17, -11325]);
    addExcavator("Atum Sphalerite", 10, ["oreAtumZinc", "oreAtumLead"], [0.8, 0.2], [17, -11325]);
    addExcavator("Atum Porphyry", 5, ["stonePorphyry", "oreGodshard"], [0.9, 0.1], [17, -11325]);
    addExcavator("Atum Topaz", 15, ["oreAtumGold", "oreOverworldTopaz"], [0.5, 0.5], [17, -11325]);

    addFluidReservoir("Atum Water", 35, <liquid:water>, mil, 2*mil, 0, [17]);
    addFluidReservoir("Atum Oil", 25, <liquid:crude_oil>, mil, 2*mil, 4, [17, -11325]);
    addFluidReservoir("Atum Rich Oil", 5, <liquid:crude_oil>, 10 * mil, 25*mil, 12, [17, -11325]);
    addFluidReservoir("Atum Quicksand", 5, <liquid:sand>, mil, 2*mil, 4, [17, -11325]);
    addFluidReservoir("Atum Deep Water", 5, <liquid:desert_water>, 10000, 200000, 0, [17, -11325]);
}
{//nether
    addExcavator("Nether Iron", 30, ["oreHellIron", "oreHellNickel"], [0.8, 0.2], [-1, -11325]);
    addExcavator("Nether Copper", 30, ["oreHellCopper", "oreHellGold"], [0.8, 0.2], [-1, -11325]);
    addExcavator("Nether Tin", 30, ["oreHellTin", "oreHellSilver"], [0.8, 0.2], [-1, -11325]);
    
    addExcavator("Nether Gold", 30, ["oreHellGold", "oreCincinnasite"], [0.8, 0.2], [-1, -11325]);
    addExcavator("Nether Cincinnasite", 20, ["oreCincinnasite", "oreHellGold"], [0.8, 0.2], [-1, -11325]);
    addExcavator("Netherite", 10, ["oreNetherite", "oreCincinnasite", "oreHellRuby"], [0.3, 0.5, 0.2], [-1, -11325]);

    addExcavator("Nether Cobalt", 30, ["oreHellCobalt", "oreHellArdite", "oreNetherite"], [0.7, 0.28, 0.02], [-1, -11325]);
    addExcavator("Nether Ardite", 30, ["oreHellArdite", "oreHellCobalt", "oreNetherite"], [0.7, 0.28, 0.02], [-1, -11325]);

    addExcavator("Nether Valyrium", 25, ["oreValyrium", "orePrometheum", "oreHellArdite"], [0.8, 0.15, 0.05], [-1, -11325]);
    addExcavator("Nether Hallowsite", 20, ["oreHallowsite", "orePrometheum", "oreNetherite"], [0.8, 0.15, 0.05], [-1, -11325]);
    addExcavator("Nether Prometheum", 20, ["orePrometheum", "oreHallowsite", "oreValyrium"], [0.8, 0.1, 0.1], [-1, -11325]);

    addExcavator("Nether Laac Vein", 10, ["denseOreHellLead", "oreHellArdite", "oreHellAmbrosium", "oreCaelumite"], [0.40, 0.40, 0.01, 0.19], [-1, -11325]);
    addExcavator("Nether UCE Vein", 10, ["oreHellUranium", "oreCaelumite", "oreErythynite"], [0.50, 0.40, 0.1], [-1, -11325]);


    addExcavator("Nether Quartz", 30, ["oreHellQuartz", "oreHellCertus", "oreCincinnasite"], [0.45, 0.45, 0.1], [-1, -11325]);
    addExcavator("Nether Kasai", 20, ["oreKasai", "oreHellCertus"], [0.8, 0.2], [-1, -11325]);


    addFluidReservoir("Nether Lava", 50, <liquid:lava>, 10*mil, 15*mil, 10, [-1]);
    addFluidReservoir("Nether Glowstone", 10, <liquid:glowstone>, mil, 2*mil, 0, [-1]);
    addFluidReservoir("Nether Tasty Lava", 15, <liquid:tasty_lava>, mil, 5*mil, 2, [-1]);
    addFluidReservoir("Nether Lava Residue", 15, <liquid:lava_residue>, 10*mil, 15*mil, 2, [-1]);
    addFluidReservoir("Nether Magma", 25, <liquid:magma_fluid>, 10*mil, 15*mil, 3, [-1]);
}


{//twilight
    addExcavator("Twilight Trollstein", 15, ["oreTrollsteinn", "oreOverworldIron", "oreOverworldNickel", "oreOxideNickel"], [0.65, 0.15, 0.15, 0.05], [7, -11325]);
    addExcavator("Twilight Redstone", 15, ["oreOverworldRedstone", "oreOverworldGarstone"], [0.95, 0.05], [7, -11325]);

    addExcavator("Twilight Garstone", 5, ["oreOverworldGarstone", "oreOverworldRuby"], [0.9, 0.1], [7, -11325]);

    addExcavator("Twilight Trollstein 2", 15, ["oreTrollsteinn", "oreOverworldTopaz"], [0.9, 0.1], [7, -11325]);
    addExcavator("Twilight Topaz", 15, ["oreOverworldTopaz", "oreTrollsteinn"], [0.8, 0.2], [7, -11325]);

    
    addExcavator("Twilight Bismuth", 5, ["oreBismuth", "oreOverworldIron"], [0.8, 0.2], [7, -11325]);

    addFluidReservoir("Twilight Mana", 10, <liquid:mana>, 2*mil, 5*mil, 3, [7]);
    addFluidReservoir("Twilight Lava", 20, <liquid:lava>, 2*mil, 5*mil, 3, [7]);
    addFluidReservoir("Twilight Pure Water", 20, <liquid:pure_water>, 2*mil, 5*mil, 3, [7]);
}

//aether
addExcavator("Aether Ambrosium", 25, ["oreAetherAmbrosium", "aercloudGold", "holystone"], [0.7, 0.2, 0.1], [4, -11325]);
addExcavator("Aether Zanite", 25, ["oreAetherZanite", "oreAetherAmbrosium"], [0.75, 0.25], [4, -11325]);
addExcavator("Aether Gravitie", 25, ["oreAetherGravitite", "holystone"], [0.9, 0.1], [4, -11325]);
addExcavator("Aether Icestone", 20, ["icestone", "aercloudCold", "aercloudBlue"], [0.7, 0.2, 0.1], [4, -11325]);

addExcavator("Aether Poor Arkenium", 10, ["oreAetherZanite", "oreAetherAmbrosium", "oreOverworldArkenium"], [0.6, 0.2, 0.2], [4]);
addExcavator("Aether Rich Arkenium", 1, ["oreOverworldArkenium"], [1.0], [4, -11325]);

addFluidReservoir("Aether Pure Water", 35, <liquid:pure_water>, 10*mil, 15*mil, 30, [4, -11325]);
addFluidReservoir("Aether Skyroot Oil", 20, <liquid:skyroot>, 5*mil, 10*mil, 10, [4, -11325]);
addFluidReservoir("Aether Rich Skyroot Oil", 5, <liquid:skyroot>, 25*mil, 50*mil, 100, [4, -11325]);
addFluidReservoir("Aether Holy Water", 20, <liquid:holy_water>, mil, 10*mil, 10, [4, -11325]);

addFluidReservoir("Aether Mana", 10, <liquid:mana>, 2*mil, 5*mil, 3, [4]);

//end
addExcavator("End Uranium+", 1, ["oreTheendUranium", "oreTheendEmerald", "oreTheendPeridot", "oreTheendElectrotine"], [0.6, 0.2, 0.1, 0.1], [1]);

//deepdark
addFluidReservoir("Deepdark Mana", 15, <liquid:mana>, 5 * mil, 10*mil, 12, [-11325]);
addFluidReservoir("Deepdark Ocean Water", 15, <liquid:ocean_water>, 15 * mil, 20*mil, 12, [-11325]);
//addFluidReservoir("Deepdark Dark Catalyst", 5, <liquid:dark_catalyst>, 50 * 1000, 300 * 1000, 4, [-11325]);
