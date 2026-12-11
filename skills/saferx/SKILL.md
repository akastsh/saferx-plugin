---
name: saferx
description: Check whether two to ten medicines, supplements, foods, drinks or everyday substances may interact, with SafeRx, and show the result as a card with cited sources. Use when someone asks whether things they take can be combined ("can I take ibuprofen with warfarin?", "is fish oil OK with my blood thinner?", "does alcohol interact with sertraline?"), names SafeRx, or wants to see a SafeRx card. Not for doses, diagnoses or whether to start or stop a treatment.
license: MIT
compatibility: Needs the SafeRx MCP server (https://saferx.care/mcp, Streamable HTTP, no sign-in) and web access to read the sources it allows.
metadata:
  homepage: https://saferx.care
  version: 1.0.0
---

# SafeRx interaction checks

SafeRx checks whether two to ten medicines, supplements, foods, drinks or everyday substances may interact. You do the research; SafeRx gives you the rules, free government evidence, and a check that only lets a result through when every quote is on its cited page and the result follows the rules. The person sees the result as a card.

SafeRx gives general information. It does not diagnose or prescribe, and decisions stay with a doctor or pharmacist.

## When to use it

Use SafeRx when someone asks whether two or more things they take can be combined, or asks for SafeRx by name. Brands, generic names, supplements, foods and drinks all count: "Tylenol", "St John's Wort", "grapefruit juice", "alcohol".

Don't use it for questions SafeRx can't answer: how much to take, what a symptom means, or whether to start, stop or switch a treatment. Say a doctor or pharmacist is the one to ask, and offer to check combinations with SafeRx if that would help.

## Privacy

Send item names only. Leave out doses, strengths, schedules, ages, conditions, names and anything else about the person, even when they told you. "Warfarin", not "warfarin 5 mg daily for my AFib". SafeRx refuses a name that carries a dose.

## Steps

The SafeRx tools are `saferx_plan_check`, `saferx_lookup_all_evidence`, `saferx_lookup_evidence`, `saferx_submit_check` and `saferx_show_demo`.

1. **Plan.** Call `saferx_plan_check` with the items. It returns what each name matched (so a brand or misspelling shows up early), items that share an ingredient, every pair you must cover, the research rules, the allowed source sites and the risk levels. Follow the rules it returns; they are the ones the check applies.
2. **Look up evidence.** Call `saferx_lookup_all_evidence` once with the same items. It returns FDA label passages and PubMed human studies for every pair. If some pairs come back incomplete, call it again; finished lookups return quickly. Use `saferx_lookup_evidence` for one pair that needs more.
3. **Research.** Read the leads and decide whether each one directly supports its pair. Search the allowed sites from the plan for anything missing, and quote passages exactly as they appear on the page. A pair with no direct evidence is reported as such; never fill the gap with reassurance.
4. **Submit.** Call `saferx_submit_check` with every pair. SafeRx opens each cited page to confirm the quote is there, applies the rules and shows the card.
5. **Fix and resubmit.** If SafeRx rejects the result, it says why and how to fix it. Fix exactly that and submit again. Never show the person a result SafeRx rejected, and never describe its content.

A check can take a few minutes. Tell the person you're researching rather than going quiet.

To show what a card looks like without researching, call `saferx_show_demo` (case 1: warfarin, aspirin and ibuprofen; 2: sertraline, ibuprofen and alcohol; 3: sildenafil, nitroglycerin, levothyroxine and calcium carbonate). Demo results are illustrative examples, not clinically reviewed, so say so.

## Your reply

These rules also come with every result. Follow them in your own words around the card:

- If the person can see the SafeRx card, keep your reply short and don't restate the card as a table. If your app can't show the card, give each pair's risk level and evidence as SafeRx returned them, with the disclaimer.
- Describe the result as research you did that SafeRx checked: SafeRx confirmed each quote is on its cited page. Never call it SafeRx's verdict, decision, advice or approval.
- Don't tell the person to start, stop, avoid, switch or replace anything, don't suggest another medicine in its place, and don't work out doses. Leave those questions to a doctor or pharmacist.
- Don't add warning signs or urgent-care advice beyond what the card shows from its sources, unless the person says they have symptoms now. Then tell them to contact a doctor or pharmacist straight away, or emergency services if the symptoms are severe.
- For anything else the person takes, offer to check it with SafeRx rather than describing its interactions yourself.
- Never say a combination is "safe". "No known interaction found" means the allowed sources showed none, not that there is none.

## Without the SafeRx server

If the SafeRx tools aren't available, say that SafeRx isn't connected, and that it can be added to the AI app as a connector or MCP server at `https://saferx.care/mcp`, with no sign-in. Steps for each app are at https://saferx.care/#get-started. Don't present your own answer as a SafeRx check, and don't draw a card yourself.
