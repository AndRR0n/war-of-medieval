-- Test Irish roster updates. This module runs after the other roster modules, so it
-- replaces the shared stock Irish records and trims the Scottish records that
-- currently expose ail/mun.
local MOD = "wom_rosters_irish"
local IRISH = { "ail", "mun" }

local function update_unit(id, values)
    local unit = data.raw.land_unit[id]
    if not unit then
        print("wom_rosters_irish: missing land_unit " .. id)
        return
    end

    for key, value in pairs(values) do
        unit[key] = value
    end
end

local function update_pair(base, values)
    for _, faction in ipairs(IRISH) do
        local id = base .. "_" .. faction
        update_unit(id, values)
        local unit = data.raw.land_unit[id]
        if unit then
            -- Each stock record is faction-specific. Restrict it to its own
            -- faction so both copies do not appear in the same roster.
            unit.factions = { faction }
        end
    end
end

-- The four stock pairs keep their original IDs for saves and starting armies.
update_pair("men_at_arms", {
    template = "wom_men_at_arms",
    text_id = MOD .. "_hobelars",
    icon_path = "common/cards/units/wom_irl_hobelars.png",
    cost = 550,
    pop_class = "townsfolk",
    upkeep = 215,
    rounds_to_complete = 1,
    base_soldier_count = 80,
    auto_resolve_strength = 467,
    required_building = { chain = "buaile", level = 1 },
    factions = table.clone(IRISH),
    unit_visual = "mounted_sergeant",
    mount_visual = "horse2",
    defense_skill = 3,
    armor = 4,
    shield = 0,
    morale = 3,
    stamina = 5,
    mass = 1.2,
    drag = 2.5,
    formation_discipline = "low",
    loadouts = {
        {
            right_attachment = "spear_common",
            animation_set = "rider",
            soft_attack = 5,
            hard_attack = 2,
        },
        {
            right_attachment = "arming_sword_common",
            animation_set = "rider",
            soft_attack = 3,
            hard_attack = 2,
        },
    },
    armour_upgrade_visuals = { mail = "mounted_sergeant_upgraded" },
})

update_pair("men_at_arms_dm", {
    template = "wom_men_at_arms_dm",
    text_id = MOD .. "_clan_nobles",
    icon_path = "common/cards/units/wom_irl_clan_nobles.png",
    cost = 700,
    pop_class = "nobles",
    upkeep = 270,
    rounds_to_complete = 2,
    base_soldier_count = 96,
    auto_resolve_strength = 1181,
    required_building = { chain = "castle", level = 3 },
    factions = table.clone(IRISH),
    unit_visual = "men_at_arms_dm_upgraded",
    defense_skill = 6,
    armor = 5,
    shield = 0,
    morale = 9,
    stamina = 3,
    mass = 1.3,
    drag = 2.6,
    formation_discipline = "high",
    loadouts = {
        {
            right_attachment = "arming_sword",
            animation_set = "onehanded_sword",
            soft_attack = 11,
            hard_attack = 6,
        },
    },
    armour_upgrade_visuals = { mail = "men_at_arms_dm_upgraded" },
})

update_pair("longbowmen", {
    text_id = MOD .. "_clan_archers",
    icon_path = "common/cards/units/wom_irl_clan_archers.png",
    cost = 450,
    pop_class = "peasants",
    upkeep = 160,
    rounds_to_complete = 1,
    base_soldier_count = 96,
    auto_resolve_strength = 250,
    required_building = { chain = "market", level = 2 },
    factions = table.clone(IRISH),
    unit_visual = "longbowman",
    ranged_soft_attack = 4,
    ranged_hard_attack = 1,
    can_attack_ranged = true,
    base_accuracy = 7,
    ranged_reload_time = 8,
    ranged_ammo_per_soldier = 20,
    missile = "arrow",
    defense_skill = 1,
    armor = 0,
    shield = 3,
    morale = 3,
    stamina = 3,
    mass = 0.9,
    drag = 2.0,
    formation_discipline = "low",
    loadouts = {
        { right_attachment = "bow", animation_set = "bow" },
        {
            left_attachment = "WoM_buckler",
            right_attachment = "arming_sword_common",
            animation_set = "onehanded_sword_shield",
            soft_attack = 2,
            hard_attack = 1,
        },
    },
    armour_upgrade_visuals = { mail = "longbowman_upgraded" },
})

