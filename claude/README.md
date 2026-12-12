# SafeRx plugin for Claude

Ask Claude whether two to ten medicines, supplements, foods or drinks may interact. Claude researches each pair on regulator, clinical and study sites, SafeRx looks up public FDA label and PubMed evidence and opens every cited page to confirm the quote is there, and the result shows as a card with its sources.

SafeRx gives general information, not medical advice. It never says a combination is safe and never tells anyone to change a treatment: decisions stay with a doctor or pharmacist.

This plugin holds:

- **A skill**, [`skills/saferx`](skills/saferx/SKILL.md). It tells Claude when to use SafeRx, how to run a check, and how to talk about the result.
- **The SafeRx MCP server**, `https://saferx.care/mcp` (Streamable HTTP, no sign-in), listed in `.claude-plugin/plugin.json`.

Only the names of the items being checked reach SafeRx, never doses or personal details. See the [privacy policy](https://saferx.care/privacy).

More at [saferx.care](https://saferx.care). Other apps and install steps: [the repository's README](https://github.com/akastsh/saferx-plugin#readme).
