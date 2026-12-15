// ############################################################################
// TEMPLATE: noble_houses.nut   (from Deus Lo Vult: Ascendance, M2EX, Dec 2026)
// Category: characters
//
// WHAT IT DOES
//   Every realm with a known ruling family gets a house trait for the men of its family tree. Each quarter
//   the ruler's kin hold the higher level (Ruling House) and a house that loses the throne drops back. It
//   also sets event counters on calendar years, so EDCT triggers can open things by date at any number of
//   turns a year (DLVA uses it to open the Franciscan and Dominican orders in 1209 and 1216).
//
// NOT YET TESTED IN GAME
//   Written on 15 Dec 2026. Checked by a Quirrel syntax check only. Least certain: CharacterRecord.addTrait
//   on records that are not on the map, and ::game.setEventCounter.
//
// CHANGE THESE FOR YOUR MOD
//   FACTION_HOUSE (faction -> house key), HOUSES (every house key), OPENS (counter, year).
//   For each house add a two-level trait to export_descr_character_traits.txt, before the first Trigger:
//       Trait DLVA_House_capet
//           Characters family
//           Level DLVA_House_capet_1          ; House of Capet
//               Threshold  1
//               Effect Influence  1
//           Level DLVA_House_capet_2          ; Ruling House of Capet
//               Threshold  2
//               Effect Influence  2
//               Effect PersonalSecurity  1
//   and a trigger at the end so sons inherit it:
//       Trigger dlva_house_capet_heir
//           WhenToTest CharacterComesOfAge
//           Condition FatherTrait DLVA_House_capet >= 1
//                 and Trait DLVA_House_capet < 1
//           Affects DLVA_House_capet  1  Chance  100
//   with the text keys (name, _desc, _effects_desc per level) in export_VnVs.txt.
//   Rename the dlva_ prefix, log prefix and console names to your own.
//
// LOAD
//   Copy to <Medieval II Total War>\script\modules\ (game root). See README, How to load a module.
//
// HOOKS:  onQuarter (from 01_event_engine); campaignTick (boot only)
//
// M2EX API USED
//   .addTrait, .characterRecord, .characterRecordCount, .fullName, .isAlive, .isFamilyMember, .isMale,
//   .leader, .traitLevel, ::events.on, ::game.eventCounter, ::game.setEventCounter, ::Campaign.current
//
// DEPENDS ON / SHARES:  ::dlvaInc (01_event_engine)
// ############################################################################
// ============================================================================
// DLVA noble houses (Claude, 2026-12-15; idea from Bellum Crucis 7 by the MTW
// Italia team, written new for DLVA).
// Every realm with a known ruling family in 1180 has a house trait,
// DLVA_House_<house> in export_descr_character_traits. At the first quarter of
// a campaign this script gives the trait (level 1) to every living man of the
// faction's family tree. After that the EDCT passes it from father to son when
// the son comes of age. Each quarter the men who share the ruler's house hold
// level 2, the Ruling House; a man whose house loses the throne drops to
// level 1. A son-in-law who takes the throne brings his own house, or none.
// It also opens the monastic orders founded after 1180 (Franciscans 1209,
// Dominicans 1216) by setting event counter dlva_order_<order>_open once the
// calendar year is reached, so the dates hold at any number of turns a year.
// Console: sq ::dlva_houses_probe("england")   Log: "[HOUSES]".
// State: ::persistent.dlvaInc.ns.houses
// ============================================================================

local P = "[HOUSES] "
local function log(m) { try { println(P + m) } catch (e) {} }

local FACTION_HOUSE = {
    england = "plantagenet",
    france = "capet",
    byzantine_empire = "komnenos",
    ayyubids = "ayyubid"
    // TEMPLATE-DATA: 82 more realms removed from the DLVA build; add yours: faction = "house key"
}
local HOUSES = [
    "plantagenet",
    "capet",
    "komnenos",
    "ayyubid"
    // TEMPLATE-DATA: one entry per house trait
]

