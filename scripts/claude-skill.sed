# The Claude directory refuses web addresses in a plugin's text, so its copy of the skill
# says the same things without them. check-claude-copy.sh applies these to skills/saferx/SKILL.md.
s|^compatibility: Needs the SafeRx MCP server (https://saferx.care/mcp, Streamable HTTP, no sign-in) and|compatibility: Needs the SafeRx MCP server, which this plugin connects (Streamable HTTP, no sign-in), and|
/^  homepage: https:\/\/saferx.care$/d
s|point them to the example on https://saferx.care\.|point them to the example on the SafeRx website.|
s|and that it can be added to the AI app as a connector or MCP server at `https://saferx.care/mcp`, with no sign-in\. Steps for each app are at https://saferx.care/#get-started\.|and that turning on the SafeRx plugin, or adding SafeRx as a connector, connects it with no sign-in.|
