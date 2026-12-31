# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module zps_log
# @brief Simple logging capability to avoid dependencies.
#
# @description
#
# This module has **no** public interface, it is intended only to be called by other modules 
# within zplugins. Other modules should use the API in the `log` module on which this is built.
#

###################################################################################################
# Public Constants

typeset -gi LOG_LEVEL_OFF
typeset -gi LOG_LEVEL_ERROR
typeset -gi LOG_LEVEL_WARNING
typeset -gi LOG_LEVEL_INFO
typeset -gi LOG_LEVEL_DEBUG
typeset -gi LOG_LEVEL_TRACE

typeset -g ZPLUGINS

###################################################################################################
# @section Plugin-Public Functions
#
# @description
#
# These are all **internal** functions used across the zplugin plugin, they should **not** be used
# by any other plugin. Each of these functions prepends the context key for the named plugin to
# the log message.
#

#
# @description
#
# Log a message, at level `LOG_LEVEL_ERROR`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @example
#    _zplugins_log_error myplugin "Oops, didn't expect the Spanish Inquisition"
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_error() {
    local plugin_name="${1}"; shift
    log_error "$(_zplugins_log_context ${plugin_name}) $*"
}

#
# @description
#
# Log a message, at level `LOG_LEVEL_WARNING`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @example
#    _zplugins_log_warning myplugin "Are you expecting the Spanish Inquisition"
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_warning() {
    local plugin_name="${1}"; shift
    log_warning "$(_zplugins_log_context ${plugin_name}) $*"
}

#
# @description
#
# Log a message, at level `LOG_LEVEL_INFO`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @example
#    _zplugins_log_info myplugin "It is an EX parrot"
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_info() {
    local plugin_name="${1}"; shift
    log_info "$(_zplugins_log_context ${plugin_name}) $*"
}

#
# @description
#
# Log a message, at level `LOG_LEVEL_DEBUG`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @example
#    _zplugins_log_debug myplugin "Are you here for the full hour argument"
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_debug() {
    local plugin_name="${1}"; shift
    log_debug "$(_zplugins_log_context ${plugin_name}) $*"
}

#
# @description
#
# Log a message, at level `LOG_LEVEL_TRACE`, on behalf of the plugin named `${1}`, with the
# provided message.
# @example
#    _zplugins_log_trace myplugin "The weight of a fully laden swallow is [redacted]"
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_trace() {
    local plugin_name="${1}"; shift
    log_trace "$(_zplugins_log_context ${plugin_name}) $*"
}

###################################################################################################
# Private Functions

# @internal
_zplugins_log_context() {
    local plugin_name="${1}"
    if [[ -n "${plugin_name}" ]]; then
        printf '%s:%s:' "${ZPLUGINS[_PLUGINS_CTX]}" "${plugin_name}"
    else
        printf '%s:' "${ZPLUGINS[_CTX]}"
    fi
}