// event counter, calendar year it is set in
local OPENS = [
    ["dlva_order_franciscan_open", 1209],
    ["dlva_order_dominican_open", 1216]
    // TEMPLATE-DATA: [event counter, calendar year it opens]; EDCT triggers test I_EventCounter <name> > 0
]

local function I() { return ::dlvaInc }
local function st() { return I().store("houses", { seeded = {} }) }
local function fname(f) { try { return f.name } catch (e) { return "" } }
local function trait(h) { return "DLVA_House_" + h }
local function lvl(r, t) { try { local v = r.traitLevel(t); return v == null ? 0 : v } catch (e) { return 0 } }
local function living(r) { try { return r != null && r.isAlive } catch (e) { return false } }
local function man(r) { try { return r.isMale } catch (e) { return false } }
local function kin(r) { try { return r.isFamilyMember } catch (e) { return false } }
local function records(f) {
    local out = [], n = 0
    try { n = f.characterRecordCount } catch (e) {}
    for (local i = 0; i < n; i++) {
        local r = null
        try { r = f.characterRecord(i) } catch (e) {}
        if (living(r) && man(r)) out.append(r)
    }
    return out
}
local function houseOf(r, first) {
    if (first != null && lvl(r, trait(first)) > 0) return first
    foreach (h in HOUSES) if (lvl(r, trait(h)) > 0) return h
    return null
}
local function seed(f, h) {
    local n = 0
    foreach (r in records(f)) {
        if (!kin(r) || houseOf(r, h) != null) continue
        local ok = false
        try { ok = r.addTrait(trait(h), 1) } catch (e) {}
        if (ok) n++
    }
    return n
}
local function rule(f, h) {
    local lead = null
    try { lead = f.leader } catch (e) {}
    local ruling = living(lead) ? houseOf(lead, h) : null
    foreach (r in records(f)) {
        local mine = houseOf(r, ruling != null ? ruling : h)
        if (mine == null) continue
        local want = mine == ruling ? 2 : 1
        if (lvl(r, trait(mine)) != want) try { r.addTrait(trait(mine), want) } catch (e) {}
    }
}
local function counter(n) { try { local v = ::game.eventCounter(n); return v == null ? 0 : v } catch (e) { return 0 } }
local function opens(q) {
    local year = q / 4
    foreach (o in OPENS) {
        if (year < o[1] || counter(o[0]) > 0) continue
        local ok = false
        try { ::game.setEventCounter(o[0], 1); ok = true } catch (e) {}
        if (!ok) try { ::Campaign.current().setEventCounter(o[0], 1); ok = true } catch (e) {}
        log(o[0] + (ok ? " set in " + year : " could not be set"))
    }
}
local function step(q) {
    try { opens(q) } catch (e) { log("opens: " + e) }
    local s = st()
    foreach (f in I().factions()) {
        local n = fname(f)
        if (!(n in FACTION_HOUSE)) continue
        local h = FACTION_HOUSE[n]
        try {
            if (!(n in s.seeded)) { s.seeded[n] <- q; local k = seed(f, h); if (k > 0) log(n + ": " + k + " of the house of " + h) }
            rule(f, h)
        } catch (e) { log(n + ": " + e) }
    }
}

local BOOT = { done = false }
local function boot() {
    if (BOOT.done || !("dlvaInc" in getroottable())) return
    BOOT.done = true
    I().onQuarter(step)
    log("registered, " + HOUSES.len() + " houses")
}
boot()
::events.on("campaignTick", function(...) { if (!BOOT.done) try { boot() } catch (e) { log("boot failed: " + e) } })

::dlva_houses_probe <- function(name) {
    local f = null
    foreach (x in I().factions()) if (fname(x) == name) f = x
    if (f == null) { log("no faction " + name); return }
    local h = (name in FACTION_HOUSE) ? FACTION_HOUSE[name] : null
    foreach (r in records(f)) {
        local mine = houseOf(r, h)
        try { log(r.fullName + ": " + (mine == null ? "no house" : mine + " " + lvl(r, trait(mine)))) } catch (e) {}
    }
}
log("loaded")
