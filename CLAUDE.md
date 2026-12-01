# TaskTui

.NET 9 console app (Spectre.Console + YamlDotNet): interactive picker for Taskfile tasks. It prompts for each task's `requires.vars`, caches the answers, and runs `task <name> VAR=value`. See README.md for user-facing behavior.

## Layout

- `TaskTui/Program.cs`: state loop over `AppState` (SelectTask -> SelectVariables -> RunTask -> back).
- `TaskTui/Steps.cs`: one method per state, all UI and process spawning.
- `TaskTui/TaskFileReader.cs`: finds and parses the Taskfile in the CWD, builds `RunnableTask`s and resolves default values.
- `TaskTui/Cache.cs`, `CacheExtensions.cs`: JSON cache (`tasktui.cache.json` in CWD), saved on `Dispose`.
- `TaskTui/CancellableTextPrompt.cs`: custom prompt with editable default and cancel.
- `TaskTui/taskfile.yaml`: sample Taskfile for manual testing, not part of the app logic.
- `TaskTui.UnitTests/`: tests for the cache only.

## Things to know

- Cwd-relative: the Taskfile and the cache file are both read from the current directory.
- Cache vars are keyed by variable name only, shared across tasks, and override Taskfile defaults.
- Only top-level tasks and `requires.vars` are supported (no `includes`, no other var sources).
- Cache is loaded and saved via `using var cache = new Cache()` at each step; keep that pattern so state is persisted.
- Publish: `publish.ps1 <dir>` makes a single-file framework-dependent `TaskTui.exe` (settings in the csproj). Script execution may be disabled; use `powershell -ExecutionPolicy Bypass -File publish.ps1 <dir>`.
- Interactive UI: you cannot drive it meaningfully from a non-TTY shell. Verify logic via unit tests (`dotnet test`) and `dotnet build`.
- Tests that touch cache files use JSON files in `TaskTui.UnitTests/`.
