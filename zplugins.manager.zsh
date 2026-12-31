# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Plugin zplugins
# @brief Lightweight Zsh plugin pseudo-manager.
# @repository https://github.com/johnstonskj/zsh-zplugins-plugin
# @version 0.1.0
# @license MIT AND Apache-2.0
#
# @description
#
# A very bare-bones Zsh plugin manager which can be used as a set of plugin
# utilities or as a framework.
#
# ### Plugin Life-cycle
#
# The following state chart shows the basic lifecycle of a plugin, from
# nothing, through loading, unloading and shell termination.
#
# ```text
# ┊                          (○)
# ┊                           │ load
# ┊                           ▼
# ┊   ╭────────┬──────────────┴───────────────────────────────╮
# ┊   │ source ▼              loading                         │
# ┊   │   ╭────┴────╮     ╭────────────╮     ╭────────────╮   │
# ┊   │   │ sourced ├────▶︎┤ pre-loaded ├────▶︎┤ registered │   │ 
# ┊   │   ╰────┬────╯ set ╰──────┬─────╯ add ╰──────┬─────╯   │
# ┊   │        ▼                 ▼                  ▼         │
# ┊   ╰───────(×)───────────────(×)─────────────────┼─────────╯
# ┊                             ┌──◀︎────────────────┘                   
# ┊                         ╭───┴────╮
# ┊                         │ loaded ├────────────────────────┐
# ┊                         ╰───┬────╯      shell-termination │
# ┊                             │ unload                      │
# ┊                             ▼                             │
# ┊      ╭──────────┬───────────┴───────────────────╮         │
# ┊      │   remove ▼        unloading              │         │
# ┊      │   ╭──────┴───────╮        ╭──────────╮   │         │
# ┊      │   │ unregistered ├───────▶︎┤ unloaded ├─▶︎─┼──▶︎(●)◀︎──┘  
# ┊      │   ╰──────────────╯ unset  ╰─────┬────╯   │
# ┊      │                                 ▼        │
# ┊      ╰────────────────────────────────(×)───────╯
# ```
#
# Note that the symbol `(○)` denotes the initial state, `(●)` denotes the
# final state, and `(×)` denotes an error (also final) state.
#
# States:
#
# * **loading**; a compound state denoting the process of finding the source
#   file, evaluating it and registering it as a plugin.
# * **sourced**; the source file has been evaluated successfully.
# * **pre-loaded**; the plugin auto-registration tasks are completed and the
#   plugin's `_init` function has been called.
# * **registered**; the plugin has been added to the loaded plugin list.
# * **loaded**; the plugin is now running.
# * **unregistered**; the plugin has been removed from the loaded plugin list.
# * **unloaded**; the plugin's `_unload` function has been called and all
#   auto-deregistration tasks are completed.
#
# Events:
#
# * **load**; corresponds to the `@zplugins_plugin_load` function being called.
# * **source**; evaluate the plugin source file using the shell builtin
#   `source` command.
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
# system. See the [context](./context.md) module for details.
#
# ### Variables
#
# * **zplugins**: An array of strings of the form `name[=path]|` where plugin
#   names are required, however the path may be left empty **if** the plugin
#   conforms to naming conventions and exists in the directory
#   `ZPLUGINS_PLUGIN_HOME`.
# * **zplugins_bootstrap**: As above, but for bootstrap plugins required
#   before the main list is loaded.
# * **ZPLUGINS_ONLY_MODULES**: A space-speparated list of module names to be
#   loaded instead of the default (all). For advanced usage only.
# * **ZPLUGINS_PLUGIN_HOME**: A path to a directory to act as the root for
#   plugin sources without explicit paths.
#
# ### Modules
#
# * [aliases](./aliases.md)
# * [context](./context.md)
# * [env](./env.md)
# * [errors](./errors.md)
# * [fields](./fields.md)
# * [functions](./functions.md)
# * [load](./load.md)
# * [log](./log.md)
# * [manager](./manager.md)
# * [paths](./paths.md)
# * [profile](./profile.md)
# * [remotes](./remotes.md)
#

###################################################################################################
# Global State
#

