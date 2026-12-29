# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module log
# @brief Simple logging capability to avoid dependencies.
#
# @description
#
# This module has **no** public interface, it is intended only to be called by
# other modules. Other modules should depend on the `zsh-shlog`plugin` for more
# full-featured logging. *shlog* is also by default a bootstrap plugin so it
# should be available immediately for plugins to utilize.
#
# ### Variables
#
# * **`ZPLUGINS_LOG`**: TBD
# * **`ZPLUGINS_LOG_FILE`**: TBD
#

###################################################################################################
# Public Constants

typeset -gi _ZPLOG_LEVEL_OFF=0
typeset -gi _ZPLOG_LEVEL_ERROR=1
typeset -gi _ZPLOG_LEVEL_WARNING=2
typeset -gi _ZPLOG_LEVEL_INFO=3
typeset -gi _ZPLOG_LEVEL_DEBUG=4
typeset -gi _ZPLOG_LEVEL_TRACE=5

###################################################################################################
# Global State

typeset -g ZPLUGINS_LOG=${ZPLUGINS_LOG:-${_ZPLOG_LEVEL_ERROR}}
typeset -g ZPLUGINS_LOG_FILE=${ZPLUGINS_LOG_FILE:-}

###################################################################################################
# @section Plugin-Public Functions
#
# @description
#
# These are all **internal** functions used across the zplugin plugin, they should **not** be used
# by any other plugin.
#

#
# @description
#
# Log a message, at level `_ZPLOG_LEVEL_ERROR`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_error() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_ERROR} "${plugin_name}" "[error] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_error

#
# @description
#
# Log a message, at level `_ZPLOG_LEVEL_WARNING`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_warning() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_WARNING} "${plugin_name}" "[warning] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_warning

#
# @description
#
# Log a message, at level `_ZPLOG_LEVEL_INFO`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_info() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_INFO} "${plugin_name}" "[info] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_info

#
# @description
#
# Log a message, at level `_ZPLOG_LEVEL_DEBUG`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_debug() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_DEBUG} "${plugin_name}" "[debug] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_debug

#
# @description
#
# Log a message, at level `_ZPLOG_LEVEL_TRACE`, on behalf of the plugin named `${1}`, with the
# provided message.
#
# @arg $1 string The source plugin's name
# @arg $@ any The content of the log message
#
_zplugins_log_trace() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_TRACE} "${plugin_name}" "[trace] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_trace

#
# @description
#
# Format an array in a manner that it can easily be included in a log message.
#
# @arg $1 string The name of an array variable.
# 
# @stdout A *pretty-printed* version of the array.
#
# @example
#   local -a arr=(hello my friend)
#   _zplugins_logfmt_array arr      # => ( hello my friend )
#
_zplugins_logfmt_array() {
    local name=$1
    printf '%s' "( ${(P)name[*]} )"
}
# zplugins_remember_fn zplugins _zplugins_logfmt_array

#
# @description
#
# Format an associative array in a manner that it can easily be included in a log message.
#
# @arg $1 string The name of an associative array variable.
# 
# @stdout A *pretty-printed* version of the array.
#
# @example
#   local -A arr=(hello 1 my 2 friend 3)
#   _zplugins_logfmt_assoc_array arr      # => { friend: '3', hello: '1', my: '2' }
#
_zplugins_logfmt_assoc_array() {
    local name=$1
    local -a out=()
    local key value

    if [[ -n "${(P)name[*]}" ]]; then
        for key in "${(@Pko)name}"; do
            value="${${(P)name}[$key]}"
            out+=("${key}: '${value}'")
        done
        printf '{ %s }' ${(j:, :)out}
    else
        printf '{}'
    fi
}
# zplugins_remember_fn zplugins _zplugins_logfmt_assoc_array

###################################################################################################
# Private Functions

#
# @internal
#
# @description
#
# Parse the environment variable `ZPLUGINS_LOG` into a canonical integer form. The variable allows
# for both the integer form and a readable name such as `error` or `debug`.
#
_zplugins_log_level() {
    case ${ZPLUGINS_LOG:l} in
        0|off)
            printf '%s' ${_ZPLOG_LEVEL_OFF} ;;
        1|error)
            printf '%s' ${_ZPLOG_LEVEL_ERROR} ;;
        2|warning|warn)
            printf '%s' ${_ZPLOG_LEVEL_WARNING} ;;
        3|information|info)
            printf '%s' ${_ZPLOG_LEVEL_INFO} ;;
        4|debug)
            printf '%s' ${_ZPLOG_LEVEL_DEBUG} ;;
        5|trace)
            printf '%s' ${_ZPLOG_LEVEL_TRACE} ;;
        *)
            printf '%s' ${_ZPLOG_LEVEL_ERROR} ;;
    esac
}
# zplugins_remember_fn zplugins _zplugins_log_level

# @internal
_zplugins_log() {
    local level=${1}
    shift
    if [[ $(_zplugins_log_level) -ge ${level} ]]; then
        local context
        local plugin_name="${1}"
        if [[ -n "${plugin_name}" ]]; then
            context="${ZPLUGINS[_PLUGINS_CTX]}:${plugin_name}"
        else
            context="${ZPLUGINS[_CTX]}"
        fi
        shift

        local caller="${funcstack[2]}"
        if [[ "${caller}" == _zplugins_log_* ]]; then
            local caller="${funcstack[3]}"
        fi
        if [[ -n "${caller}" ]]; then
            caller=" $(basename ${caller}) ❱"
        fi

        local line="$(gdate -Ins) ❱ ${context} ❱${caller} $*"
        if [[ -z "${ZPLUGINS_LOG_FILE}" ]]; then
            echo "${line}"
        else
            echo "${line}" >> ${ZPLUGINS_LOG_FILE}
        fi
    fi
}
# zplugins_remember_fn zplugins _zplugins_log

#
# @internal
#
# @description 
#
# Called by the plugin manager to unload and unset any global state.
#
_zplugins_log_module_unload() {
    typeset +r _ZPLOG_LEVEL_OFF
    unset _ZPLOG_LEVEL_OFF
    typeset +r _ZPLOG_LEVEL_ERROR
    unset _ZPLOG_LEVEL_ERROR
    typeset +r _ZPLOG_LEVEL_WARNING
    unset _ZPLOG_LEVEL_WARNING
    typeset +r _ZPLOG_LEVEL_INFO
    unset _ZPLOG_LEVEL_INFO
    typeset +r _ZPLOG_LEVEL_DEBUG
    unset _ZPLOG_LEVEL_DEBUG
    typeset +r _ZPLOG_LEVEL_TRACE
    unset _ZPLOG_LEVEL_TRACE
}
