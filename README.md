# DLVA script templates for M2EX

Reusable templates of the scripts made, rebuilt, redesigned or repurposed for **Deus Lo Vult: Ascendance**
(DLVA), a Medieval II: Total War mod on M2EX. Shared by T!DEMARCH Studios, December 2026.

**Licence:** MIT (see `LICENSE`). Ideas taken from other mods are credited in `CREDITS.md`.

Every template keeps the working logic and structure of the installed DLVA file. What changed:

- Each `.nut` opens with a **TEMPLATE** block: what it does, what to change, how to load it, the hooks and
  M2EX API it uses, what it depends on, and anything to check.
- Large data tables were cut to **two example entries** and marked `TEMPLATE-DATA` (the DLVA build has
  ~190 factions and ~950 regions; the examples show the shape). Faction and region names left in the
  examples are DLVA's and only illustrate the format.
- The DLVA mod folder name is replaced by `YOUR_MOD_FOLDER`.
- One bug fix while templating: `local_unit_names.nut` called `.find()` on strings (always throws in
  Quirrel); it now uses `.indexof()`.

**Universal rebuilds (16 Dec 2026).** Scripts that were written around DLVA's own campaign are being rebuilt so that
their engine code names no faction, region, date or person. Everything they know sits in a `MODDER DATA` block at
the top of the file, filled with examples from the stock Medieval II 1080 campaign (stock factions, regions,
faiths, cultures and units). Swap in your own rows and the script works for your mod. These files say
"universal version" in their TEMPLATE block.

The modules are **not a drop-in mod**: with the data cut they will run but do little until you fill the tables
for your own factions and regions. They are meant to be read, copied and adapted.

## File names

The files were renamed for this pack to say what they do. In DLVA's own install they carry the old names:

| In this pack | In DLVA |
| --- | --- |
| `00_panel_kit.nut` | `dlva_00_ui_compat.nut` |
| `01_event_engine.nut` | `dlva_01_incidents.nut` |
| `ai_personalities.nut` | `dlva_ai_reigns.nut` |
| `ai_army_templates.nut` | `dlva_ai_armies.nut` |
| `ai_activity_log.nut` | `dlva_ai_watch.nut` |
| `ai_rebel_push.nut` | `dlva_ai_rebelpush.nut` |
| `ai_navy.nut` | `dlva_ai_navy.nut` |
| `nomad_horde.nut` | `dlva_ai_horde.nut` |
| `ai_siege_and_invasion_watch.nut` | `dlva_ai_warwatch.nut` |
| `grain_and_famine.nut` | `dlva_grain.nut` |
| `court_and_crown.nut` | `dlva_crown.nut` |
| `siege_aftermath_and_revolts.nut` | `dlva_settlements.nut` |
| `convoys_mercenaries_border_quarrels.nut` | `dlva_trade_war.nut` |
| `settlement_rule_types.nut` | `dlva_province.nut` |
| `small_realm_income.nut` | `dlva_purse.nut` |
| `faith_leaders_and_holy_wars.nut` | `dlva_faiths.nut` |
| `regional_cultures.nut` | `dlva_culture_depth.nut` |
| `settlement_lordships.nut` | `dlva_titles.nut` |
| `military_offices.nut` | `dlva_offices.nut` |
| `provincial_great_offices.nut` | `dlva_provinces.nut` |
| `generals_and_climate.nut` | `dlva_climes.nut` |
| `local_unit_names.nut` | `dlva_local_names.nut` |
| `historical_surnames.nut` | `dlva_family_names.nut` |
| `technology_spread.nut` | `dlva_tech.nut` |
| `inventions_charters_envoys.nut` | `dlva_ventures.nut` |
| `dated_disasters.nut` | `dlva_shocks.nut` |
| `formable_nations.nut` | `dlva_formables.nut` |
| `colonies_and_revolts.nut` | `dlva_breakaways.nut` |
| `prestige_victories.nut` | `dlva_victories.nut` |
| `succession_guard.nut` | `dlva_succession.nut` |
| `armies_at_home_and_veteran_names.nut` | `dlva_host.nut` |
| `court_heir_and_council.nut` | `dlva_court.nut` |
| `waymarks_and_refitting.nut` | `dlva_waymarks.nut` |
| `goods_of_the_land.nut` | `dlva_goods.nut` |
| `realm_ambitions.nut` | `dlva_ambitions.nut` |
| `vassal_annexation.nut` | `dlva_annex.nut` |
| `holy_cities.nut` | `dlva_holy_cities.nut` |
| `court_favour.nut` | `dlva_favour.nut` |
| `ai_solvency.nut` | `dlva_solvency.nut` |
| `take_up_another_crown.nut` | `dlva_switch.nut` |
| `realm_ledger.nut` | `dlva_ledger.nut` |
| `02_options.nut` | `dlva_02_options.nut` |
| `03_customs_engine.nut` | new (runs the faith and culture books below) |
| `faith_yearly_practices.nut` | `dlva_faith_ways.nut` (rebuilt as data) |
| `culture_mechanics.nut` | `dlva_cultures.nut` (rebuilt as data) |
| `military_orders_events.nut` | `dlva_orders.nut` (rebuilt as data) |
| `noble_houses.nut` | `dlva_houses.nut` |
| `natural_wonders.nut` | `dlva_wonders.nut` |
| `world_annals.nut` | `dlva_annals.nut` |
| `historical_turning_points.nut` | `dlva_history.nut` (rebuilt as data) |
| `ruler_campaigns.nut` | `dlva_lives.nut` |
| `starting_access.nut` | `dlva_access.nut` |
| `siege_reserves.nut` | `dlva_building_reserve_pilot.nut` (rebuilt for every town) |
| `scripted_risings.nut` | `dlva_asen.nut` (rebuilt as data; was `scripted_rising_asen.nut` here) |
| `union_offers.nut` | `dlva_baptism.nut` (rebuilt as data; was `union_of_krewo.nut` here) |
| `story_events.nut` | `dlva_stories.nut` (rebuilt as data) |
| `opening_book.nut` | `dlva_prologue.nut` |
| `homeland_goals.nut` | `dlva_community_homelands.nut` (was `community_homeland_goals.nut` here) |
| `faith_waves.nut` | `dlva_missions.nut` (was `reformation_and_missions.nut` here) |
| `realm_systems.nut` | `dlva_realm.nut` (was `realm_economy_bb_systems.nut` here; data moved to the top) |
| `faction_revival.nut` | `dlva_revival.nut` |
| `civil_wars_and_pretenders.nut` | `dlva_pretenders.nut` |
| `unit_upgrades.nut` | `dlva_upgrades.nut` |
| `unions_by_agreement.nut` | `dlva_unions.nut` |
| `realm_tidings_and_last_stands.nut` | `dlva_tidings.nut` |
| `great_people.nut` | `dlva_people.nut` |
| `minimap_zoom_on_load.nut` | `dlva_minimap.nut` |
| `ui/panel_kit_renderer.nut` | `ui/dlva_ui_compat.nut` |

