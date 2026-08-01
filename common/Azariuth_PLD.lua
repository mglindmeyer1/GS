-- WAR GearSwap Basic Template
function get_sets()
    sets.precast = {}
    sets.midcast = {}
    sets.aftercast = {}
    sets.idle = {}
    sets.engaged = {}

    -- Fast Cast
    sets.precast.FC = {
        ammo="Impatiens",
        head="Cizin Helm +1",
        neck="Voltsurge Torque",
        ear1="Loquac. Earring",
        ring1="Prolix Ring",
    }

    -- Job Abilities
    sets.precast.JA = {}
    sets.precast.JA['Berserk'] = {body="Pumm. Lorica +3", feet="Agoge Calligae +3"}
    sets.precast.JA['Warcry'] = {head="Agoge Mask +3"}
    sets.precast.JA['Defender'] = {hands="Agoge Mufflers +3"}
    sets.precast.JA['Aggressor'] = {body="Agoge Lorica +3", head="Pummeler's Mask +3"}
    sets.precast.JA['Mighty Strikes'] = {hands="Agoge Mufflers +3"}
    sets.precast.JA["Warrior's Charge"] = {legs="Agoge Cuisses +3"}
    sets.precast.JA["Tomahawk"] = {ammo="Thr. Tomahawk"}

    -- Weaponskills
    sets.precast.WS = {
    head="Sakpata's Helm",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck="Knight Bead Necklace +1",
    waist="Flume Belt",
    left_ear="Mache Earring",
    right_ear="Mache Earring",
    left_ring="Flamma Ring",
    right_ring="Sulevia's Ring",
    back="Moonbeam Cape",
    }

    -- Idle Set
    sets.idle = {

    head="Sakpata's Helm",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck="Knight Bead Necklace +1",
    waist="Flume Belt",
    left_ear="Mache Earring",
    right_ear="Thureous Earring",
    left_ring="Shneddick Ring",
    right_ring="Sulevia's Ring",
    back="Moonbeam Cape",
    }

    -- Engaged Set
    sets.engaged = {
    head="Sakpata's Helm",
    body="Sakpata's Plate",
    hands="Sakpata's Gauntlets",
    legs="Sakpata's Cuisses",
    feet="Sakpata's Leggings",
    neck="Knight Bead Necklace +1",
    waist="Flume Belt",
    left_ear="Mache Earring",
    right_ear="Thureous Earring",
    left_ring="Flamma Ring",
    right_ring="Sulevia's Ring",
    back="Moonbeam Cape",
    }
end

function precast(spell)
    if spell.action_type == 'Magic' then
        equip(sets.precast.FC)
    elseif sets.precast.JA[spell.english] then
        equip(sets.precast.JA[spell.english])
    elseif spell.type == "WeaponSkill" then
        equip(sets.precast.WS)
    end
end

function midcast(spell)
    -- Warrior generally doesn't midcast anything, unless you're subbing for spells
end

function aftercast(spell)
    if player.status == 'Engaged' then
        equip(sets.engaged)
    else
        equip(sets.idle)
    end
end

function status_change(new, old)
    if new == 'Engaged' then
        equip(sets.engaged)
    else
        equip(sets.idle)
    end
end
