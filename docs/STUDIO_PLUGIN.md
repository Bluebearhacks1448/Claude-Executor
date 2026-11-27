# Installing the Studio companion

1. Open Roblox Studio and create/open a test place.
2. Enable plugin development workflows as documented by Roblox Studio.
3. Create a local plugin script and paste `StudioPlugin/ClaudeExecutorPlugin.lua`.
4. Save the plugin and restart Studio if required.
5. Open **Claude Executor** from the Plugins toolbar.
6. Select a container in Explorer and insert the script. Review it before running playtests.

The plugin inserts a Script object into the selected container (or ServerScriptService if nothing is selected). It does not run the source directly.
