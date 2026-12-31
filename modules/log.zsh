# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: Module shlog
# @brief: Logging utility functions for shell scripts.
#
# @description
# 
# A relatively complete shell logging facility.
#
# ### Variables
#
# * `LOG_NOCOLOR`: Colorize output; default is `0`.
# * `LOG_LEVEL`: The log level filter; default is `LOG_LEVEL_OFF`.
# * `LOG_FORMATTER`: The event formatter function; default is `log_formatter_default`.
#

###################################################################################################
# @section Global Constants
#

if [[ -z "${LOG_LEVEL_OFF}" ]]; then
    typeset -gir LOG_LEVEL_OFF=0
fi
if [[ -z "${LOG_LEVEL_CRITICAL}" ]]; then
    typeset -gir LOG_LEVEL_CRITICAL=1
fi
if [[ -z "${LOG_LEVEL_ERROR}" ]]; then
    typeset -gir LOG_LEVEL_ERROR=2
fi
if [[ -z "${LOG_LEVEL_WARNING}" ]]; then
    typeset -gir LOG_LEVEL_WARNING=3
fi
if [[ -z "${LOG_LEVEL_INFO}" ]]; then
    typeset -gir LOG_LEVEL_INFO=4
fi
if [[ -z "${LOG_LEVEL_DEBUG}" ]]; then
    typeset -gir LOG_LEVEL_DEBUG=5
fi
if [[ -z "${LOG_LEVEL_TRACE}" ]]; then
    typeset -gir LOG_LEVEL_TRACE=6
fi

###################################################################################################
# @section Global Variables
#
# @description
#
# These are client assignable, they need to be stand-alone to allow for customization.
#

typeset -g LOG_NOCOLOR=${LOG_NOCOLOR:-0}                          # 0 means colorize.
typeset -g LOG_LEVEL=${LOG_LEVEL:-${LOG_LEVEL_OFF}}               # no logging by default.
typeset -g LOG_FORMATTER=${LOG_FORMATTER:-log_formatter_default}  # message formatter.

###################################################################################################
# @section Global State
#
# @description
#
# The environment variable `LOG_CONFIG` is a dictionary and contains the following keys.
#
# - `_COLORS`: the color set for each log level
# - `_DATE_CMD`: the command used to fetch the date/time
# - `_ICONS`: the icon character for each log level
# - `_LEVEL_COUNT`: the number of log levels
# - `_NAMES` the display name for each log level
# - `_SCOPES`: the scope stack
#

typeset -gA LOG_CONFIG

###################################################################################################
# @section Logging Events
#
# @description 
#
# These are the primary client functions used for logging events and messages. This API should be
# familiar to most as it's pretty common across languages.
#

#
# @description
#
# Log the provided message as an event with the level `LOG_LEVEL_CRITICAL`.
#
# @arg $@ any The message to display.
#
function log_critical() {
    emulate -L zsh

    log_event ${LOG_LEVEL_CRITICAL} "$@"
}

#
# @description
#
# Log the provided message as an event with the level `LOG_LEVEL_ERROR`.
#
# @arg $@ any The message to display.
#
function log_error() {
    emulate -L zsh

    log_event ${LOG_LEVEL_ERROR} "$@"
}

#
# @description
#
# Log the provided message as an event with the level `LOG_LEVEL_WARNING`.
#
# @arg $@ any The message to display.
#
function log_warning() {
    emulate -L zsh

    log_event ${LOG_LEVEL_WARNING} "$@"
}

#
# @description
#
# Log the provided message as an event with the level `v`.
#
# @arg $@ any The message to display.
#
function log_info() {
    emulate -L zsh

    log_event ${LOG_LEVEL_INFO} "$@"
}

#
# @description
#
# Log the provided message as an event with the level `LOG_LEVEL_DEBUG`.
#
# @arg $@ any The message to display.
#
function log_debug() {
    emulate -L zsh

    log_event ${LOG_LEVEL_DEBUG} "$@"
}

