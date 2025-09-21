GLOBAL.setmetatable(env,{__index=function(t,k) return GLOBAL.rawget(GLOBAL,k) end})

PrefabFiles = { "bathat" }

Assets = {
    Asset("IMAGE", "images/colour_cubes/bat_vision_on_cc.tex"),

    Asset("ATLAS", "images/fx_batsonar.xml"),
    Asset("IMAGE", "images/fx_batsonar.tex"),
    
    Asset("SOUNDPACKAGE", "sound/dontstarve_DLC003.fev"),
    Asset("SOUND", "sound/DLC003_sfx.fsb"),
}

local lan = GetModConfigData("lan")
if lan == "cn" then
    STRINGS.NAMES.BATHAT = "蝙蝠兜帽"
    STRINGS.RECIPE_DESC.BATHAT = "利用声呐的力量。" 
    STRINGS.CHARACTERS.GENERIC.DESCRIBE.BATHAT = "啊，我能通过蝙蝠的眼睛看到东西。"
else
    STRINGS.NAMES.BATHAT = "Cowl"
    STRINGS.RECIPE_DESC.BATHAT = "Harness the power of sonar."
    STRINGS.CHARACTERS.GENERIC.DESCRIBE.BATHAT = "Ah, I can see through the eyes of a bat."
end

TUNING.BATHAT_PERISHTIME = TUNING.TOTAL_DAY_TIME * 2

AddRecipe2("bathat", 
    {Ingredient("batwing", 1), Ingredient("compass", 1), Ingredient("mosquitosack", 2)}, 
    TECH.SCIENCE_TWO,
    {atlas = "images/inventoryimages/bathat.xml", image = "bathat.tex"},
    {"MODS", "LIGHT"}
)

modimport("scripts/AddPostInit")