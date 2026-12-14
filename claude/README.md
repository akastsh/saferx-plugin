# SafeRx plugin for Claude

Ask Claude whether two to ten medicines, supplements, foods or drinks may interact. Claude researches each pair on regulator, clinical and study sites, SafeRx looks up public FDA label and PubMed evidence and opens every cited page to confirm the quote is there, and the result shows as a card with its sources.

SafeRx gives general information, not medical advice. It never says a combination is safe and never tells anyone to change a treatment: decisions stay with a doctor or pharmacist.

This plugin holds:

- **A skill** that tells Claude when to use SafeRx, how to run a check, and how to talk about the result.
- **The SafeRx MCP server** (Streamable HTTP, no sign-in), which the plugin connects.

Only the names of the items being checked reach SafeRx, never doses or personal details. The privacy policy and terms are on the SafeRx website.