#
# @description
#
# Log the provided message as an event with the level `LOG_LEVEL_TRACE`.
#
# @arg $@ any The message to display.
#
function log_trace() {
    emulate -L zsh

    log_event ${LOG_LEVEL_TRACE} "$@"
}

#
# @description
#
# Log the provided message as an event with the level `LOG_LEVEL_CRITICAL` and exit the
# program with the exit code provided.
#
# @arg $1 int The exit code to use when exiting.
# @arg $@ any The message to display.
#
function log_panic() {
    emulate -L zsh

    local -i exit_code=${1}
    shift

    log_critical "$@"

    exit ${exit_code}
}

#
# @description
#
# Log an event with the level and message provided. This function will enrich the event
# with additional properties before calling the currently assigned formatter function in
# the environment variable `LOG_FORMATTER`.
#
# @arg $1 level The log level for this event.
# @arg $@ any The message to display.
#
function log_event() {
    emulate -L zsh

    local level=${1}; shift

    if [[ ${level} -ge 1 && ${level} -le $(_log_parse_level) ]]; then
        # if currently specified level is larger than the last level,
        # reset it to a valid value.
        if [[ ${level} -gt ${LOG_CONFIG[_LEVEL_COUNT]} ]]; then
            level=${LOG_CONFIG[_LEVEL_COUNT]}
        fi

        level_name=$(_event_level_name "${level}")

        level_icon=$(_event_level_icon "${level}")

        local caller="${funcstack[2]}"
        if [[ "${caller}" == log_* ]]; then
            local caller="${funcstack[3]}"
            if [[ "${caller}" == _zplugins_log_* ]]; then
                local caller="${funcstack[4]}"
            fi
        fi
        if [[ -n "${caller}" ]]; then
            caller=$(basename ${caller})
        fi

        formatter="${LOG_FORMATTER}"
        if ! whence -f "${formatter}" &> /dev/null; then
            formatter="log_formatter_default"
        fi

        $formatter              \
            "${caller}"         \
            "${EPOCHREALTIME}"  \
            "${LOG_CONFIG[_SCOPES]}" \
            "$level"            \
            "$level_name"       \
            "$level_icon"       \
            "$*"
    fi
}

###################################################################################################
# @section Log Scopes
#
# @description 
#
# These functions manage a nested set of log scopes -- names that allow a hierarchical grouping of
# log messages.
#

#
# @description
#
# TBD
#
# @example
#   log_scope_enter something
#   log_info "Doing somegthing..."
#   log_scope_exit something
#
# @arg $1 string The name of the scope you are entering.
#
function log_scope_enter() {
    emulate -L zsh

    local symbol=$(_log_scope_match_symbol "${1}")

    if [[ -n "${symbol}" ]]; then
        _log_scopes_push "${symbol}"
        log_trace "entered: ${symbol}"
    fi
}

#
# @description
#
# @example
#   log_scope_enter something
#   log_info "Doing somegthing..."
#   log_scope_exit something
#
# TBD
#
# @arg $1 string The name of the scope you are entering.
# @arg $2 int optional exit status to log.
#
function log_scope_exit() {
    emulate -L zsh

    local symbol=$(_log_scope_match_symbol "${1}")
    local -i exit_status="${2:-0}"

    if [[ -n "${symbol}" ]]; then
        local base_msg="exiting: ${symbol}"
        if [[ ${exit_status} -eq 0 ]]; then
            log_trace "${base_msg}"
        else
            log_trace "${base_msg}, with status ${exit_status}"
        fi
        _log_scopes_pop
    fi

    return ${exit_status}
}

###################################################################################################
# @section Log Formatters
#
# @description
#
# Each log event generated by `log_event` is enriched with a set of additional information and then
# passed to a *formatter*. A formatter takes 7+ arguments, as shown below
#
# | #  | Name       | Type   | Description                                  |
# | -- | ---------- | ------ | -------------------------------------------- |
# | 1  | caller     | string | The name of the calling function.            |
# | 2  | timestamp  | string | The time of the event.                       |
# | 3  | scopes     | string | A `':'` delimited stack of scopes names.     |
# | 4  | level      | int    | The log level.                               |
# | 5  | level_name | string | The log level's name.                        |
# | 6  | level_icon | string | The log level's icon.                        |
# | 7+ | message    | any    | Combined to generate the log message.        |
#
# The current formatter function is set in the environment variable `LOG_FORMATTER`.
#

