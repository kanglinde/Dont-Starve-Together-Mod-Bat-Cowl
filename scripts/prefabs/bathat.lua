local assets = 
{
    Asset("ANIM", "anim/hat_bat.zip"),
    Asset("ATLAS", "images/inventoryimages/bathat.xml"),
    Asset("IMAGE", "images/inventoryimages/bathat.tex"),
}

local function OnEquip(inst, owner)
    inst.SoundEmitter:PlaySound("dontstarve_DLC003/common/crafted/batmask/on")
    inst.components.fueled:StartConsuming()

    owner:AddTag("bat")
    owner.AnimState:OverrideSymbol("swap_hat", "hat_bat", "swap_hat")
    owner.AnimState:Show("HAT")
    owner.AnimState:Show("HAIR_HAT")
    owner.AnimState:Hide("HAIR_NOHAT")
    owner.AnimState:Hide("HAIR")
    if owner:HasTag("player") then
        owner.AnimState:Hide("HEAD")
        owner.AnimState:Show("HEAD_HAT")
    end
end

local function OnUnequip(inst, owner)
    inst.SoundEmitter:PlaySound("dontstarve_DLC003/common/crafted/batmask/off")
    inst.components.fueled:StopConsuming()

    owner:RemoveTag("bat")
    owner.AnimState:ClearOverrideSymbol("swap_hat")
    owner.AnimState:Hide("HAT")
    owner.AnimState:Hide("HAIR_HAT")
    owner.AnimState:Show("HAIR_NOHAT")
    owner.AnimState:Show("HAIR")
    if owner:HasTag("player") then
        owner.AnimState:Show("HEAD")
        owner.AnimState:Hide("HEAD_HAT")
    end
end

local function fn()
    local inst = CreateEntity()
    inst.entity:AddTransform()
    inst.entity:AddAnimState()
    inst.entity:AddSoundEmitter()
    inst.entity:AddNetwork()

    MakeInventoryPhysics(inst)
    MakeInventoryFloatable(inst)

    inst.AnimState:SetBank("bathat")
    inst.AnimState:SetBuild("hat_bat")
    inst.AnimState:PlayAnimation("anim")

    inst:AddTag("hat")
    inst:AddTag("nightvision")
    -- inst:AddTag("goggles")
    inst:AddTag("batvision")

    inst.entity:SetPristine()

    if not TheWorld.ismastersim then
        return inst
    end

    inst:AddComponent("tradable")

    inst:AddComponent("inspectable")

    inst:AddComponent("inventoryitem")
    inst.components.inventoryitem.atlasname = "images/inventoryimages/bathat.xml"
    inst.components.inventoryitem.imagename = "bathat"

    inst:AddComponent("equippable")
    inst.components.equippable.equipslot = EQUIPSLOTS.HEAD
    inst.components.equippable:SetOnEquip(OnEquip)
    inst.components.equippable:SetOnUnequip(OnUnequip)

    inst:AddComponent("fueled")
    inst.components.fueled.fueltype = FUELTYPE.BLOOD
    inst.components.fueled:InitializeFuelLevel(TUNING.BATHAT_PERISHTIME)
    inst.components.fueled:SetDepletedFn(inst.Remove)
    inst.components.fueled:SetFirstPeriod(TUNING.TURNON_FUELED_CONSUMPTION, TUNING.TURNON_FULL_FUELED_CONSUMPTION)
    inst.components.fueled.accepting = true

    MakeHauntableLaunch(inst)

    return inst
end

return Prefab("bathat", fn, assets)