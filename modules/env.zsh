# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module env
# @brief Plugin environment variable helpers.
#
# @description
#
# This module provides the ability for a plugin to safely define global
# environment variables; for example, it takes care of saving the old
# value in the plugin context to be restored on unload.
#

###################################################################################################
# Public Functions

#
# @description 
#
# Normalize the value of the `$0` variable as described in
# [zero-handling](https://wiki.zshell.dev/community/zsh_plugin_standard#zero-handling).
#
# @arg $1 string The plugin's name.
# @stdout The normalized path value.
#
# @example
#    0="$(@zplugins_normalize_zero "${0}")"
#
zplugins_normalize_zero() {
    builtin emulate -L zsh

    local zero="${1}"

    zero="${ZERO:-${${zero:#${ZSH_ARGZERO}}:-${(%):-%N}}}"
    printf '%s' "${${(M)zero:#/*}:-${PWD}/${zero}}"
}
zplugins_remember_fn zplugins zplugins_normalize_zero

#
# @description 
#
# Save the state of the variable `VARNAME`.
#
# Variable values are stored in the plugin context with the name `old-VARNAME`.
# 
# @arg $1 string The plugin's name.
# @arg $2 string Name of the environment variable to save.
#
# @see @zplugins_envvar_restore
#
zplugins_envvar_save() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    local env_var="${2}"

    _zplugins_plugin_ctx_set ${plugin_name} old-${env_var} "${(P)env_var}"
}
zplugins_remember_fn zplugins zplugins_envvar_save

#
# @description 
#
# Restore the original state of the variable `VARNAME`.
#
# Variable values are stored in the plugin context with the name `old-VARNAME`.
#
# @arg $1 string The plugin's name.
# @arg $2 string Name of the environment variable to restore.
#
# @see @zplugins_envvar_save
#
zplugins_envvar_restore() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    local env_var="${2}"

    _zplugins_plugin_ctx_set old-${env_var} env_value

    : ${(P)env_var::=${env_value}}
}
zplugins_remember_fn zplugins zplugins_envvar_restore