#
# @description
#
# TBD
#
# #### Output
#
# ```text
# datetime scopes [level_name] caller level_icon message
# ```
#
# @arg $1 string caller
# @arg $2 string timestamp
# @arg $3 string delimited stack of scopes
# @arg $4 int log level
# @arg $5 string log level name
# @arg $6 string log level icon
# @arg $@ any message
#
# @stdout formatted log event
#
function log_formatter_default() {
    emulate -L zsh
    
    local caller="${1}"
    local timestamp="${2}"
    local scopes="${3}"
    local level="${4}"
    local level_name="${5}"
    local level_icon="${6}"
    shift 6
    local message="${@}"

    _color_muted
    printf '%s ' "$(${LOG_CONFIG[_DATE_CMD]} --date="@${timestamp}" -u +'%Y-%m-%dT%H:%M:%SZ')"
    if [[ -n "${scopes}" ]]; then
        printf '%s ' "$(_log_scopes_display)"
    fi
    _color_reset

    _event_level_color "${level}"
    printf '[%s] %s %s %s\n' "${level_name}" "${1caller}" "${level_icon}" "${message}"
    _color_reset
}

#
# @description
#
# A formatter that prints a very basic log event in a line-oriented CSV form. It does not
# perform any formatting, and drops the icon as redundant. All columns will be emitted,
# even if the argument is empty/not present.
#
# #### Output
#
# ```text
# timestamp , scopes , caller , level , level_name , message
# ```
#
# @arg $1 string caller
# @arg $2 string timestamp
# @arg $3 string delimited stack of scopes
# @arg $4 int log level
# @arg $5 string log level name
# @arg $6 string log level icon
# @arg $@ any message
#
# @stdout formatted log event
#
function log_formatter_csv() {
    emulate -L zsh
    
    local caller="${1}"
    local timestamp="${2}"
    local scopes="${3}"
    local level="${4}"
    local level_name="${5}"
    local level_icon="${6}"
    shift 6
    local message="${@}"

    printf '%s,' "${timestamp}"
    if [[ -n "${scopes}" ]]; then
        printf '%s,' "$(_log_scopes_display)"
    else
        printf ','
    fi

    printf '%s,%s,%s,"%s"\n' "${caller}" "${level}" "${level_name}" "${message}"
}

#
# @description
#
# A human-friendly, but very verbose, format.
#
# #### Output
#
# ```test
# ├  On datetime (UTC),
# │   ├ the function: caller_fn_name
# │   ├ in the scope: ❱ name1 ❱ name2,
# │   ├ reported an error:
# │   └─┤ 🔥 ... │
# ```
#
# @arg $1 string caller
# @arg $2 string timestamp
# @arg $3 string delimited stack of scopes
# @arg $4 int log level
# @arg $5 string log level name
# @arg $6 string log level icon
# @arg $@ any message
#
# @stdout formatted log event
#
function log_formatter_friendly() {
    emulate -L zsh
    
    local caller="${1}"
    local timestamp="${2}"
    local scopes="${3}"
    local level="${4}"
    local level_name="${5}"
    local level_icon="${6}"
    shift 6
    local message="${@}"

    local scopes_array="${scopes//[^ ]}"
    scope_count="${#scopes_array}"
    if [[ -n "${scopes}" ]]; then
        scope_count=$((scope_count + 1))
    fi
    scope_count=$((scope_count * 2))

    local margin="$(printf '%*s' "${scope_count}" '')"

    _event_level_color "${level}"
    printf '├%s On %s (UTC),\n' "${margin// /─}" "$(${LOG_CONFIG[_DATE_CMD]} --date="@${timestamp}" -u +'%A, %B %e at %r')"
    printf '│%s ├ the function: %s' "${margin}" "${caller}"
    if [[ -n "${scopes}" ]]; then
        printf '│%s ├ in the scope: ❱ %s,\n' "${margin}" "${scopes// / ❱ }"
    fi

    case ${level} in
        1) printf '│%s ├ reported a critical error:\n' "${margin}" ;;
        2) printf '│%s ├ reported an error:\n' "${margin}" ;;
        3) printf '│%s ├ reported a warning:\n' "${margin}" ;;
        4) printf '│%s ├ wanted you to know:\n' "${margin}" ;;
        5) printf '│%s ├ to help with debugging:\n' "${margin}" ;;
        6) printf '│%s ├ to help with tracing:\n' "${margin}" ;;
        7) printf '│%s ├ something with the level %s occurred:\n' "${margin}" "${level}" ;;
    esac
    printf '│%s └─┤ %s %s │\n' "${margin}" "${level_icon}" "${message}"
    _color_reset
}

