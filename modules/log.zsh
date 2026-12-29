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
# Plugin-Public Func[ions]

#
# @description
#
# @arg $1 string plugin name
#
_zplugins_log_error() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_ERROR} "${plugin_name}" "[error] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_error

# @internal
_zplugins_log_warning() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_WARNING} "${plugin_name}" "[warning] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_warning

# @internal
_zplugins_log_info() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_INFO} "${plugin_name}" "[info] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_info

# @internal
_zplugins_log_debug() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_DEBUG} "${plugin_name}" "[debug] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_debug

# @internal
_zplugins_log_trace() {
    local plugin_name="${1}"
    shift
    _zplugins_log ${_ZPLOG_LEVEL_TRACE} "${plugin_name}" "[trace] $*"
}
# zplugins_remember_fn zplugins _zplugins_log_trace

# @internal
_zplugins_logfmt_array() {
    local name=$1
    printf '%s' "( ${(P)name[*]} )"
}
# zplugins_remember_fn zplugins _zplugins_logfmt_array

# @internal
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

# @internal
_zplugins_log_level() {
    case ${ZPLUGINS_LOG} in
        0|off|OFF)
            printf '%s' ${_ZPLOG_LEVEL_OFF} ;;
        1|error|ERROR)
            printf '%s' ${_ZPLOG_LEVEL_ERROR} ;;
        2|warning|WARNING)
            printf '%s' ${_ZPLOG_LEVEL_WARNING} ;;
        3|info|INFO)
            printf '%s' ${_ZPLOG_LEVEL_INFO} ;;
        4|debug|DEBUG)
            printf '%s' ${_ZPLOG_LEVEL_DEBUG} ;;
        5|trace|TRACE)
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
