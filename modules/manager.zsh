# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module manager
# @brief Plugin manager implementation.
#
# @description
#
# This module has **no** public interface, it is intended only to be called by
# other modules. It defines specific behavior when used as a plugin manager as
# defined by Zsh.
#
# This module does define the following variable that may be set by the user
# before initialization to determine the required behavior.
#
# * **`ZPLUGINS_USE_AS_MANAGER`**: If set to `yes`, `true`, or `1` the plugin
#     will act as a limited plugin manager.
#

###################################################################################################
# Global State

typeset -g ZPLUGINS_USE_AS_MANAGER=${ZPLUGINS_USE_AS_MANAGER:-no}

###################################################################################################
# Private Functions

# @internal
_zplugins_manager_actual_init() {
    local as_manager plugin_data plugin_list dir_list dir

    # 1. Set the as-manager flags as needed.
    if [[ "${ZPLUGINS_USE_AS_MANAGER}" =~ (#i)(true|yes|1) ]]; then
        _zplugins_ctx_set as-manager yes
        as_manager=0
    else
        _zplugins_ctx_set as-manager no
        as_manager=1
    fi

    # 2. If necessary setup the zsh managed plugin variables.
    if [[ (! -v zsh_loaded_plugins && ! -v PMSPEC) || ${as_manager} ]]; then
        typeset -ga zsh_loaded_plugins=()
        typeset -g PMSPEC="fbis"
    fi

    # 3. Load self as a plugin
    zplugins_metrics_start_timer plugins zplugins
    _zplugins_plugin_setup zplugins "${ZPLUGINS[_PATH]}"
    zplugins_metrics_stop_timer plugins zplugins

    # shellcheck disable=SC2086
    return ${EC_SUCCESS}
}
zplugins_remember_fn zplugins _zplugins_manager_init

# @internal
_zplugins_as_manager() {
    builtin zstyle -t ${ZPLUGINS[_CTX]} as-manager
    return $?
}
zplugins_remember_fn zplugins _zplugins_as_manager

# @internal
_zplugins_manager_update() {
    local plugin_list

    if _zplugins_as_manager ; then
        plugin_list=$(zplugins_loaded_plugin_names)
        zsh_loaded_plugins=(${(s: :)plugin_list})
        export zsh_loaded_plugins
    fi
}
zplugins_remember_fn zplugins _zplugins_manager_update
