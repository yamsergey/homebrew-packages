# Homebrew tap for DTA

[DTA (Development Tools for Android)](https://github.com/yamsergey/dta) shows what a running Android app does: its screen as one View/Compose tree, its network traffic, data and runtime, from the terminal, Android Studio or a coding agent.

## Install

```bash
brew install yamsergey/packages/dta-cli
```

Needs Java 21 or newer (the formula installs it) and adb on `PATH` or `ANDROID_HOME`.

## Use

```bash
cd path/to/your/android/project
dta run                         # build the debug variant with DTA, install, launch, wait for "DTA connected"
dta layout --text Pay           # the screen tree, filtered
dta network list --status 4xx   # captured traffic
dta mcp                         # stdio MCP server for coding agents
```

`dta --help` lists every command.

Documentation: https://yamsergey.github.io/dta/

## Formulae

| Formula | What |
|---|---|
| **dta-cli** | The `dta` command, current release |
| **adt-cli** | Deprecated: old 0.9 name. `brew uninstall adt-cli && brew install yamsergey/packages/dta-cli` |

## Update

```bash
brew upgrade dta-cli
```