`00_panel_kit` and `01_event_engine` start with numbers on purpose: modules load in name order and the
others use them. Console commands (`sq ::dlva_..._probe()`), log prefixes and saved-state names inside the
files still use DLVA's names; rename those to your own along with the file.

## How to load a module in M2EX

1. Copy the `.nut` into `<Medieval II Total War>\script\modules\` (the game root; the stock
   `script\main.nut` requires every file there on the first campaign map or battle frame, under every mod).
2. Keep a mod gate in the file (most check `::game.modName()` or a faction only your mod has).
3. Copy what it depends on: anything using `::dlvaInc` needs `01_event_engine.nut`; anything using `::dlvaCustoms`
   needs `03_customs_engine.nut`; anything using
   `::dlvaUI` needs `00_panel_kit.nut` **and** `script/ui/panel_kit_renderer.nut`, plus
   `hud.keepScene(true)` in `ui/main.nut` (see `docs/ui_main_patch.md`).
4. Start a campaign, open the console and run the module's probe, e.g. `sq ::dlva_purse_probe()`. Read
   `system.log.txt` for its log prefix, or `script: MOD FAILED [modules.<name>]` if it did not compile.
5. Rename the `dlva_` prefix, the `::persistent` namespace and the console names to your own so two mods
   never share state.

Before installing, run the checkers in `tools/` on your edited file:
`python tools/quirrel_pitfalls.py my_module.nut`, `python tools/nut_lint.py my_module.nut`,
`python tools/freevars.py my_module.nut`.

## Index

"Seen loading in game" means the DLVA version of the script loaded without errors in the launch of 13 December 2026.
Entries dated 14 Dec refer to a launch of eight turns that day, with no failed modules.
It does not mean every feature was played through. The templates themselves, with their cut data, have not been run.


### Core services (load first)

| File | What it does | Seen loading in game |
| --- | --- | --- |
| `00_panel_kit.nut` | Immediate-mode panel kit (::dlvaUI) rebuilt on the daRg overlay after M2EX dropped ::UI. Launcher strip of medallion buttons, one window at a time, tabs, bars, wrapped text, tooltips, wheel scroll. Screens call kit.register({id,title,tip,icon,order,draw=function(area){...}}). | yes |
| `01_event_engine.nut` | Shared services for event modules: engine-clock quarters, once-per-save receipts, an accept/decline card queue (one player card at a time, AI answers at once), a chronicle, news routing and promises with due dates. | yes |
| `03_customs_engine.nut` | Universal rules engine for customs of a faith or culture: other modules hand it a book of data (when, needs, cost, effects, outcomes) and it runs every faction each turn, raises cards and draws a panel page with the player's buttons. Every key is documented at its top. | not yet (written 16 Dec) |

### AI

| File | What it does | Seen loading in game |
| --- | --- | --- |
| `ai_activity_log.nut` | Read-only log of what the campaign AI does each round: towns taken, sieges and their age, idle armies, treasuries, turn times. The next two need it. | not yet (written 14 Dec) |
| `ai_army_templates.nut` | Per-faction army templates. Each AI turn: pick an active template by personality, steer recruiting via setProductionControllers -> setRecruitBias, add quick templates (relief/levy/raid) when besieged or short, and top up through Settlement.recruitmentOption/queueRecruitmentOption without ever creating free units. | yes; the v5 recruitment change not yet |
| `ai_personalities.nut` | Living AI personalities: a behaviour vector summed from six layers (base type, world era, ambition, ruler temperament, trait quirks, mood drift) that drives production personas, betrayal tag, agent/region biases (aiTurn) and stance to every faction (calculateLtgd). Switches Faction.aiLabel mid-game. | yes; the Hindu and Buddhist faith family not yet |
| `ai_rebel_push.nut` | Sends a strong idle AI army at a weak rebel town next door, and the nearest one against rebels in its own land. Starts in dry run: it only logs until you switch it on. | not yet (written 14 Dec) |
| `ai_navy.nut` | Gives idle AI fleets one order a turn: blockade an enemy port it can hold, attack a weaker enemy fleet nearby, or sail home. Starts in dry run. | not yet (written 15 Dec) |
| `nomad_horde.nut` | Steppe factions that lose their last town become roaming hordes instead of dying, using the engine's own horde code, with limits on rebirths and turns and a nudge for idle hordes. Starts in dry run. | not yet (written 15 Dec) |
| `ai_siege_and_invasion_watch.nut` | Logs AI sieges that could be ended by assault, and which armies could gather against an invader. Gives no orders. | not yet (written 14 Dec) |
| `ai_solvency.nut` | An AI realm deep in debt stands down the troops it cannot pay, at home, mercenaries and green troops first; hopeless debt is written down once it earns again. | not yet (written 15 Dec) |

### Realm, economy and settlements

| File | What it does | Seen loading in game |
| --- | --- | --- |
| `court_and_crown.nut` | Court mechanics on the incidents core: regency for under-age rulers, commander allegiance demands, estates charter when taxes are high and order falls, local worship rights, a foreign patron subsidy for a losing player. | yes |
| `grain_and_famine.nut` | Grain stores, shortage and famine stages judged against each town's own learned seasonal normal, paid relief, delivery contracts drawn at signing (reload-safe), displacement along protected routes. | yes |
| `settlement_rule_types.nut` | Form of rule per settlement (native / settlers / royal governor) kept as a building chain the script places; capture asks the human ruler, AI chooses by rule. Idea from EB II, no EB code. | yes |
| `small_realm_income.nut` | Income floor for tiny realms via Faction.kingsPurse (own purse + stipend), re-applied each quarter and on load. | yes |
| `siege_aftermath_and_revolts.nut` | Settlement aftermath on the incidents core: post-siege cards, market reopening, lasting damage, revolt stages, winter quarters. Every change is detected by comparing this quarter with the saved last quarter. | yes |
| `convoys_mercenaries_border_quarrels.nut` | Convoys for blockaded ports, mercenary arrears, frontier incidents between neighbours, port charters that survive succession only if honoured. | yes |
| `unit_upgrades.nut` | Veterans standing in a town that can recruit the better unit are re-equipped for gold and chevrons. Regiments can be named. AI realms use the same rules. | loads (14 Dec); features not yet seen |
| `take_up_another_crown.nut` | The player may leave the present realm and rule one that has returned, formed a nation or newly risen, from a panel page or an offer card. | not yet (written 15 Dec) |
| `court_favour.nut` | Great lords stand high or low with the crown (a Senate stand-in): war service, loyalty, gifts and the court's requests move the score; it moves loyalty and other scripts can read it. | not yet (written 15 Dec) |
| `vassal_annexation.nut` | A lord can take a long-loyal vassal into his own realm: years of homage, its trust and its size decide, its lords may refuse; AI lords take in small vassals now and then. | not yet (written 16 Dec) |
| `goods_of_the_land.nut` | Trade goods do something for the town that works them: fish speeds growth, wine eases unrest, luxuries and cloth pay dues, a working gold or silver mine strikes coin. | not yet (written 16 Dec) |
| `homeland_goals.nut` | Universal. Small or remote realms earn a seasonal return and a one-time goal for keeping their home town: working buildings, a garrison, a reserve in the treasury, trade with a partner. Examples: Venice, Egypt, Byzantium. | not yet (rebuilt 16 Dec) |
| `realm_systems.nut` | Universal. The campaign systems of DLV: Battlefield Balanced (Taiji and the DLV team): a per-turn bill, inflation, an economy score with sector crises and booms, shares and loans, government and military levels and defence spending that switch EDB counters, a troop limit, militia and rebels, an optional great plague, ally sight; with a Realm panel. Counter names, chains and units in a data block. | not yet as universal (the DLVA version loads) |
| `waymarks_and_refitting.nut` | Mountain passes, pilgrim roads and faith marches as hidden region resources for buildings; dated works by event counter; frontier posts show the land around; worn units refit at home way stations. | as in the DLVA build |

### Faith

| File | What it does | Seen loading in game |
| --- | --- | --- |
| `faith_yearly_practices.nut` | Universal. Yearly practices per faith as a book for `03_customs_engine`: pilgrimage, endowed monasteries and waqfs, sacred groves, a sacrifice that blesses the generals, persecution and shelter. Stock faiths as examples, more kinds (loans, omens, missions) in comments. | not yet (rebuilt 16 Dec) |
| `military_orders_events.nut` | Universal. Dated, conditional events for military orders (founding, dissolution, a lost homeland, an order faction granted a town) that set event counters; all from an EVENTS table. Examples: Hospitallers, Templars, Teutonic Knights, Sword Brethren on the stock map. | not yet (rebuilt 16 Dec) |
| `faith_waves.nut` | Universal. Slow religious change: a faith spreads for some years through listed regions from a date or an event counter, AI realms may adopt it (the player by console); and missions turn towns held long enough toward their owner's faith, noting mixed ones. Examples: the Cathars, the Baltic missions. | not yet (rebuilt 16 Dec) |
| `faith_leaders_and_holy_wars.nut` | Faith leaders, favour (0-10) and scripted holy wars for faiths the engine leaves out (the engine only has Pope/crusade for catholic and jihad for islam), elected councils voting by priest piety, and a Faiths screen. | yes |

### Culture

| File | What it does | Seen loading in game |
| --- | --- | --- |
| `culture_mechanics.nut` | Universal. "Ways of Your People" as a book for `03_customs_engine`: tournaments, charters and merchant fleets, boyars, the imperial court and gold diplomacy, slave soldiers and land grants, tribute and the New Fire, for the six stock cultures. More kinds (tribute demands, kin wars, caravans) in comments. | not yet (rebuilt 16 Dec) |
| `regional_cultures.nut` | Regional cultures on top of faction cultures: per-region culture tags, ethos/traditions (applied as EDB effects gated on hidden resources), a cultural regiment, and culture-clash unrest for foreign rulers. Has a panel page. | yes |

### Characters, offices and titles

| File | What it does | Seen loading in game |
| --- | --- | --- |
| `generals_and_climate.nut` | Hidden clime labels on campaigning lords from the climate/ground of their tile; EDCT triggers turn them into acclimatisation traits and Hard Country / Familiar Ground modifiers. Idea from EB II, code written for DLVA. | yes |
| `military_offices.nut` | Three military offices per faction (commander, marshal, admiral) as ancillaries named by culture group; vacancies go to the best general by command/career. | yes |
| `provincial_great_offices.nut` | Great provincial offices (Duke of X, Strategos of Y) held for the faction that holds the key city, given to the lord governing it, named by culture group. | yes |
| `great_people.nut` | Historical scholars, builders, poets, captains and others seek a patron in their own lifetimes. A ruler takes them in for a price and a pension; they leave a court in debt, and leave a legacy at death. | loads (14 Dec); features not yet seen |
| `succession_guard.nut` | Names an heir when a faction has none, and crowns the best living lord when it has no living leader, so a realm does not fall while a grown lord is left. Raises a young kinsman when an ageing leader has nobody to follow him. | yes: crowned a leader and named heirs (14 Dec); the young kinsman not yet |
| `noble_houses.nut` | Universal. House traits for ruling families: kin hold the house, the ruler's house is the Ruling House, a new dynasty can take over by date; also sets event counters on calendar years. Stock 1080 houses as examples. | not yet (rebuilt 16 Dec) |
| `settlement_lordships.nut` | A lordship ancillary per settlement given to its governor, renamed by culture/faith/size (Count of Paris, Emir of Aleppo); ruler and heir titles follow succession; raises ancillary limit. | yes |

### Names

| File | What it does | Seen loading in game |
| --- | --- | --- |
| `historical_surnames.nut` | Once at a new campaign, writes historical surnames back through characterRecord.lastName for characters the engine renamed when descr_strat linked them to a father. | yes |
| `local_unit_names.nut` | Shows units under the player faction's own name, e.g. 'Local Name (Common Name)', by writing UnitType.displayName during the human turn and restoring on unload. | yes |

### World, history and victory

| File | What it does | Seen loading in game |
| --- | --- | --- |
| `colonies_and_revolts.nut` | Colony / breakaway chain using dormant faction slots (dead_until_resurrected): when a crown holds enough of a zone, hand the slot those settlements, make it a client (vassal), raise an army, rename it; later revolts turn the slot against its crown and defect local generals. | yes |
| `formable_nations.nut` | Formable nations as scripted unions (M2EX cannot create factions): when a faction holds every required region group, it is renamed in place (re-applied every load), juniors hand over their last towns, treasury grant, event counter formed_<id>. | yes |
| `natural_wonders.nut` | Universal. The first time one of your family stands at a wonder (by region, settlement, tile or trait) the court hears of it, with a picture and an optional trait. Stock-map wonders as examples. | not yet (rebuilt 16 Dec) |
| `world_annals.nut` | Universal. A dated year-book: rows go to the chronicle as their year comes, headlines and rows about your realm as notices; a row can test the map (who holds a region, by faction or faith, who still stands) and lapses if history went another way. Examples from the stock campaign's age, 1085-1291. | not yet (rebuilt 16 Dec; the DLVA version loaded) |
| `historical_turning_points.nut` | Universal. Historical windows for crusades or jihads: the first outcome seen locks the window, the Pope may call one from targets the live map allows, and a follow-up card stays tied to that expedition. Example: the Fourth Crusade on the stock map. | not yet (rebuilt 16 Dec) |
| `ruler_campaigns.nut` | Universal. A great ruler of the start must hold named regions (or a number of towns) by a year while he lives and rules; success pays and can set counters. Examples: Alfonso, Alexius, William on the stock map. | not yet (rebuilt 16 Dec) |
| `starting_access.nut` | Universal. Open borders on the first turn between vassals and lords, listed pacts and (optionally) allies; never revokes anything. | not yet (rebuilt 16 Dec) |
| `siege_reserves.nut` | Universal. A besieged town's barracks and ranges call out reserves by building level, only units its owner may field, disbanded after the siege. Stock chains and units as examples; starts in dry run. | not yet (rebuilt 16 Dec) |
| `scripted_risings.nut` | Universal. A landless realm rises on a date in a named town: the town passes, a leader and a second commander take the field, war on the old lord, peace with friends; undone if anything fails. The example (the Asen brothers) needs a mod with that realm. | not yet (rebuilt 16 Dec) |
| `union_offers.nut` | Universal. Timed offers between two realms in a window: propose and answer by card or AI rule, a second offer after a refusal, terms that ally, pay, set counters or change the receiver's faith. Example: the Golden Bull (Byzantium and Venice); a Krewo-style union in comments. | not yet (rebuilt 16 Dec) |
| `story_events.nut` | Universal. Dated stories that test the map, as news or two-answer cards, run from a list of effects (money, unrest, troops, rebels, war, faith shifts, follow-ups, coin tosses); plus crusade calls, news when great cities change faith, and milestones. Original 1080 examples. | not yet (rebuilt 16 Dec) |
| `dated_disasters.nut` | Dated localized disasters (example: an earthquake) with a rising per-quarter chance over a window, reload-safe saved rolls, damage by exposure tier, and a paid repair card. | yes |
| `technology_spread.nut` | Faction-by-faction technology spread: per-round rolls boosted by homeland, neighbours, war, ports, required buildings; learning a tech grants units per faction (UnitType.setOwnership) and retires others; optional ocean attrition, contact, virgin-soil epidemics, colonial AI. | yes; the ownership read-back too (14 Dec) |
| `inventions_charters_envoys.nut` | Adoption of known civil techniques town by town, ransom chronicle, overseas venture charters, refugees, foreign delegations. | yes |
| `prestige_victories.nut` | Prestige victories on top of descr_win_conditions (the engine has no scripted 'you win'): hegemony share of a macro-region, holy cities, faith leadership, trade hubs, imperial crowns, endurance; paid once, trait on the leader, panel. | yes |
| `civil_wars_and_pretenders.nut` | A disloyal general with a large army rises against his ruler in a borrowed dormant faction slot of the same faith, taking his army and disloyal governors' towns; the player is offered a buy-off card first. He wins the crown on taking the capital, is crushed with no towns, or splits the realm after ten years. Edit `SLOTS` for your own dormant slots. | not yet seen in game |
| `faction_revival.nut` | Brings a fallen faction back once: the player restores it as an ally from its old capital, or it rises by itself in a restless town. | loads (14 Dec); features not yet seen |
| `unions_by_agreement.nut` | Long-standing allies of one faith join their crowns by treaty. Towns, garrisons and lords pass over, and the realm may take a new name. | loads (14 Dec); features not yet seen |
| `realm_tidings_and_last_stands.nut` | News when a neighbour or ally rises, declines, or has its capital besieged or lost. A beaten AI realm makes one last stand. | loads (14 Dec); features not yet seen |
| `court_heir_and_council.nut` | Choose your heir, win over the lords or pardon the towns, and hear of new rulers abroad. | not yet (written 14 Dec) |
| `armies_at_home_and_veteran_names.nut` | Field armies in their own land slowly refill their ranks for pay, for every realm, and veteran regiments earn a name. | not yet (written 14 Dec) |
| `holy_cities.nut` | Piety, unrest and a call to win back a holy city when it changes hands. | not yet (written 15 Dec) |
| `realm_ambitions.nut` | Mission-tree goals for the realm you play, built from each realm's own victory conditions: heartland, each claimed region, realm size, rivals, an ally, a full treasury, the great ambition. Rewards in florins and loyalty. | not yet (written 16 Dec) |

### UI

| File | What it does |
| --- | --- |
| `script/ui/panel_kit_renderer.nut` | daRg renderer for the `::dlvaUI` panel kit: draws the recorded rectangles, images, text and hot spots each frame, with tooltips and wheel scrolling. |
| `docs/load_modules_for_one_mod.md` | Why modules also run under other mods, and the check in `script/main.nut` that stops it. Not yet tested in game. |
| `docs/ui_main_patch.md` | The three changes DLVA made to the stock `ui/main.nut` (keepScene, labels on the campaign map, Labels Redone hook). |
| `02_options.nut` | Switches for optional scripts, saved with the campaign, on one panel page. Other scripts ask ::dlvaOptionOn("id"). | not yet (written 14 Dec) |
| `minimap_zoom_on_load.nut` | Presses the minimap's own zoom-in button once when the campaign map loads. | not yet (written 14 Dec) |
| `opening_book.nut` | Universal. A short book that opens once on the first turn of a new campaign: chapters on the world at the start (some only for chosen realms), and a notes page other modules can fill. Shown as scrolls without the panel kit. 1080 example text. | not yet (rebuilt 16 Dec) |
| `realm_ledger.nut` | A sortable table of every town and a treasury page with this turn and last turn. Read-only. | not yet (written 14 Dec) |

### Campaign script and data files

| File | What it does |
| --- | --- |
| `campaign_script/campaign_script_patterns.txt` | Eight campaign_script.txt blocks: AI betrayal dispositions, reveal the known world once, a historical death exactly once, unlock in a historical year, switch content on at start, alternating seasons, a player yes/no event with expiring answers, a debug census. |
| `data/descr_ex.template.txt` | `max_factions`, `client_status_enable`. |
| `data/descr_caps_ex.template.txt` | `fog_of_war_shroud`, `enable_file_toggles`, `sprite_format xml` (each one cost DLVA time when missing). |
| `docs/edct-edan-edb-patterns.md` | The trait, trigger, ancillary and EDB shapes the modules pair with: hidden label traits, offices as ancillaries, HasAncType rule, event-counter and hidden-resource gates, script-placed buildings, descr_strat shapes. |
| `docs/holy-war-traits.txt` | The four traits `faith_leaders_and_holy_wars.nut` gives and removes, and how a building reads its holy war counter. |

### Build and install tools (Python 3)

| File | What it does |
| --- | --- |
| `tools/quirrel_pitfalls.py` | Flags `base` as identifier or key, `.find(`, `delete`, `::campaign.`, writes to `UnitType.name`, calls above a local function's definition. |
| `tools/nut_lint.py` | Bracket balance outside strings/comments, unterminated strings, functions called but not defined. |
| `tools/build_upgrade_paths.py` | Drafts the PATHS table of `unit_upgrades.nut` from your unit and building files. Read-only. |
| `tools/freevars.py` | Rough free-variable check (Quirrel refuses unknown names at compile time). It catches `format`, `rand`, `min` and `max` used without a `require`. `--strict` accepts only `println`, `getroottable` and `require` as root names. |
| `tools/build_from_table.py` | Generate a module's data table from a human-edited pipe table, validated against the live descr_strat and descr_sm_factions, into a `.template.nut` with a `/*DATA*/` marker. |
| `tools/build_wincond.py` | Build descr_win_conditions.txt for every faction from an override table and the live map (tier defaults, nearby rival capitals, vassal-aware). |
| `tools/strat_move_settlements.py` | Move settlement blocks between factions in descr_strat, delete rebel garrisons, relocate characters. |
| `tools/replace_block.py` | Replace one `; TAG BEGIN` / `; TAG END` block in a text file, so several tools can own separate blocks of campaign_script.txt. |
| `tools/install_stage.py` | Hash-guarded install with backup, receipt, after-copy hash check and one-command rollback; refuses if the game is running or the live file changed since the stage was built. |
| `tools/rollback.bat.template` | One-command rollback for a script-module stage. |

### Reference

| File | What it is |
| --- | --- |
| `M2EX-NOTES.md` | Load model, language pitfalls, saving rules, the API DLVA uses, UI and data-file switches. |
| `CREDITS.md` | Where ideas came from and what is not included. |

## Changes

**16 December 2026**

- Review fixes (all checked against M2EX's own api.d.nut):
  - `01_event_engine.nut` reads the start year from the campaign (`startYear`), so dates in every module that uses it
    are right in any mod (it was fixed at 1180, which put a stock 1080 campaign a century ahead). It also drops its
    cached regions on `unloadCampaign` and `campaignMapLoaded`: reloading a save of the same turn kept dead region
    handles and every region lookup read null until the next turn.
  - `technology_spread.nut`: storm and sickness losses used `soldierCountStratMap` and `Settlement.garrison`, which do
    not exist, so nothing was ever lost; they now use `Unit.soldiers` and `Settlement.army`. Colonial expeditions set
    `aiFaction.LTGD.navalTargetRegionID`, which does not exist, so the first try failed and switched them off; it is now
    `Faction.ai.ltgd.navalTargetRegionId`. The nonexistent `plagueDuration` write is gone.
  - `prestige_victories.nut` tested `rec.isFactionLeader`, which does not exist, so no ruler ever got a victory trait;
    it now calls `isLeader()`.
  - `homeland_goals.nut` drops its region cache on `unloadCampaign`.
  - `realm_systems.nut`: the inflation notices name the thresholds set in CFG instead of fixed numbers.
- `realm_systems.nut` is back as a universal version, with credit to DLV: Battlefield Balanced (Taiji and the DLV team),
  whose team could not be reached and is no longer active.
- Universal rebuilds, batch 3: `scripted_risings`, `union_offers`, `story_events`, `opening_book`, `homeland_goals` and
  `faith_waves` replace the Asen rising, the Krewo compact, the stories, the prologue, the community homelands and the
  Reformation/missions scripts. All six read their data from a `MODDER DATA` block. That completes the 16 rebuilds.
- Universal rebuilds, batch 2: `world_annals`, `historical_turning_points`, `ruler_campaigns`, `starting_access` and
  `siege_reserves` (was the two-town building-reserve pilot) are back as universal versions with stock examples.
- Universal rebuilds, batch 1: `military_orders_events`, `noble_houses`, `natural_wonders`, `faith_yearly_practices` and
  `culture_mechanics` are back as universal versions, with stock Medieval II examples in a `MODDER DATA` block. The faith and
  culture scripts are now data books for the new `03_customs_engine.nut`. Checked by the tools in `tools/`; not yet run in game.
- Removed 17 scripts tied to DLVA's own campaign (its dated events, opening book, cultures, faith practices, orders, houses, wonders and BB realm systems). Only universal scripts are kept here; older entries below may still name them.
- New: `scripted_rising_asen.nut`, a dated rising that wakes a dormant faction (Bulgaria, 1185) (not yet seen in game).

**15 December 2026**

- New: `civil_wars_and_pretenders.nut`, civil wars and pretenders on dormant faction slots, with a buy-off card for the player and a `civil_wars` option (not yet seen in game).
- New: `noble_houses.nut`, ruling-family house traits and calendar-year event counters (not yet seen in game).
- **15 Dec 2026, faith schisms and a shared view:** `faith_leaders_and_holy_wars` adds antipopes and disputed council elections,
  and `::dlvaFaithsApi` (holy cities, leaders, schisms, and an `onHolyCity(fn)` callback when a holy city changes hands) for other modules. Not yet seen in game.
- New: `ai_navy.nut`, idle AI fleets blockade, attack weaker fleets or return home, starts in dry run (not yet seen in game).
- `ai_army_templates.nut` (v6): ships have their own dry-run switch (`fleets_dry`, on in the template) and a cap on ships ordered per faction over a few turns (not yet seen in game).
- New: `nomad_horde.nut`, nomad hordes on the engine's own horde system, starts in dry run. An exclude list keeps chosen slots from ever becoming hordes, a horde army and leader are spawned once if no stack is left, and it warns on load when a horde faction has only its leader in the family (not yet seen in game).
- **15 Dec 2026, any turns per year:** the event engine's clock (`01_event_engine`) was year*4 + engine season, which did not run forward (at 4 turns a year M2EX's season read 0, 3, 1, 2). It now counts quarter years from the turn counter and exposes `tpy()`, `qpt()` and `covers(season)`. Fourteen modules that held turn counts written for 4 turns a year now read the descr_strat timescale through a small `T4(n)` prelude, so cooldowns, wars, elections and tech dates keep their length in years at 2 turns a year. Seasonal steps use `covers()`/`inSeason()`. `dated_disasters` compounds its band chances when one turn spans several quarters. Popup control: a neighbour's own news stays in the chronicle, at most 2 news popups a turn (`NEWS_PER_TURN`), at most 3 cards waiting (`QUEUE_MAX`); `grain_and_famine` gives player towns a 35% roll and one open shortage at a time.
- `ai_rebel_push.nut`: order caps, garrison and leader/heir/crusade skips, 1.5x/1.2x strength ratios and a 4-turn rest (not yet seen in game).
- **15 Dec 2026, realm bill timescale:** `realm_economy_bb_systems` charged BB's per-turn bill (settlement, field and defence costs) at full rate on a 4-turn year,
  so the player paid twice what BB intended and the finance screen never showed it. New `CFG.billScale` (100 on a 2-turn year, 50 on 4) scales the bill
  and the share/loan rate; the bill is logged every turn as `[REALM] bill ...`.

**14 December 2026**

- **14 Dec 2026, settlement positions and payments:** `culture_mechanics`, `faith_leaders_and_holy_wars` and `faith_yearly_practices` read
  `tileX`/`tileY` (a Settlement has no `x`/`y`, so every distance rule was silently off). Payments are one direct write to `Faction.money`:
  retrying a console payment that shows up late could pay twice. Troops are bought with `Army.createUnit` and the stack is checked.
  A steppe realm demands tribute from one neighbour at a time, and AI realms no longer buy peace from the rebels. Not yet seen in game.
- New: `story_events.nut`, `opening_book.nut`, `succession_guard.nut` (untested in game), `docs/holy-war-traits.txt`.
- `00_panel_kit.nut`: one bar button can hold several screens as pages (the `SHELF` table, untested in game). `story_events.nut`: a spawned general is read from `army.leader`.
- Fixed: `00_panel_kit.nut` asks for the interface scene itself, so panels should also appear when the game starts in the classic UI (not yet seen in game).
- Fixed: `prestige_victories.nut`, `realm_economy_bb_systems.nut`, `formable_nations.nut`, `colonies_and_revolts.nut` and `military_orders_events.nut`
  log what the console answers instead of taking it for success, and read positions from `tileX`/`tileY` (untested in game).
- `technology_spread.nut` now sets one event counter per realm and technique, so building files can gate recruit lines on it (untested in game).
- New: `holy_cities.nut` (untested in game).
- New: `world_annals.nut` (untested in game).
- New: `waymarks_and_refitting.nut`; `nomad_horde.nut` brought up to the build (flag_units, top-up); `local_unit_names.nut` drops the signature-unit image block, as the build did.
- New: `vassal_annexation.nut`, `realm_ambitions.nut` and `goods_of_the_land.nut`; abdication added to `court_heir_and_council.nut`; `00_panel_kit.nut` puts four or more page buttons in their own row (all untested in game).
- New: `court_favour.nut` and `ruler_campaigns.nut`; `00_panel_kit.nut` narrows page buttons when a panel has five or more pages (untested in game).
- New: `ai_solvency.nut` (untested in game).
- New: `take_up_another_crown.nut`; `02_options.nut` has its switch `crown_offers` (untested in game).
- New: `court_heir_and_council.nut` and `armies_at_home_and_veteran_names.nut` (untested in game).
- New: `realm_ledger.nut` and `02_options.nut`; four world scripts now ask `::dlvaOptionOn` before acting (untested in game).
- New: `faction_revival.nut`, `unit_upgrades.nut`, `unions_by_agreement.nut`, `realm_tidings_and_last_stands.nut`, `tools/build_upgrade_paths.py`
  (all written from scratch, untested in game).
- New: `great_people.nut` (written from scratch, untested in game).
- New: `starting_access.nut`; `succession_guard.nut` can raise a young kinsman as a last resort (both untested in game).
- `succession_guard.nut` puts grown relatives ahead of outsiders, and an outsider it named gives way to a relative who comes of age (untested in game).
- `technology_spread.nut`: finds units through `::units`; a technology outside a faction's sphere no longer locks its
  units; each unit change is read back and only counted if it took (the read-back is not yet seen in game).
- `ai_personalities.nut` and `ai_army_templates.nut`: coasts are read from ports and regions, because
  `Faction.hasSeaAccess` was always false in DLVA. Army templates are weighted by castles and cities, and fleets have their own target.
- `ai_personalities.nut` hands its opening notes to `opening_book.nut` instead of showing a scroll.
- `inventions_charters_envoys.nut`: overseas regions come from a list, not a map coordinate.
- `union_of_krewo.nut`: the faith conversion now runs in the right direction.
- `settlement_lordships.nut`: a picture per title size and people, and arms for named places. Picture names are placeholders.
- `00_panel_kit.nut`: the launcher is a bar in the top-right corner and hides under the game's large scrolls.
- `tools/quirrel_pitfalls.py`: also flags `hasSeaAccess` and one-string `runScriptCommand` calls.
- `formable_nations.nut` and `colonies_and_revolts.nut`: renaming goes through `Faction.displayName` first, and refused script
  commands are noticed (untested in game).
- New: `natural_wonders.nut` (untested in game).
- The faith, culture and military order scripts confirm console commands in the game state before counting them as done, and
  `reformation_and_missions.nut` notices refused script commands. Hinduism and Buddhism were added to the faith and title
  scripts (all untested in game).
- New: `ai_activity_log.nut`, `ai_rebel_push.nut` and `ai_siege_and_invasion_watch.nut` (untested in game; run only in a mock).
- `ai_army_templates.nut` (v5): reads each town's recruitment list once a turn, and from the unit pools where a unit is
  locked, so the engine logs fewer ownership warnings. `ai_personalities.nut` (v7.8): Hinduism and Buddhism count as one
  faith family (both untested in game).
- New: `minimap_zoom_on_load.nut` (untested in game).

## Working rules that kept DLVA installable

- Stage every change outside the game, install with the game closed, back up every file first, verify
  hashes after, keep a one-command rollback.
- When two tools touch the same file, the later one rebuilds on the live file (each stage records the
  hash of the file it was built on and refuses to install over a different one).
- Generated data lives in tables people edit; modules are rebuilt from them, never hand-edited.
- Anything a module changes at runtime that the engine does not save is re-applied on every load.
