# Claude Executor — Local Luau Workbench

A Windows WPF code-editor shell with Run and output console. It runs Luau locally using the standalone **Lune** executable, not inside Roblox and not by injecting into or modifying the Roblox client.

## Build
1. Install .NET 8 SDK on Windows.
2. Install Lune and put `lune.exe` on your PATH (https://github.com/lune-org/lune).
3. From this folder run: `dotnet build -c Release`
4. Run the generated app from `bin/Release/net8.0-windows/`.

The Run button writes the editor text to a temporary `.luau` file and invokes `lune run`. This prototype intentionally provides no client injection, anti-cheat bypass, or Roblox-client hooks.