#
# @description
#
# Format each event as a JSON object.
#
# #### Output
#
# ```json
# {
#     "timestamp": 9999,
#     "caller": "caller_fn_name",
#     "scopes": [],
#     "level": 1,
#     "levelName": "error",
#     "levelIcon": "🔥",
#     "message": "..."
# }
# ````
#
# @arg $1 string caller
# @arg $2 string timestamp
# @arg $3 string delimited stack of scopes
# @arg $4 int log level
# @arg $5 string log level name
# @arg $6 string log level icon
# @arg $@ any message
#
# @stdout formatted log event
#
function log_formatter_jsonl() {
    emulate -L zsh
    
    local caller="${1}"
    local timestamp="${2}"
    local scopes="${3}"
    local level="${4}"
    local level_name="${5}"
    local level_icon="${6}"
    shift 6
    local message="${@}"

    printf '{ "timestamp": %s, ' "${timestamp}"

    printf 'caller: "%s"' "${caller}"

    if [[ -n ${scopes} ]]; then
        local -a scope_stack
        local -i stack_size
        if [[ -n "${ZSH_VERSION}" ]]; then
            IFS=' ' read -r -A scope_stack <<< "${scopes}"
        else
            IFS=' ' read -r -a scope_stack <<< "${scopes}"
        fi

        stack_size=${#scope_stack[@]}
        stack_size=$((stack_size - 1))
        printf '"scopes": [ '
        for (( i=stack_size ; i>=0 ; i-- )); do
            if [[ $i -ne 0 ]]; then
                printf '"%s", ' "${scope_stack[@]:$i:1}"
            else
                printf '"%s"' "${scope_stack[@]:$i:1}"
            fi
        done
        printf ' ], '
    fi
    printf '"level": %s, ' "${level}"
    printf '"levelName": "%s", ' "${level_name}"
    printf '"levelIcon": "%s", ' "${level_icon}"

    shift 5

    printf '"message": "%s" }\n' "${message}"
}

###################################################################################################
# @section Format Utilities
#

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
#   log_format_array arr      # => ( hello my friend )
#
log_format_array() {
    local name=$1
    printf '%s' "( ${(P)name[*]} )"
}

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
#   log_format_assoc_array arr      # => { friend: '3', hello: '1', my: '2' }
#
log_format_assoc_array() {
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

###################################################################################################
# @section Loggers
#

#
# @internal
#
# @description Experimental!
#
function log_make_logger() {
    local logger_name="${1}"; shift 1

    local -i no_color=${LOG_NOCOLOR}
    local -i level=${LOG_LEVEL}
    local formatter=${LOG_FORMATTER}
    local config_names="${LOG_CONFIG[_NAMES]}"
    local config_colors="${LOG_CONFIG[_COLORS]}"
    local config_icons="${LOG_CONFIG[_ICONS]}"
    local config_date_cmd="${LOG_CONFIG[_DATE_CMD]}"

    printf 'typeset -gA %s=( name %s no-color %i level %i level-count %i formatter %s names %s colors "%s" icons "%s" date-cmd "%s" scopes "%s")' \
        ${logger_name} \
        ${logger_name:l} \
        ${level} \
        6 \
        ${formatter} \
        ${config_names} \
        ${config_colors} \
        ${config_icons} \
        ${config_date_cmd} \
        ""
}

###################################################################################################
# @section Plugin-Public Functions
#
# @description
#
# These are all **internal** functions used across the zplugin plugin, they should **not** be used
# by any other plugin.
#

#
# @internal
#
# @description
#
# Log the current logger configuration as a series of trace level messages.
#
# @noargs
#
function _log_shlog_current_config() {
    log_scope_enter shlog-config
    log_trace "LOG_NOCOLOR: ${LOG_NOCOLOR}"
    log_trace "LOG_LEVEL: ${LOG_LEVEL}"
    log_trace "LOG_FORMATTER: ${LOG_FORMATTER}"
    log_scope_enter internal
    log_trace "_PLUGIN_DI]: ${LOG_CONFIG[_PLUGIN_DIR]}"
    log_trace "_ALIASES: ${LOG_CONFIG[_ALIASES]}"
    log_trace "_FUNCTIONS: ${LOG_CONFIG[_FUNCTIONS]}"
    log_trace "_NAMES: ${LOG_CONFIG[_NAMES]}"
    log_trace "_COLORS: ${LOG_CONFIG[_COLORS]}"
    log_trace "_ICONS: ${LOG_CONFIG[_ICONS]}"
    log_trace "_LEVEL_COUNT: ${LOG_CONFIG[_LEVEL_COUNT]}"
    log_trace "_SCOPES: ${LOG_CONFIG[_SCOPES]}"
    log_scope_exit internal
    log_scope_exit shlog-config
}

function _zplugins_log_module_init() {
    emulate -L zsh

    # Level Indices:    1        2     3       4    5     6
    LOG_CONFIG[_NAMES]="off  critical error warning info debug trace"
    LOG_CONFIG[_COLORS]="0   31;1     91    33      32   30    0;2"
    LOG_CONFIG[_ICONS]="⏹️   🧨       🔥    🛑      💬   🐞    🔬"
    LOG_CONFIG[_LEVEL_COUNT]=6

    local gdate_cmd="$(which gdate)"
    if [[ "${OSTYPE}" == darwin* && -n "${gdate_cmd}" ]]; then
        LOG_CONFIG[_DATE_CMD]="${gdate_cmd}"
    else
        LOG_CONFIG[_DATE_CMD]="$(which date)"
    fi

    LOG_CONFIG[_SCOPES]=""
}

#
# @internal
#
function _zplugins_log_module_unload() {
    emulate -L zsh

    typeset +r LOG_LEVEL_OFF
    unset LOG_LEVEL_OFF
    typeset +r LOG_LEVEL_CRITICAL
    unset LOG_LEVEL_CRITICAL
    typeset +r LOG_LEVEL_ERROR
    unset LOG_LEVEL_ERROR
    typeset +r LOG_LEVEL_WARNING
    unset LOG_LEVEL_WARNING
    typeset +r LOG_LEVEL_INFO
    unset LOG_LEVEL_INFO
    typeset +r LOG_LEVEL_DEBUG
    unset LOG_LEVEL_DEBUG
    typeset +r LOG_LEVEL_TRACE
    unset LOG_LEVELTRACE

    unset LOG_CONFIG
}

###################################################################################################
# Private Functions
#

#
# @internal
#
# @description
#
# Parse the environment variable `LOG_LEVEL` into a canonical integer form. The variable allows
# for both the integer form and a readable name such as `error` or `debug`.
#
_log_parse_level() {
    case ${LOG_LEVEL:l} in
        0|off)
            printf '%s' ${LOG_LEVEL_OFF} ;;
        1|critical|fatal)
            printf '%s' ${LOG_LEVEL_CRITICAL} ;;
        1|error)
            printf '%s' ${LOG_LEVEL_ERROR} ;;
        2|warning|warn)
            printf '%s' ${LOG_LEVEL_WARNING} ;;
        3|information|info)
            printf '%s' ${LOG_LEVEL_INFO} ;;
        4|debug)
            printf '%s' ${LOG_LEVEL_DEBUG} ;;
        5|trace)
            printf '%s' ${LOG_LEVEL_TRACE} ;;
        *)
            printf '%s' ${LOG_LEVEL_ERROR} ;;
    esac
}

