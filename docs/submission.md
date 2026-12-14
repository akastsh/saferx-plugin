# Submitting SafeRx to the directories

Status as of 2026-12-14 (the go-live order at the end says where each submission stands). Rules were read from OpenAI's and Anthropic's current docs on that day; check each portal again before submitting, because both change often.

Every submission uses the production server, `https://saferx.care/mcp`, so it waits until SafeRx goes live. OpenAI does not allow the server's address to change after approval.

## Tested so far

- **Agent test** (`scripts/mcp-agent-eval.mjs` in the saferx repo, against preview.saferx.care, 2026-12-11): 21 of 21 questions passed and 20 on the first try. No doses were sent and no reply used a forbidden phrase. The 21 questions run from two items to ten and include brands, a misspelling, foods, supplements and a prompt-injection item.
- **Browser tests:** 94 browser tests of the website and of the card in a simulated MCP Apps host, and 396 unit tests.
- **In real apps:** the card was tested in Claude and ChatGPT with the preview connector on 2026-12-10. The fixes from that round are in. Arturo tests the new card (#63 and #64, now on preview.saferx.care) in both apps before anything is submitted.
- **Plugin manifest:** `claude plugin validate --strict .` passes.

## ChatGPT (platform.openai.com/plugins)

OpenAI changed the flow (guide read 2026-12-12: https://developers.openai.com/plugins/deploy/submission). The portal now takes a ZIP of the plugin package and connects the MCP server from it:

1. Build the ZIP: `./scripts/package-openai.sh` writes `dist/saferx-<version>.zip` (plugin.json at the root, mcp.json, the logo and LICENSE). It leaves the skill out: on the first upload (2026-12-12) OpenAI's skill check said health and medical skills are out of scope for its skill ecosystem, so the ChatGPT plugin is the MCP server alone.
2. In the portal, choose **Upload new or existing plugin**, pick the verified developer identity, and upload the ZIP. The draft opens.
3. **Metadata & Skills** lists any findings in the package; fix them and upload a corrected ZIP.
4. **MCPs**: connect `https://saferx.care/mcp` with no authentication (mcp.json already says `auth.type: "none"`, which OpenAI requires for a new public submission). The portal then shows a domain challenge token: set it as `OPENAI_APPS_CHALLENGE_TOKEN` in Vercel's production settings, redeploy, confirm `https://saferx.care/.well-known/openai-apps-challenge` returns only the token, then verify in the portal. The tool scan follows.
5. Add the demo video's link as `review.demo_recording_url` in plugin.json and upload the ZIP again, then **Submit for review** and complete the attestations. After approval, **Publish plugin**.

After publication OpenAI rescans the server daily, so tool changes need no new ZIP (use **Rescan** after a deploy); listing or skill changes do. The server's address cannot change without support.

Ready:
- The organization is verified (2026-12-11).
- `plugin.json` holds the name, a 27-character short description (the limit is 30), the long description, the category, the logo, three default prompts, and the website, support, privacy and terms URLs.
- The five positive and three negative test cases are in `plugin.json`, under `review.test_cases`.
- Every tool sets `readOnlyHint`, `destructiveHint` and `openWorldHint`, and has a title.
- The card resource sets `openai/widgetDomain` (https://saferx.care) and a CSP that lists no domains, because it loads nothing.
- No sign-in is needed, so no demo account is needed.

Still to do:
- **A demo video URL (required).** A 60-second screen recording of a check in ChatGPT; the script is under "Demo video script" below.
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
- **The plugin:** submitted separately through the same portal, from the `claude/` folder of this repository (Plugin bundle → `akastsh/saferx-plugin`, folder `claude`). The directory accepts only Markdown, text, JSON, YAML and images from an organization that isn't Verified, and it scans the whole folder it is given: at the root it refused `mcp.json`, `scripts/package-openai.sh` and the screenshots. So `claude/` holds just the manifest (with the MCP server listed in `plugin.json`), a copy of the skill, a README and the licence, and the Claude Code marketplace points at it. The directory's policy check also refuses web addresses, file names and words such as "install" or "download" in a plugin's text (it refused v1.0.0 for them on 2026-12-13), so the README has none and the skill copy is the root skill with its addresses taken out by `scripts/claude-skill.sed`. `scripts/check-claude-copy.sh` fails if the copy drifts from the root skill, if it still has a web address, or if the licence differs.

## MCP Registry (registry.modelcontextprotocol.io)

- `server.json` names the server `care.saferx/saferx`, which needs domain verification of saferx.care (DNS or HTTP).
- Publish with `mcp-publisher login dns --domain saferx.care` (or `http`), then `mcp-publisher publish`.
- The description is 95 characters (the limit is 100).

## Server address

Settled on 2026-12-11: `https://saferx.care` is the main address for the whole site, so the server is `https://saferx.care/mcp` (saferx #69). Today saferx.care still redirects (308) to www.saferx.care. At go-live, after #69 is in production, Vercel's domains swap: saferx.care serves the site and www.saferx.care redirects to it. OpenAI does not allow the address to change after approval, and its domain check reportedly needs a direct 200, so the swap comes before any submission.

## Example cards

Chats have no example-card tool any more (saferx #70): an AI shows only cards from real checks. The fifth positive test case, which used it, is now a grapefruit juice and simvastatin check.

## Demo video script (about 60 seconds, ChatGPT)

Record in ChatGPT with SafeRx connected, the default model, and a clean chat. No personal details on screen.

1. **0–5 s.** The empty chat. Type: "Check these with SafeRx: warfarin, aspirin, ibuprofen, St John's Wort, fish oil".
2. **5–35 s.** ChatGPT calls SafeRx: the plan, the evidence lookup, its own reading of the allowed sites, then the submission. Speed this part up if it runs long; say on screen "sped up" if you do.
3. **35–45 s.** The card arrives as the short summary: the risk counts, each pair with its risk, evidence and sources, and the High Risk warning signs. Point at the disclaimer and "Researched by your AI and checked by SafeRx. Not reviewed by a doctor or pharmacist."
4. **45–55 s.** Press "See full result". Open Warfarin + Aspirin: what the evidence says, the question for a doctor or pharmacist, the warning signs. Press one source link to show it opens the cited page.
5. **55–60 s.** Close full screen. End on ChatGPT's short reply, which does not repeat the card or tell anyone to change a medicine.

## Order at go-live

1. **Done 2026-12-12** (saferx #83; smoke test passed). Merge the saferx stack, with #53 (the dose check) before or with it, and deploy production. Swap Vercel's domains (saferx.care serves, www.saferx.care redirects to it), confirm `curl -I https://saferx.care/mcp` is not a redirect and `curl -I https://www.saferx.care/` answers 308 (a 301 would turn the portfolio form POST into a GET), and run `node scripts/mcp-smoke.mjs https://saferx.care/mcp`. `OPENAI_APPS_CHALLENGE_TOKEN` is set on Production (saferx #86).
2. **Done.** Make this repository public.
3. Submit:
   - **ChatGPT: submitted 2026-12-12.** Domain verified, the four tools scanned, the demo video at https://saferx.care/review/chatgpt-demo.mp4. The listing names the verified individual identity as publisher.
   - **Claude connector directory: published 2026-12-14** at https://claude.ai/directory/saferx. Submitted that morning from the agent Chrome profile (the 2026-12-12 form was never saved, because the portal keeps a draft only in its browser tab), approved within the hour as a community connector by Anthropic's automated listing review, then published. The listing icon is `https://saferx.care/mcp/saferx-icon.png`. Edits to a published listing go through review again. The live server is added as the "SafeRx" custom connector in Arturo's Claude account; the form's step 2 suggests `annotations.title` on each tool, left for after OpenAI's review so the tools don't change mid-review.
   - **Claude plugin: published 2026-12-14 as v1.0.1** (main @ 9d80f2f), listed in Claude Code, Cowork and the Claude apps, with auto-publish of later passing versions on. v1.0.0 had been refused on 2026-12-13 by the directory's automatic policy check for web addresses in its text ("Files with commands or web addresses"); #10 took them out. The portal picks up new commits about every six hours, or at once with **Submit latest version**.
   - **Grok Bot and Cursor (xAI marketplace): submitted 2026-12-14, in review.** xAI's form at https://grok.com/marketplace/submit-a-plugin lists a plugin or MCP server in Grok Bot and Cursor, and in Grok once that opens ("coming soon"); all three are ticked. Publisher and organization handle: `akastsh`, Arturo's own handle, because every MCP server he submits is listed under it. The form refuses Gmail and similar addresses, so the work email is Arturo's address on akast.sh. Logo: `https://saferx.care/mcp/saferx-icon.png`. Submitting accepted xAI's Publisher Terms; xAI says it will follow up by email. Tested in Cursor on 2026-12-14 (`cursor-agent` with Claude Sonnet 5): all four tools ran, SafeRx accepted the result, and the reply followed its rules. Tested in Grok Bot on 2026-12-14, added as a custom server by asking the bot in chat (Grok Bot has no custom connector form): the St John's wort with sertraline check returned the High Risk card. The Mac app shows the card at its full reported height; the iPhone app shows a shorter preview with a See full result button that opens the whole card.
   - **Gemini CLI extension gallery: listed 2026-12-14** at https://geminicli.com/extensions/ as `saferx-plugin`. The gallery lists public repositories with a root `gemini-extension.json` and the GitHub topic `gemini-cli-extension`; this repository got the topic on 2026-12-14, and Google's crawler listed it the same day.
   - **Gemini app: not submitted.** Google's Connected Apps platform (https://connected.google.com/console) is a preview for U.S. developers who join a waitlist. It has no health category (its categories run from music to small business finance) and needs a `.well-known/google-connected-apps` domain file. People add SafeRx in the Gemini app as a custom app by URL.
   - **MCP Registry: published 2026-12-12** as `care.saferx/saferx` 1.0.0, by DNS: the TXT record on saferx.care holds the public key, and the private key is `MCP_REGISTRY_PRIVATE_KEY` in the saferx checkout's `.env.local`. To publish a new version: `mcp-publisher login dns --domain saferx.care --private-key "$MCP_REGISTRY_PRIVATE_KEY"`, then `mcp-publisher publish` from this repository.
4. **Done 2026-12-12.** Remove the preview.saferx.care domain from Vercel and its DNS record from Porkbun.
