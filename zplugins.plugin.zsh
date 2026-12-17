# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Plugin zplugins
# @brief Zsh plugin to provide standard plugin functionality for plugin development.
# @repository https://github.com/johnstonskj/zsh-zplugins-plugin
# @version 0.1.0
# @license MIT AND Apache-2.0
#
# @description
#
# A very bare-bones Zsh plugin manager which can be used as a set of plugin utilities or as a framework.
#
# ### Plugin Life-cycle
#
# The following state chart shows the basic lifecycle of a plugin, from nothing, through loading,
# unloading and shell termination.
#
# ```text
# .                        (○)
# .                         │ load
# .                         ▼
# . ╭────────┬──────────────┴───────────────────────────────╮
# . │ source ▼              loading                         │
# . │   ╭────┴────╮     ╭────────────╮     ╭────────────╮   │
# . │   │ sourced ├────▶︎┤ pre-loaded ├────▶︎┤ registered │   │ 
# . │   ╰────┬────╯ set ╰──────┬─────╯ add ╰──────┬─────╯   │
# . │        ▼                 ▼                  ▼         │
# . ╰───────(×)───────────────(×)─────────────────┼─────────╯
# .                           ┌──◀︎────────────────┘                   
# .                       ╭───┴────╮
# .                       │ loaded ├────────────────────────┐
# .                       ╰───┬────╯      shell-termination │
# .                           │ unload                      │
# .                           ▼                             │
# ​.    ╭──────────┬───────────┴───────────────────╮         │
# .    │   remove ▼        unloading              │         │
# .    │   ╭──────┴───────╮        ╭──────────╮   │         │
# .    │   │ unregistered ├───────▶︎┤ unloaded ├─▶︎─┼──▶︎(●)◀︎──┘  
# .    │   ╰──────────────╯ unset  ╰─────┬────╯   │
# .    │                                 ▼        │
# .    ╰────────────────────────────────(×)───────╯
# ```
#
# Note that the symbol `(○)` denotes the initial state, `(●)` denotes the final state, and `(×)` denotes an error (also final) state.
#
# States:
#
# * **loading**; a compound state denoting the process of finding the source file, evaluating it and registering it as a plugin.
# * **sourced**; the source file has been evaluated successfully.
# * **pre-loaded**; the plugin auto-registration tasks are completed and the plugin's `_init` function has been called.
# * **registered**; the plugin has been added to the loaded plugin list.
# * **loaded**; the plugin is now running.
# * **unregistered**; the plugin has been removed from the loaded plugin list.
# * **unloaded**; the plugin's `_unload` function has been called and all auto-deregistration tasks are completed.
#
# Events:
#
# * **load**; corresponds to the `@zplugins_plugin_load` function being called.
# * **source**; evaluate the plugin source file using the shell builtin `source` command.
# * **set**; set up the plugin by registering any relevant components.
# * **add**; add the plugin to the managed list.
# * **unload**; corresponds to the `@zplugins_plugin_unload` function being called.
# * **shell-termination**; when a shell exits by any means.
# * **remove**; remove the plugin from the managed list.
# * **unset**; tear down the plugin by deregistering any relevant components.
#
# ### Plugin State Management
#
# Rather than rely on global variables as described in
# [standard-plugins-hash](https://wiki.zshell.dev/community/zsh_plugin_standard#standard-plugins-hash)
# settings for this plugin itself and those it manages are stored in the zstyle
# system.
# 
# | Context                 | Style          | Type    | Default   | Comment                                              |
# | ----------------------- | ------------   | ------- | --------- | ---------------------------------------------------- |
# |`:zplugins`              | `as-manager`   | boolean | 'no'      | determines if the plugin acts as a plugin manager.   |
# |`:zplugins:plugins:NAME` | `plugin-dir`   | string  | `${0:h}`  | the directory the plugin is sourced from.            |
# |`:zplugins:plugins:NAME` | `plugin-file`  | string  | `${0:t}`  | the file the plugin is sourced from.                 |
# |`:zplugins:plugins:NAME` | `dependencies` | array   | `()`      | a list of plugin names that NAME depends upon.       |
# |`:zplugins:plugins:NAME` | `functions`    | array   | `()`      | a list of all functions defined by the plugin.       |
# |`:zplugins:plugins:NAME` | `aliases`      | array   | `()`      | a list of all aliases defined by the plugin.         |
# |`:zplugins:plugins:NAME` | `path`         | array   | `()`      | a list of additional directories to add to `PATH`.   |
# |`:zplugins:plugins:NAME` | `fpath`        | array   | `()`      | a list of additional directories to add to `FPATH`.  |
# |`:zplugins:plugins:NAME` | `old-VARNAME`  | string  | `''`      | saved value of environment variable named `VARNAME`. |
#
# ### Variables
#
# * **zplugins**: An array of strings of the form `name[=path]|` where plugin names are
#     required, however the path may be left empty **if** the plugin conforms to naming
#     conventions and exists in the directory `ZPLUGINS_PLUGIN_HOME`.
# * **ZPLUGINS_ONLY_MODULES**: A space-speparated list of module names to be loaded instead
#     of the default (all). For advanced usage only.
# * **ZPLUGINS_PLUGIN_HOME**: A path to a directory to act as the root for plugin sources
#     without explicit paths.
#
# ### Modules
#
# * [aliases](./modules/aliases.md)
# * [context](./modules/context.md)
# * [env](./modules/env.md)
# * [errors](./modules/errors.md)
# * [fields](./modules/fields.md)
# * [functions](./modules/functions.md)
# * [load](./modules/load.md)
# * [log](./modules/log.md)
# * [manager](./modules/manager.md)
# * [paths](./modules/paths.md)
#