update_pair("crossbowmen", {
    template = "wom_crossbowmen",
    text_id = MOD .. "_crossbowmen",
    icon_path = "common/cards/units/wom_irl_crossbowmen.png",
    cost = 820,
    pop_class = "townsfolk",
    upkeep = 315,
    rounds_to_complete = 1,
    base_soldier_count = 96,
    auto_resolve_strength = 755,
    required_building = { chain = "market", level = 3 },
    factions = table.clone(IRISH),
    unit_visual = "crossbowman",
    ranged_soft_attack = 6,
    ranged_hard_attack = 10,
    can_attack_ranged = true,
    base_accuracy = 8,
    ranged_reload_time = 14,
    ranged_ammo_per_soldier = 20,
    missile = "crossbowbolt",
    defense_skill = 4,
    armor = 4,
    shield = 0,
    morale = 5,
    stamina = 3,
    mass = 0.9,
    drag = 2.0,
    formation_discipline = "low",
    loadouts = {
        { right_attachment = "crossbow", animation_set = "crossbow" },
        {
            right_attachment = "arming_sword",
            animation_set = "onehanded_sword",
            soft_attack = 4,
            hard_attack = 2,
        },
    },
    armour_upgrade_visuals = { mail = "crossbowman_upgraded" },
})

-- Stock records outside the cut roster: hide from recruitment.
update_unit("spearmen_ail", { factions = {} })
update_unit("spearmen_mun", { factions = {} })
update_unit("halberdiers_ail", { factions = {} })
update_unit("halberdiers_mun", { factions = {} })
update_unit("two_handed_swordsmen_ail", { factions = {} })
update_unit("two_handed_swordsmen_mun", { factions = {} })

local GATES = {
    ["men_at_arms_ail"] = { "buaile", 1 },
    ["men_at_arms_mun"] = { "buaile", 1 },
    ["men_at_arms_dm_ail"] = { "castle", 3 },
    ["men_at_arms_dm_mun"] = { "castle", 3 },
    ["longbowmen_ail"] = { "market", 2 },
    ["longbowmen_mun"] = { "market", 2 },
    ["crossbowmen_ail"] = { "market", 3 },
    ["crossbowmen_mun"] = { "market", 3 },
    [MOD .. "_rabble"] = { "castle", 0 },
    [MOD .. "_clan_warriors"] = { "castle", 2 },
    [MOD .. "_kerns"] = { "farm", 1 },
    [MOD .. "_pikemen"] = { "farm", 2 },
    [MOD .. "_fianna"] = { "farm", 4 },
    [MOD .. "_horse_skirmisher"] = { "buaile", 0 },
    [MOD .. "_light_cavalry_javelins"] = { "buaile", 2 },
    [MOD .. "_slingers"] = { "market", 1 },
    [MOD .. "_galloglass"] = { "buanacht", 0 },
    [MOD .. "_vikings"] = { "port", 0 },
    [MOD .. "_red_branch"] = { "buanacht", 3 },
    [MOD .. "_alban_archers"] = { "farm", 3 },
    [MOD .. "_alban_pikemen"] = { "farm", 3 },
    [MOD .. "_dal_cais"] = { "buanacht", 3 },
    [MOD .. "_marines"] = { "port", 2 },
}

for id, gate in pairs(GATES) do
    local unit = data.raw.land_unit[id]
    if unit then
        unit.required_building = { chain = gate[1], level = gate[2] }
    else
        print("wom_rosters_irish: missing gated land_unit " .. id)
    end
end
