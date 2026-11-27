# Claude Executor architecture

Claude Executor currently consists of a desktop Luau workbench and an optional Roblox Studio companion plugin.

## Supported workflow
1. Write and save Luau source in the desktop app.
2. Use standalone Luau tooling for local validation, or open Roblox Studio.
3. In Studio, install the companion plugin from `StudioPlugin/ClaudeExecutorPlugin.lua` using Studio's plugin development workflow.
4. Select a target container and use the plugin to insert a Script into the place for review and testing.

## Scope
This project does not inject into the Roblox Player process, bypass Hyperion, evade detection, read protected process memory, or defeat bans. The Studio plugin edits the current place using Studio plugin APIs. Inserted code is not executed by the plugin itself.

## Layout
- `StudioPlugin/`: companion plugin source
- `docs/`: architecture and installation notes
- desktop app: editor and local runtime integration
