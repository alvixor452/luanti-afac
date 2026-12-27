local storage = core.get_mod_storage()

local aliases = {}
local managed_commands = {
    alias = true,
    remove_alias = true,
    alias_list = true,
}

local function save_aliases()
    storage:set_string("aliases", core.serialize(aliases))
end

local function load_aliases()
    local saved = storage:get_string("aliases")

    if saved == "" then
        return
    end

    local data = core.deserialize(saved)

    if type(data) == "table" then
        aliases = data
    end
end

local function register_alias(command_name, alias_name)
    local command = core.registered_chatcommands[command_name]

    if not command then
        return false, "Command /" .. command_name .. " does not exist!"
    end

    if managed_commands[command_name] then
        return false, "AFAC commands cannot be aliased!"
    end

    if managed_commands[alias_name] then
        return false, "This alias name is reserved by AFAC!"
    end

    if core.registered_chatcommands[alias_name] then
        return false, "Command /" .. alias_name .. " already exists!"
    end

    -- Remove the previous alias for this command.
    if aliases[command_name] then
        core.unregister_chatcommand(aliases[command_name])
    end

    aliases[command_name] = alias_name

    core.register_chatcommand(alias_name, table.copy(command))

    save_aliases()

    return true, "Alias /" .. alias_name .. " created for /" .. command_name .. "."
end

local function remove_alias(command_name)
    local alias_name = aliases[command_name]

    if not alias_name then
        return false, "No alias exists for /" .. command_name .. "."
    end

    core.unregister_chatcommand(alias_name)
    aliases[command_name] = nil

    save_aliases()

    return true, "Alias /" .. alias_name .. " removed."
end

load_aliases()

-- Restore saved aliases.
core.register_on_mods_loaded(function()
    for command_name, alias_name in pairs(aliases) do
        local command = core.registered_chatcommands[command_name]

        if command and not core.registered_chatcommands[alias_name] then
            core.register_chatcommand(alias_name, table.copy(command))
        else
            aliases[command_name] = nil
        end
    end

    save_aliases()
end)

core.register_chatcommand("alias", {
    params = "<command> <alias>",
    description = "Create or replace a command alias",
    privs = { server = true },

    func = function(name, param)
        local command_name, alias_name = param:match("^(%S+)%s+(%S+)$")

        if not command_name or not alias_name then
            return false, "Usage: /alias <command> <alias>"
        end

        return register_alias(command_name, alias_name)
    end,
})

core.register_chatcommand("remove_alias", {
    params = "<command>",
    description = "Remove an alias from a command",
    privs = { server = true },

    func = function(name, param)
        local command_name = param:match("^(%S+)$")

        if not command_name then
            return false, "Usage: /remove_alias <command>"
        end

        return remove_alias(command_name)
    end,
})

core.register_chatcommand("alias_list", {
    description = "List all command aliases",
    privs = { server = true },

    func = function()
        local result = {}

        for command_name, alias_name in pairs(aliases) do
            table.insert(result, "/" .. command_name .. " → /" .. alias_name)
        end

        if #result == 0 then
            return true, "No command aliases have been created."
        end

        table.sort(result)

        return true, "AFAC aliases:\n" .. table.concat(result, "\n")
    end,
})

core.log("action", "[AFAC] Aliases for Any Commands loaded.")
