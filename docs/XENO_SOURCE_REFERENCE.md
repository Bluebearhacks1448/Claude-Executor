# Xeno Executor source reference

This document records architectural observations from the public Xeno repository as a reference for Claude Executor's editor and Studio workflow. It is not a port of Xeno's Roblox-client execution or memory-manipulation components.

## Source
- https://github.com/zenixbot0101/Open-Source-External-Script-Executor
- Search-result README describes a C++ external project with a WPF UI prototype, a native component, and dependencies including httplib, xxhash, and zstd. It explicitly characterizes the method as detected and warns about vulnerabilities.

## Patterns worth applying to Claude Executor
- Keep UI and core services separated; the referenced project has a native component and a WPF UI.
- Keep user-facing status and error output visible and actionable.
- Make dependencies explicit and version-controlled rather than relying on PATH.
- Prefer small interfaces between editor, runtime/test harness, and UI.
- Treat external code as untrusted: review license, provenance, build instructions, and security before reuse.

## Claude Executor implementation plan
- Keep the desktop editor a standalone Luau/Lune test workbench.
- Improve editor ergonomics: tabs, file open/save, basic syntax highlighting, line numbers, and clear diagnostics.
- Use the Studio plugin API for place-context editing/insertion and Studio-side testing.
- Do not port process injection, Roblox memory modification, anti-cheat evasion, or stealth features.

## License and provenance
Review the source repository's license and individual file provenance before copying or adapting code. This document is a reference, not a claim that Xeno code has been copied.
