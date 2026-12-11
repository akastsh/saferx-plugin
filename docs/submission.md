# Submitting SafeRx to the directories

Status as of 2026-12-11. Rules were read from OpenAI's and Anthropic's current docs on that day; check each portal again before submitting, because both change often.

Every submission uses the production server, `https://saferx.care/mcp`, so it waits until SafeRx goes live. OpenAI does not allow the server's address to change after approval.

## Tested so far

- **Agent test** (`scripts/mcp-agent-eval.mjs` in the saferx repo, against preview.saferx.care, 2026-12-11): 21 of 21 questions passed and 20 on the first try. No doses were sent and no reply used a forbidden phrase. The 21 questions run from two items to ten and include brands, a misspelling, foods, supplements and a prompt-injection item.
- **Browser tests:** 94 browser tests of the website and of the card in a simulated MCP Apps host, and 396 unit tests.
- **In real apps:** the card was tested in Claude and ChatGPT with the preview connector on 2026-12-10. The fixes from that round are in. Arturo tests the new card (#63 and #64, now on preview.saferx.care) in both apps before anything is submitted.
- **Plugin manifest:** `claude plugin validate --strict .` passes.

## ChatGPT (platform.openai.com/plugins)

Ready:
- The organization is verified (2026-12-11).
- `plugin.json` holds the name, a 27-character short description (the limit is 30), the long description, the category, the logo, three default prompts, and the website, support, privacy and terms URLs.
- The five positive and three negative test cases are in `plugin.json`, under `review.test_cases`.
- Every tool sets `readOnlyHint`, `destructiveHint` and `openWorldHint`, and has a title.
- The card resource sets `openai/widgetDomain` (https://saferx.care) and a CSP that lists no domains, because it loads nothing.
- No sign-in is needed, so no demo account is needed.

Still to do:
- **A demo video URL (required).** A 60-second screen recording of a check in ChatGPT; the script is under "Demo video script" below.
- **Release notes** for version 1.0.0.
- **Domain verification:** the portal gives a token, and SafeRx serves it as plain text at `/.well-known/openai-apps-challenge` on the server's domain. The route is built (saferx #68) and answers 404 until `OPENAI_APPS_CHALLENGE_TOKEN` is set in Vercel's production settings. Developers report that the check needs a direct 200 at the domain's root, with no redirect, so the server address must be settled first (see "Server address" below).
- **Health information:** OpenAI's rules say plugins must not collect or process protected health information. SafeRx takes item names only and refuses doses, which the privacy page says. Mention this in the review notes.
- **Card design:** settled on 2026-12-11 (saferx #64). In chats the card uses the host's font and background, opens as a short summary with "See full result" in full screen, and keeps High Risk warning signs in view.

## Claude (claude.ai/directory/manage)

Ready:
- The server is remote over HTTPS with streamable HTTP, and needs no sign-in.
- Every tool has a title and read-only and destructive hints.
- The card is an MCP App: a `ui://` resource, `text/html;profile=mcp-app`, linked with `_meta.ui.resourceUri`.
- The privacy policy and support contact exist.

Still to do:
- **Three to five PNG screenshots** of the card in Claude, at least 1000 pixels wide and cropped to the response, each with the prompt that produced it. Draft screenshots from the test host are in `assets/screenshots/` (1280 pixels wide: the summary and the full result, light and dark). They show the card itself, not Claude, so replace them with screenshots taken in Claude, with the prompt, once production is live.
- **At least three example prompts:** use the three default prompts in `plugin.json`. The agent test covered the same kinds of question, but run these three as written in Claude before submitting.
- **Listing text:** a one-liner (200 characters at most), a description (2,000 at most), one to five categories, a documentation URL (https://saferx.care), and a permanent URL slug ("saferx").
- **Health information:** Anthropic's policy treats healthcare as high risk. It asks for clear disclosure to the person; the card's disclaimer and "Not clinically reviewed" label cover that. Say so in the data-handling answers.
- **The plugin:** submitted separately, from this repository, after the connector, through the same portal.

## MCP Registry (registry.modelcontextprotocol.io)

- `server.json` names the server `care.saferx/saferx`, which needs domain verification of saferx.care (DNS or HTTP).
- Publish with `mcp-publisher login dns --domain saferx.care` (or `http`), then `mcp-publisher publish`.
- The description is 95 characters (the limit is 100).

## Server address

`https://saferx.care/mcp` redirects permanently (308) to `https://www.saferx.care/mcp`, because www.saferx.care is the primary domain on Vercel. OpenAI does not allow the address to change after approval, and its domain check reportedly fails on a redirect, so settle this before submitting: either publish `https://www.saferx.care/mcp` everywhere, or make saferx.care serve without redirecting.

## Demo video script (about 60 seconds, ChatGPT)

Record in ChatGPT with SafeRx connected, the default model, and a clean chat. No personal details on screen.

1. **0–5 s.** The empty chat. Type: "Check these with SafeRx: warfarin, aspirin, ibuprofen, St John's Wort, fish oil".
2. **5–35 s.** ChatGPT calls SafeRx: the plan, the evidence lookup, its own reading of the allowed sites, then the submission. Speed this part up if it runs long; say on screen "sped up" if you do.
3. **35–45 s.** The card arrives as the short summary: the risk counts, each pair with its risk, evidence and sources, and the High Risk warning signs. Point at the disclaimer and "Researched by your AI and checked by SafeRx. Not reviewed by a doctor or pharmacist."
4. **45–55 s.** Press "See full result". Open Warfarin + Aspirin: what the evidence says, the question for a doctor or pharmacist, the warning signs. Press one source link to show it opens the cited page.
5. **55–60 s.** Close full screen. End on ChatGPT's short reply, which does not repeat the card or tell anyone to change a medicine.

## Order at go-live

1. Merge the saferx stack and deploy production. Confirm the settled server address passes `node scripts/mcp-smoke.mjs <address>`, and set `OPENAI_APPS_CHALLENGE_TOKEN` when OpenAI's portal shows the token.
2. Make this repository public.
3. Submit to ChatGPT, then to Claude's connector directory, then the Claude plugin, then the MCP Registry.
4. Remove the preview.saferx.care alias and its DNS record.
