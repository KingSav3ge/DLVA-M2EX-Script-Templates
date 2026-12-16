# Credits and origins

Written for Deus Lo Vult: Ascendance by T!DEMARCH Studios with Claude (Anthropic) and ChatGPT/Codex
(OpenAI), November-December 2026. The DLVA code is under the MIT licence (see
`LICENSE`): reuse and adapt it, and keep the copyright and licence notice with your copies. "A T!DEMARCH Studios Revival Project, no
personal credit owed or desired."

## Built on

- **M2EX** and its stock scripts (`script/main.nut`, `ui/main.nut`, `ui/tools.nut`, the daRg HUD). Not
  included here; the templates assume them.
- **Deus Lo Vult** and **Deus Lo Vult: Bulgarian Brigade** (DLV / DLV:BB): DLVA revives DLV.
- **Europa Barbarorum II** (the EBII team): ideas only for `generals_and_climate` (region-label traits),
  `provincial_great_offices` (provincial offices) and `settlement_rule_types` (government buildings). No EBII code, text,
  art or data was copied.
- **Stainless Steel**: the idea that famous people join a court, behind `great_people`. The people, text, rules and
  code are DLVA's own; nothing was copied.
- **A World in Total War**: its paintings of natural wonders prompted `natural_wonders`, and its per-turn AI timing gave
  the idea for the timing in `ai_activity_log`. No code was reused and none of its paintings are included.
- **Bellum Crucis 7** (MTW Italia team): the idea of dynastic houses behind `noble_houses`. The houses, text, rules
  and code are our own; nothing was copied.
- **Divide and Conquer** (EUR): ideas only, behind `ai_rebel_push`, `ai_siege_and_invasion_watch` and the AI activity
  log. No code, text or names were copied.
- **Crusader Kings III** and **Europa Universalis V**: read-only references for 1180 history, cultures,
  traditions and regions used in DLVA's data (not included in these templates).
- `local_unit_names.nut` follows the pattern of M2EX's shipped `modules/recruit_order.nut`.
- `siege_reserves.nut` is built on a building-reserve pilot written by Codex for DLVA.
- **DLV: Battlefield Balanced** (BB 4.36, by Taiji and the Deus Lo Vult team): `realm_systems.nut` is a new M2EX
  implementation of BB's campaign systems (the bill, inflation, economy sectors, shares and loans, government and
  military levels, defence spending, the troop limit, the plague and its turmoil) and keeps their numbers. The DLV team
  was contacted in good faith and is no longer active. No BB script or text is copied.
- `homeland_goals.nut` is built on the community homeland objectives written by Codex for DLVA.
- **Medieval II: Kingdoms** (Teutonic campaign): the pattern of a timed offer that the AI accepts most of the time,
  with a second offer after a refusal, behind `union_offers`. Ideas only; no script or text was copied.
- **Broken Crescent (BCBuff)**: DLVA's dated stories took ideas and dates from it. The universal `story_events`
  keeps none of them: its engine and its 1080 examples are new, and no BCBuff text, script or pictures are included.

## Not included

- M2EX's own stock modules and UI files, and the general modules installed alongside DLVA
  (`raze_settlement.nut`, `recruit_order.nut`, `avoid_growth.nut`): they are not DLVA's work.
- **Labels Redone** (`ui/labels_redone/labels.nut`): third-party; DLVA only tuned its settings block
  (label zoom thresholds and a brightness cap for pale faction colours).
- DLV's restored court events in campaign_script.txt (DLV's content); the generic yes/no pattern in
  `campaign_script_patterns.txt` is written from scratch.
- All art, music, unit models and text from DLV, DLV:BB, EBII, Tsardoms, Bellum Crucis, A World in Total War, Divide and Conquer or any other mod.
- DLVA's full data (faction tables, AI profiles, region lists), which is mod-specific.
