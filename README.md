# Aliases for Any Commands (AFAC)

A lightweight Luanti mod that allows server administrators to create custom aliases for registered chat commands.

## Features

- Create aliases for existing chat commands.
- Replace existing aliases.
- Remove aliases.
- List all configured aliases.
- Automatically save aliases between server restarts.
- Prevent conflicts with existing commands.
- Support commands registered by other mods.

## Commands

All AFAC commands require the `server` privilege.

| Command | Description |
|---|---|
| `/alias <command> <alias>` | Create or replace an alias |
| `/remove_alias <command>` | Remove an alias |
| `/alias_list` | List all aliases |

## Example

Create an alias:

    /alias teleport tp

This creates `/tp` as an alias for `/teleport`.

Remove an alias:

    /remove_alias teleport

List all aliases:

    /alias_list

## Installation

1. Download or clone this repository.
2. Place the `afac` folder into your Luanti `mods` directory.
3. Enable the mod in your world configuration.

## Requirements

- Luanti

## License

This project is licensed under the GNU General Public License v3.0.

See the [LICENSE](LICENSE) file for details.
