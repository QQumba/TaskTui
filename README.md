# TaskTui

Interactive terminal UI for [Taskfile](https://taskfile.dev). Fuzzy-search a task, fill in its variables, run it.

## Requirements

- [.NET 9 SDK](https://dotnet.microsoft.com/download) (to build; the published exe needs only the .NET 9 runtime)
- [`task`](https://taskfile.dev/installation/) on `PATH` (TaskTui shells out to `task <name> VAR=value ...`)

## Install / update

```powershell
powershell -ExecutionPolicy Bypass -File publish.ps1 <install-dir>
```

(or just `.\publish.ps1 <install-dir>` if your execution policy allows scripts). This produces a single `TaskTui.exe` in `<install-dir>`. Add that folder to `PATH` once, then run `TaskTui` from any directory containing a Taskfile. Re-run the script after code changes to update.

For a standalone exe that doesn't need the .NET runtime (~70 MB), set `<SelfContained>true</SelfContained>` in `TaskTui.csproj`.

## Usage

1. Pick a task (type to search; recently used tasks are listed first).
2. Answer a prompt for each variable. `Enter` accepts the default, which is editable in place. Cancel to go back to the task list.
3. The task runs. Then `Enter` returns to the list, `R` re-runs with the same variables.

## Configuration

There is no config file. Everything is derived from the Taskfile in the **current directory**, checked in this order:
`Taskfile.yml`, `taskfile.yml`, `Taskfile.yaml`, `taskfile.yaml`, then the same four names with `.dist`.

- **Prompted variables** are only those listed in a task's `requires.vars`. Other vars are not prompted.
- **Default value precedence:** cached value (last one you entered) > task-level `vars` > file-level `vars`.
- Variables with no default must be filled in; variables with a default may be left empty (the default is used).
- Only the top-level Taskfile is read: `includes` and tasks defined in them are not listed.

## Cache

`tasktui.cache.json` is written to the **current directory** (consider git-ignoring it). It holds:

- `latestTasks`: the last 10 tasks run, most recent first.
- `vars`: last value per variable name. Values are shared across all tasks, so `PORT` entered for one task is the default for every task requiring `PORT`.

Delete the file to reset. A corrupt file is silently ignored.

## Development

```powershell
dotnet build
dotnet test
```

`TaskTui/taskfile.yaml` is a sample Taskfile (copied to the output dir) for trying the UI: `cd TaskTui; dotnet run`.
