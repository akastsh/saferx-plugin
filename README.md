# SafeRx for AI agents

Ask your AI whether two to ten medicines, supplements, foods or drinks may interact. It researches each pair on regulator, clinical and study sites, SafeRx looks up free FDA label and PubMed evidence and opens every cited page to confirm the quote is there, and the result shows as a card with its sources.

SafeRx gives general information, not medical advice. It never says a combination is safe and never tells anyone to change a treatment: decisions stay with a doctor or pharmacist.

This repository holds:

- **A skill**, [`skills/saferx`](skills/saferx/SKILL.md). It tells the AI when to use SafeRx, how to run a check, and how to talk about the result.
- **The SafeRx MCP server**, connected for you by the plugin: `https://saferx.care/mcp` (Streamable HTTP, no sign-in). The skill needs it; without it, the AI says how to add it.

More at [saferx.care](https://saferx.care).

## Install

### Claude Code

```
/plugin marketplace add akastsh/saferx-plugin
/plugin install saferx@saferx
```

Or from a terminal: `claude plugin marketplace add akastsh/saferx-plugin && claude plugin install saferx@saferx`.

### Claude (web, desktop and mobile)

1. Add the server: open **Customize → Connectors**, choose **+ Add → Add custom connector**, paste `https://saferx.care/mcp`, choose **Continue**, set **Sign-in method** to **No sign-in**, then **Add**.
2. Add the skill: download `saferx.zip` from the [latest release](https://github.com/akastsh/saferx-plugin/releases/latest) and upload it in **Settings → Capabilities → Skills**.

### Codex and the ChatGPT desktop app

```
codex plugin marketplace add akastsh/saferx-plugin
```

Then open the Plugins Directory (`/plugins` in Codex), choose the SafeRx marketplace and install the plugin.

### VS Code and GitHub Copilot

Run **Chat: Install Plugin from Source** from the Command Palette and enter `https://github.com/akastsh/saferx-plugin`. Plugins need the `chat.plugins.enabled` setting.

### Cursor

```
git clone https://github.com/akastsh/saferx-plugin ~/.cursor/plugins/local/saferx
```

Then reload Cursor.

### Antigravity

```
agy plugin install https://github.com/akastsh/saferx-plugin
```

### Gemini CLI

```
gemini extensions install https://github.com/akastsh/saferx-plugin
```

### Any other agent

Add the skill with [`skills`](https://skills.sh):

```
npx skills add akastsh/saferx-plugin
```

And add the MCP server in your app's settings: `https://saferx.care/mcp`, Streamable HTTP, no sign-in.

## Use

Just ask, and mention SafeRx. For example:

- "Check with SafeRx: can I take ibuprofen with warfarin?"
- "Does alcohol interact with sertraline? Use SafeRx."
- "Is it OK to take fish oil, aspirin and warfarin together? Check with SafeRx."
- "Can I take St John's wort with sertraline? Use SafeRx."

Name the items only. Leave out doses and anything about yourself. A check can take a few minutes.

The server also offers a prompt, `check_interactions`, which Claude Code and VS Code list as a slash command.

## Privacy

The skill runs in your AI app and sends nothing by itself. When the AI uses the server, saferx.care receives the names of the items to check and the research the AI wrote. It looks the names up in free public services (RxNorm, openFDA and PubMed) and opens the pages the AI cited to confirm each quote. SafeRx has no account, no cookies on the server, no database and no log of what was checked; lookups stay in the server's memory for up to six hours.

The full privacy policy is at https://saferx.care/privacy, and the terms of use at https://saferx.care/terms.

## Licence

The skill and manifests are under the [MIT licence](LICENSE).