#--------------------------------------------------------------------------------------------------
# In a plugin use `@zplugins_normalize_zero $"{0}"` to get a normalized path.
0="${ZERO:-${${0:#${ZSH_ARGZERO}}:-${(%):-%N}}}"
0="${${(M)0:#/*}:-${PWD}/$0}"

typeset -gA ZPLUGINS
ZPLUGINS[_PATH]="${0}"
ZPLUGINS[_MODULE_PATH]="${ZPLUGINS[_PATH]:h}/modules"
ZPLUGINS[_LOADED]=" "

#--------------------------------------------------------------------------------------------------
typeset -g ZPLUGINS_PLUGIN_HOME=${ZPLUGINS_PLUGIN_HOME:-${XDG_DATA_HOME:-${HOME}/.local/share}/zsh/plugins}

#--------------------------------------------------------------------------------------------------
# A list of all the available modules. Note this array is order dependent.
typeset -a zplugins_all_modules=(
    functions
    errors
    booleans
    path_utils
    aliases
    context
    depends
    env
    xdg
    evals
    fields
    paths
    load
    manager
    profile
    remotes
)

#--------------------------------------------------------------------------------------------------
typeset -g ZPLUGINS_ONLY_MODULES=${ZPLUGINS_ONLY_MODULES:-}

#--------------------------------------------------------------------------------------------------
# A list of all the loaded modules.
if [[ ! -v zplugins ]]; then
    typeset -ga zplugins=()
else
    typeset -ga zplugins
fi

###################################################################################################
# Private Functions

#
# @internal
#
function _zplugins_manager_load_modules() {
    builtin emulate -L zsh
    local -A module_load_metrics

    source "${ZPLUGINS[_MODULE_PATH]}/metrics.zsh" && _zplugins_metrics_module_init

    zplugins_metrics_start_timer modules log
    source "${ZPLUGINS[_MODULE_PATH]}/log.zsh" && _zplugins_log_module_init
    zplugins_metrics_stop_timer modules log

    zplugins_metrics_start_timer modules zps_log
    source "${ZPLUGINS[_MODULE_PATH]}/zps_log.zsh"
    zplugins_metrics_stop_timer modules zps_log

    if [[ -z "${ZPLUGINS_ONLY_MODULES}" ]]; then
        local -a zplugins_only=()
    else
        local -a zplugins_only=( "${(z)ZPLUGINS_ONLY_MODULES}" )
    fi

    for module in ${zplugins_all_modules[@]}; do
        if [[ ${#zplugins_only} -eq 0 || ${zplugins_only[(ie)${module}]} -le ${#zplugins_only} ]]; then
            _zplugins_log_trace zplugins "loading module: ${module}.zsh from ${ZPLUGINS[_MODULE_PATH]}"
            zplugins_metrics_start_timer modules ${module}
            source "${ZPLUGINS[_MODULE_PATH]}/${module}.zsh"
            local module_init_fn="_zplugins_${module}_module_init"
            if (( $+functions[${module_init_fn}] )); then
                eval "${module_init_fn}"
            fi
            zplugins_metrics_stop_timer modules ${module}
        fi
    done

    return ${EC_SUCCESS}
}

#
# @internal
#
function _zplugins_manager_unload_modules() {
    builtin emulate -L zsh

    for module in ${zplugins_all_modules[@]}; do
        local module_unload_fn="_zplugins_${module}_module_unload"
        if (( $+functions[${module_unload_fn}] )); then
            eval "${module_unload_fn}"
        fi
    done

    return ${EC_SUCCESS}
}

###################################################################################################
# Plugin lifecycle

function zplugins_manager_init() {
    builtin emulate -L zsh

    return ${EC_SUCCESS}
}

function zplugins_manager_unload() {
    builtin emulate -L zsh

    _zplugins_log_trace zplugins "remove the plugin's global state variable"
    unset ZPLUGINS

    _zplugins_manager_unload_modules

    return ${EC_SUCCESS}
}

_zplugins_manager_load_modules
_zplugins_manager_actual_init
_zplugins_profile_discovery

export ZSH_CACHE_HOME=$(xdg_cache_for zsh create)
export ZSH_STATE_HOME=$(xdg_state_for zsh create)
