# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

bdtest-framework is a Tcl-based automated testing framework for network devices (routers, switches). It uses Tcl 8.5 + Expect for interactive device communication and Itcl (incr Tcl) for object-oriented design.

## Running Tests

```bash
# Start Cygwin Bash environment (default build task)
# Uses TCLLIBPATH set to lib/ directory

# Run a single test script
tclsh tests/test_show_version.tcl --protocol telnet --host 10.115.100.102 --port 23 --username admin --password admin
```

## Architecture

### Package Structure

- `lib/bdtest/network_device/` - Main framework code
  - `Device.itcl` - Base class for all network devices
  - `Router.itcl` / `Switch.itcl` - Intermediate device type classes
  - `LinuxRouter.itcl` / `LinuxSwitch.itcl` / `VxWorksSwitch.itcl` - Device-specific implementations
  - `__init__.tcl` - Package entry point, defines `connect` procedure

### Class Hierarchy

```
Device (base class)
├── Router
│   └── LinuxRouter
└── Switch
    ├── LinuxSwitch
    └── VxWorksSwitch
```

### Key APIs

- `bdtest::network_device::connect <class_name> <config>` - Creates and connects to a device
- `$device execute_command <command>` - Executes a command on the device
- `$device close` - Disconnects and cleans up
- `bdtest::network_device::close_all` - Closes all connected devices

### Logging

The framework uses `logger` from tcllib for logging. The `_log` method on Device classes accepts levels: debug, info, warn, error, crit.

## Code Style

- **Indentation**: 4 spaces (no tabs)
- **Naming**: snake_case for variables/procedures, PascalCase for Itcl classes
- **Constants**: UPPER_SNAKE_CASE
- **Comments**: Default no comments; only add when user explicitly requests
- **Magic numbers**: Must be avoided without explanation

## External Dependencies

Libraries in `lib/` are excluded from VS Code workspace (see `.vscode/settings.json`). These are loaded via `package require`:

- `Expect 5.43` - Interactive expect
- `Itcl 3.4` - Incr Tcl (object-oriented Tcl)
- `logger` (tcllib) - Logging framework
- `cmdline` (tcllib) - Command-line argument parsing

## Important Constraints

- **Do not create files** unless explicitly requested by user
- **Prefer editing existing files** over creating new ones
- **No git push/commit** - these are done manually
- **No dangerous commands** (rm -rf, sudo, chmod 777, etc.)