###################################################################################################
# @section setup
# @description Standard path and variable setup.
#

# In a plugin use `@zplugins_normalize_zero $"{0}"` to get a normalized path.
0="${ZERO:-${${0:#${ZSH_ARGZERO}}:-${(%):-%N}}}"
0="${${(M)0:#/*}:-${PWD}/$0}"

typeset -gA ZPLUGINS
ZPLUGINS[_PATH]="${0}"
ZPLUGINS[_MODULE_PATH]="${ZPLUGINS[_PATH]:h}/modules"
ZPLUGINS[_LOADED]=" "

typeset -g ZPLUGINS_ONLY_MODULES=${ZPLUGINS_ONLY_MODULES:-}
typeset -g ZPLUGINS_PLUGIN_HOME=${ZPLUGINS_PLUGIN_HOME:-${XDG_DATA_HOME:-${HOME}/.local/share}/zplugins}

if [[ ! -v zplugins ]]; then
    typeset -ga zplugins=()
else
    typeset -ga zplugins
fi



###################################################################################################
# @section modules
# @description Load the rest of the modules.
#

source "${ZPLUGINS[_MODULE_PATH]}/log.zsh"

declare -a zplugins_all_modules=( # Note this array is order dependent.
    errors
    booleans
    functions
    aliases
    context
    depends
    env
    fields
    load
    manager
    paths
)
declare -a zplugins_only=( "${(z)ZPLUGINS_ONLY_MODULES}" )

for module in ${zplugins_all_modules[@]}; do
    if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)${module}]} -le ${#zplugins_only} ]]; then
        source "${ZPLUGINS[_MODULE_PATH]}/${module}.zsh"
    fi
done

if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)aliases]} -le ${#zplugins_only} ]]; then
    source "${ZPLUGINS[_MODULE_PATH]}/aliases.zsh"
fi

if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)context]} -le ${#zplugins_only} ]]; then
    source "${ZPLUGINS[_MODULE_PATH]}/context.zsh"
fi

if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)env]} -le ${#zplugins_only} ]]; then
    source "${ZPLUGINS[_MODULE_PATH]}/env.zsh"
fi

if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)fields]} -le ${#zplugins_only} ]]; then
    source "${ZPLUGINS[_MODULE_PATH]}/fields.zsh"
fi

if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)load]} -le ${#zplugins_only} ]]; then
    source "${ZPLUGINS[_MODULE_PATH]}/load.zsh"
fi

if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)manager]} -le ${#zplugins_only} ]]; then
    source "${ZPLUGINS[_MODULE_PATH]}/manager.zsh"
fi

if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)paths]} -le ${#zplugins_only} ]]; then
    source "${ZPLUGINS[_MODULE_PATH]}/paths.zsh"
fi

if [[ ${#zplugins_only} -eq 0 || ${zplugin_sonly[(ie)profile]} -le ${#zplugins_only} ]]; then
    source "${ZPLUGINS[_MODULE_PATH]}/profile.zsh"
fi

unset zplugins_only

############################################################################
# @section lifecycle
# @description Plugin lifecycle functions.
#

# @internal
zplugins_plugin_init() {
    builtin emulate -L zsh

    .zplugins_profile_discovery

    .zplugins_manager_init

    return EC_SUCCESS
}

# @internal
zplugins_plugin_unload() {
    builtin emulate -L zsh

    .zplugins_log_trace zplugins "remove the plugin's global state variable"
    unset ZPLUGINS

    return EC_SUCCESS
}