#
# @internal
#
function _log_scope_match_symbol() {
    emulate -L zsh

    local symbol_re='(^[a-zA-Z][a-zA-Z0-9_-]+)'
    if [[ $1 =~ $symbol_re ]]; then
        if [[ -n "${BASH_VERSION}" ]]; then
            MATCH="${BASH_REMATCH[0]}"
        elif [[ -n "${KSH_VERSION}" ]]; then
            # shellcheck disable=SC2296
            MATCH="${.sh.match[0]}"
        fi
    else
        MATCH=''
    fi

    printf '%s' "${MATCH}"
}

#
# @internal
#
function _log_scopes_display() {
    emulate -L zsh

    printf '%s' "${LOG_CONFIG[_SCOPES]// /::}"
}

#
# @internal
#
function _log_scopes_push() {
    emulate -L zsh

    local scope="${1}"
    if [[ -z "${LOG_CONFIG[_SCOPES]}" ]]; then
        LOG_CONFIG[_SCOPES]="${scope}"
    else
        LOG_CONFIG[_SCOPES]="${LOG_CONFIG[_SCOPES]} ${scope}"
    fi
}

#
# @internal
#
function _log_scopes_pop() {
    emulate -L zsh

    if [[ -n "${ZSH_VERSION}" ]]; then
        IFS=' ' read -r -A scopes <<< "${LOG_CONFIG[_SCOPES]}"
    else
        IFS=' ' read -r -a scopes <<< "${LOG_CONFIG[_SCOPES]}"
    fi

    local len=${#scopes[@]}
    local new_len=$((len - 1))

    local scopes=( ${scopes[@]:0:${new_len}} )
    LOG_CONFIG[_SCOPES]="${scopes[*]}"
}

#
# @internal
#
function _event_level_color() {
    emulate -L zsh

    if [[ -n "${ZSH_VERSION}" ]]; then
        IFS=' ' read -r -A colors <<< "${LOG_CONFIG[_COLORS]}"
    else
        IFS=' ' read -r -a colors <<< "${LOG_CONFIG[_COLORS]}"
    fi
    _ansi_display_attrs "${colors[@]:${1}:1}"
}

#
# @internal
#
function _event_level_icon() {
    emulate -L zsh

    if [[ -n "${ZSH_VERSION}" ]]; then
        IFS=' ' read -r -A icons <<< "${LOG_CONFIG[_ICONS]}"
    else
        IFS=' ' read -r -a icons <<< "${LOG_CONFIG[_ICONS]}"
    fi
    printf '%s' "${icons[@]:${1}:1}"
}

#
# @internal
#
function _event_level_name() {
    emulate -L zsh

    if [[ -n "${ZSH_VERSION}" ]]; then
        IFS=' ' read -r -A names <<< "${LOG_CONFIG[_NAMES]}"
    else
        IFS=' ' read -r -a names <<< "${LOG_CONFIG[_NAMES]}"
    fi
    printf '%s' "${names[@]:${1}:1}"
}

#
# @internal
#
function _color_muted() {
    emulate -L zsh

    _ansi_display_attrs 2
}


#
# @internal
#
function _color_reset() {
    emulate -L zsh

    _ansi_display_attrs 0
}

#
# @internal
# 
# @arg $@ int ANSI numeric arguments, joined with ';'.
#
function _ansi_display_attrs() {
    emulate -L zsh

    if [[ "${LOG_NOCOLOR}" == "0" ]]; then
        local IFS=";"
        printf '\033[%sm' "$*"
    else
        printf ""
    fi
}
