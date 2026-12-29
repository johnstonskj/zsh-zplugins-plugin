# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module context
# @brief Manage plugin context (Zstyle) data.
#
# @description
#
# Plugin *context* data, that is the metadata used when loading the plugin,
# as well as values defined by the plugin such as aliases and functions, are
# managed using `zstyle`. This provides a hierarchical format where we can
# store all this information safely.
# 
# | Context                 | Style          | Type    | Default   | Comment                                                            |
# | ----------------------- | ------------   | ------- | --------- | ------------------------------------------------------------------ |
# |`:zplugins`              | `as-manager`   | boolean | 'no'      | determines if the manager acts as a *full* Zsh plugin manager.     |
# |`:zplugins:plugins:NAME` | `plugin-dir`   | string  | `${0:h}`  | the directory the plugin is sourced from.                          |
# |`:zplugins:plugins:NAME` | `plugin-file`  | string  | `${0:t}`  | the file the plugin is sourced from.                               |
# |`:zplugins:plugins:NAME` | `dependencies` | array   | `()`      | a list of plugin names that NAME depends upon.                     |
# |`:zplugins:plugins:NAME` | `functions`    | array   | `()`      | a list of all functions defined by the plugin.                     |
# |`:zplugins:plugins:NAME` | `aliases`      | array   | `()`      | a list of all aliases defined by the plugin.                       |
# |`:zplugins:plugins:NAME` | `old-VARNAME`  | string  | `''`      | saved value of environment variable named `VARNAME`.               |
# |`:zplugins:plugins:NAME` | `deferred`     | string  | `''`      | an expression to be `eval`-ed during the last stag of `.zshrc`.    |
# |`:zplugins:plugins:NAME` | `old-VARNAME`  | string  | `''`      | saved value of environment variable named `VARNAME`.               |
# |`:zplugins:plugins:NAME` | `path`         | array   | `()`      | a list of additional directories to add to `PATH`.                 |
#
# The public functions in this module are mainly accessors for the context
# properties above.
#
# @example
#    $ zstyle -L :zplugins:plugins:bat
#    zstyle :zplugins:plugins:bat aliases 'cat battail'
#    zstyle :zplugins:plugins:bat field_@_brief 'Set `bat` as a cat replacement.'
#    zstyle :zplugins:plugins:bat field_@_license 'MIT AND Apache-2.0'
#    zstyle :zplugins:plugins:bat field_@_name bat
#    zstyle :zplugins:plugins:bat field_@_repository https://github.com/johnstonskj/zsh-bat-plugin
#    zstyle :zplugins:plugins:bat field_@_version 0.1.1
#    zstyle :zplugins:plugins:bat functions bat_plugin_unload bat_plugin_init
#    zstyle :zplugins:plugins:bat old-MANPAGER 'sh -c '\''col -bx | bat -l man -p'\'
#    zstyle :zplugins:plugins:bat old-MANROFFOPT -c
#    zstyle :zplugins:plugins:bat plugin-dir /Users/s0j0g7m/Projects/Config/local/share/zsh/plugins/zsh-bat-plugin
#    zstyle :zplugins:plugins:bat plugin-file bat.plugin.zsh
#

###################################################################################################
# Global State

typeset -gA ZPLUGINS

ZPLUGINS[_CTX]=":zplugins"
ZPLUGINS[_PLUGINS_CTX]="${ZPLUGINS[_CTX]}:plugins"
ZPLUGINS[_CONTEXT]="${ZPLUGINS[_PLUGINS_CTX]}:zplugins"

###################################################################################################
# Public Functions

#
# @description
#
# Return the context path for the named plugin. This is the specific Zstyle path used as a prefix
# for a specific plugin's context data.
#
# @arg $1 string The plugin's name.
# @stdout The context path for the named plugin.
#
# @example
#   echo $(zplugins_plugin_context hello)
#
# This example will output ":zplugins:plugins:hello"
#
zplugins_plugin_context() {
    builtin emulate -L zsh

    local plugin_name="${1}"

    printf '%s:%s' ${ZPLUGINS[_PLUGINS_CTX]} ${plugin_name}
}
zplugins_remember_fn zplugins zplugins_plugin_context

#
# @description
#
# Return all context data stored for a specific plugin.
#
# @arg $1 string The plugin's name.
# @stdout The complete context data for the named plugin.
#
zplugins_plugin_context_data() {
    builtin emulate -L zsh

    local plugin_name="${1}"
    local plugin_context=$(zplugins_plugin_context ${plugin_name})

    printf '%s' "$(builtin zstyle -L ${plugin_context})"
}
zplugins_remember_fn zplugins zplugins_plugin_context_data

###################################################################################################
# @section Plugin-Public Functions
#
# @description
#
# These are all **internal** functions used across the zplugin plugin, it should **not** be used
# by any other plugin.
#

#
# @description
#
# Get a non-plugin scoped context value.
#
# Note: This is an **internal** function used across the zplugin manager, it should not be used
# by any other plugin.
# 
# @arg $1 string The name of the context field.
#
_zplugins_ctx_get() {
    local style_name="${1}"
    local style_value

    printf '%s' "$(builtin zstyle ${ZPLUGINS[_CTX]} ${style_name})"
}
zplugins_remember_fn zplugins _zplugins_ctx_get

#
# @description
#
# Set a non-plugin scoped context value.
#
# Note: This is an **internal** function used across the zplugin manager, it should not be used
# by any other plugin.
# 
# @arg $1 string The name of the context field.
# @arg $2 any The value to set.
#
_zplugins_ctx_set() {
    local style_name="${1}"
    local style_value="${2}"

    builtin zstyle ${ZPLUGINS[_CTX]} ${style_name} ${style_value}
}
zplugins_remember_fn zplugins _zplugins_ctx_set

#
# @description
#
# Get a plugin scoped context value.
#
# Note: This is an **internal** function used across the zplugin manager, it should not be used
# by any other plugin.
# 
# @arg $1 string The name of the plugin.
# @arg $2 string The name of the context field.
#
_zplugins_plugin_ctx_get() {
    local plugin_name="${1}";
    local style_name="${2}"
    local style_value

    builtin zstyle -s $(zplugins_plugin_context ${plugin_name}) ${style_name} style_value

    printf '%s' "${style_value}"
}
zplugins_remember_fn zplugins _zplugins_plugin_ctx_get

#
# @description
#
# Set a plugin scoped context value.
#
# Note: This is an **internal** function used across the zplugin manager, it should not be used
# by any other plugin.
# 
# @arg $1 string The name of the plugin.
# @arg $2 string The name of the context field.
# @arg $2 any The value to set.
#
_zplugins_plugin_ctx_set() {
    local plugin_name="${1}"
    local style_name="${2}"
    shift 2
    local style_value="$*"

    builtin zstyle $(zplugins_plugin_context ${plugin_name}) ${style_name} ${style_value}
}
zplugins_remember_fn zplugins _zplugins_plugin_ctx_set
