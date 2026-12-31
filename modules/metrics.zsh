# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: Module metrics
# @brief: Metric utility functions for shell scripts.
#
# @description
# 
# TBD
#
# ### Paths
#
# ```bnf
# path ::= kind '/' scope '/' name
# kind ::= ( counter | numeric | timer ) ':'
# scope ::= id
# name ::= id
# id ::= ALPHA ( ALPHANUM | '-' | '_' )*
# ```
#
# ### Variables
#
# * `ZPLUGINS_NO_METRICS`: The value `1` turns off the metrics facility, default is `0`.
# * `ZPLUGINS_METRICS`: The storage for metric data, an associative array from metric _path_
#   to value.
#

###################################################################################################
# Global Constants
#

typeset -g  ZPLUGINS_NO_METRICS=${ZPLUGINS_NO_METRICS:-0}
typeset -gA ZPLUGINS_METRICS=()

###################################################################################################
# @section Numeric Metrics
#
# @description
#
# TBD
#


#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
# @arg $3 number The metric value to set
#
# @set ZPLUGINS_METRICS
#
function zplugins_metrics_set_numeric() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="numeric:/${1}/${2}"
        local -i value="${3}"

        ZPLUGINS_METRICS[${path_name}]=${value}
    fi
}

#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
# @arg $3 number The value to add to the current metric
#
# @set ZPLUGINS_METRICS
#
function zplugins_metrics_add_numeric() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="numeric:/${1}/${2}"
        local -i value="${3}"

        if [[ -v ZPLUGINS_METRICS[${path_name}] ]]; then
            ZPLUGINS_METRICS[${path_name}]=$(( ZPLUGINS_METRICS[${path_name}] + value ))
        else
            ZPLUGINS_METRICS[${path_name}]=${value}
        fi
    fi
}

#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
# @arg $3 number The value to subtract from the current metric
#
# @set ZPLUGINS_METRICS
#
function zplugins_metrics_sub_numeric() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="numeric:/${1}/${2}"
        local -i value="${3}"

        if [[ -v ZPLUGINS_METRICS[${path_name}] ]]; then
            ZPLUGINS_METRICS[${path_name}]=$(( ZPLUGINS_METRICS[${path_name}] - value ))
        else
            ZPLUGINS_METRICS[${path_name}]=${value}
        fi
    fi
}

#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
#
# @stdout The value current metric value
#
function zplugins_metrics_numeric_value() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="numeric:/${1}/${2}"

        if [[ -v ZPLUGINS_METRICS[${path_name}] ]]; then
            printf '%f' ${ZPLUGINS_METRICS[${path_name}]}
        else
            printf ''
        fi
    else
        printf ''
    fi
}

###################################################################################################
# @section Timer Metrics
#
# @description
#
# TBD
#


#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
#
# @set ZPLUGINS_METRICS
#
function zplugins_metrics_start_timer() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="timer:/${1}/${2}"

        ZPLUGINS_METRICS[${path_name}]=${EPOCHREALTIME}
    fi
}

#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
#
# @set ZPLUGINS_METRICS
#
function zplugins_metrics_stop_timer() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="timer:/${1}/${2}"
        local ts_now=${EPOCHREALTIME}

        if [[ -v ZPLUGINS_METRICS[${path_name}] ]]; then
            ZPLUGINS_METRICS[${path_name}]=$(( ts_now - ZPLUGINS_METRICS[${path_name}] ))
        fi
    fi
}

#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
#
# @stdout The value current timer value
#
function zplugins_metrics_timer_value() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="timer:/${1}/${2}"

        if [[ -v ZPLUGINS_METRICS[${path_name}] ]]; then
            printf '%f' ${ZPLUGINS_METRICS[${path_name}]}
        else
            printf ''
        fi
    else
        printf ''
    fi
}

###################################################################################################
# @section Counter Metrics
#
# @description
#
# TBD
#


#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
# @arg $3 number The _optional_ value to set the counter, with a default of `1`.
#
# @set ZPLUGINS_METRICS
#
function zplugins_metrics_set_counter() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="counter:/${1}/${2}"
        local -i value="${3:-1}"

        ZPLUGINS_METRICS[${path_name}]=${value}
    fi
}

#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
# @arg $3 number The _optional_ value to increment the counter, with a default of `1`.
#
# @set ZPLUGINS_METRICS
#
function zplugins_metrics_inc_counter() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="counter:/${1}/${2}"
        local -i value="${3:-1}"

        if [[ -v ZPLUGINS_METRICS[${path_name}] ]]; then
            ZPLUGINS_METRICS[${path_name}]=$(( ZPLUGINS_METRICS[${path_name}] + value ))
        else
            ZPLUGINS_METRICS[${path_name}]=${value}
        fi
    fi
}

#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
# @arg $3 number The _optional_ value to decrement the counter, with a default of `1`.
#
# @set ZPLUGINS_METRICS
#
function zplugins_metrics_dec_counter() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="counter:/${1}/${2}"
        local -i value="${3:-1}"

        if [[ -v ZPLUGINS_METRICS[${path_name}] ]]; then
            ZPLUGINS_METRICS[${path_name}]=$(( ZPLUGINS_METRICS[${path_name}] - value ))
        else
            ZPLUGINS_METRICS[${path_name}]=${value}
        fi
    fi
}

#
# @description
#
# @arg $1 string The metric scope
# @arg $2 string The metric name
#
# @stdout The value current counter value
#
# @set ZPLUGINS_METRICS
function zplugins_metrics_counter_value() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        local path_name="counter:/${1}/${2}"

        if [[ -v ZPLUGINS_METRICS[${path_name}] ]]; then
            printf '%f' ${ZPLUGINS_METRICS[${path_name}]}
        else
            printf ''
        fi
    else
        printf ''
    fi
}

###################################################################################################
# @section Scope Functions
#
# @description
#
# TBD
#


#
# @description
#
# @noargs
#
function zplugins_metrics_scopes() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 && ${#ZPLUGINS_METRICS} -eq 0 ]]; then
        printf ''
    else
        local -a scope_array=()

        for scope in ${(k)ZPLUGINS_METRICS}; do
            local scope_names=(${(@s:/:)scope})
            local scope_name=${scope_names[2]}
            if (( ! $scope_array[(Ie)${scope_name}] )); then
                scope_array+=(${scope_name})
            fi
        done

        printf '%s' ${scope_array[*]}
    fi
}

#
# @description
#
# @arg $1 string The metric scope
#
function zplugins_metrics_scope_names() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 && ${#ZPLUGINS_METRICS} -eq 0 ]]; then
        printf '()'
    else
        local for_scope="${1}"
        local -a scope_array=()

        for scope in ${(k)ZPLUGINS_METRICS}; do
            local scope_names=(${(@s:/:)scope})
            if [[ "${scope_names[2]}" == "${for_scope}" ]]; then
                local scope_name=${scope_names[3]}
                if (( ! $scope_array[(Ie)${scope_name}] )); then
                    scope_array+=(${scope_name})
                fi
            fi
        done

        printf '%s' "${scope_array[*]}"
    fi
}

#
# @description
#
# @arg $1 string The metric scope
#
function zplugins_metrics_scope_count() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 && ${#ZPLUGINS_METRICS} -eq 0 ]]; then
        printf '0'
    else
        local for_scope="${1}"
        local -i count=0

        for scope in ${(k)ZPLUGINS_METRICS}; do
            local scope_names=(${(@s:/:)scope})
            if [[ "${scope_names[2]}" == "${for_scope}" ]]; then
                count=$(( count + 1 ))
            fi
        done

        printf '%i' count
    fi
}

#
# @description
#
# @arg $1 string The metric scope
#
function zplugins_metrics_scope_sum() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 && ${#ZPLUGINS_METRICS} -eq 0 ]]; then
        printf '0'
    else
        local for_scope="${1}"
        local sum=0

        for scope value in ${(kv)ZPLUGINS_METRICS}; do
            local scope_names=(${(@s:/:)scope})
            if [[ "${scope_names[2]}" == "${for_scope}" ]]; then
                sum=$(( sum + value ))
            fi
        done

        printf '%f' ${sum}
    fi
}

#
# @description
#
# @arg $1 string The metric scope
#
function zplugins_metrics_scope_min() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 && ${#ZPLUGINS_METRICS} -eq 0 ]]; then
        printf ''
    else
        local for_scope="${1}"
        local -a values=()

        for scope value in ${(kv)ZPLUGINS_METRICS}; do
            local scope_names=(${(@s:/:)scope})
            if [[ "${scope_names[2]}" == "${for_scope}" ]]; then
                values+=( value )
            fi
        done

        if [[ ${#values[@]} -eq 0 ]]; then
            printf ''
        else
            # sort in ascending order and return first
            printf '%f' ${${(n)values}[1]}
        fi
    fi
}

#
# @description
#
# @arg $1 string The metric scope
#
function zplugins_metrics_scope_max() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 && ${#ZPLUGINS_METRICS} -eq 0 ]]; then
        printf ''
    else
        local for_scope="${1}"
        local -a values=()

        for scope value in ${(kv)ZPLUGINS_METRICS}; do
            local scope_names=(${(@s:/:)scope})
            if [[ "${scope_names[2]}" == "${for_scope}" ]]; then
                values+=( value )
            fi
        done

        if [[ ${#values[@]} -eq 0 ]]; then
            printf ''
        else
            # sort in descending order and return first
            printf '%f' ${${(@On)values}[1]}
        fi
    fi
}

#
# @description
#
# @arg $1 string The metric scope
#
function zplugins_metrics_scope_average() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 && ${#ZPLUGINS_METRICS} -eq 0 ]]; then
        printf ''
    else
        local for_scope="${1}"
        local -i sum=0
        local -i count=0

        for scope value in ${(kv)ZPLUGINS_METRICS}; do
            local scope_names=(${(@s:/:)scope})
            if [[ "${scope_names[2]}" == "${for_scope}" ]]; then
                sum=$(( sum + value ))
                count=$(( count + 1 ))
            fi
        done

        if [[ ${count} -eq 0 ]]; then
            printf ''
        else
            printf '%f' $(( sum / count ))
        fi
    fi
}

#
# @description
#
# @arg $1 string The metric scope
#
function zplugins_metrics_scope_median() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 && ${#ZPLUGINS_METRICS} -eq 0 ]]; then
        printf ''
    else
        local for_scope="${1}"
        local -a values=()

        for scope value in ${(kv)ZPLUGINS_METRICS}; do
            local scope_names=(${(@s:/:)scope})
            if [[ "${scope_names[2]}" == "${for_scope}" ]]; then
                values+=( value )
            fi
        done

        local value_count=${#values[@]}
        if [[ ${value_count} -eq 0 ]]; then
            printf ''
        elif (( value_count % 2 )); then
            # Odd number of elements
            printf '%f' ${#values[(( (value_count / 2) + 1 ))]}
        else
            # use the mean of the two middle elements
            local first=${#values[(( value_count / 2 ))]}
            local second=${#values[(( (value_count / 2) + 1 ))]}
            printf '%f' (( ( first + second ) / 2 ))
        fi
    fi
}

###################################################################################################
# @section Diagnostic Functions
#
# @description
#
# TBD
#


#
# @description
#
# @arg $1 string The metric scope
#
function zplugins_metrics_startup_metrics() {
    if [[ ${ZPLUGINS_NO_METRICS} -eq 0 ]]; then
        printf '| %-12s | %-25s | %14s |\n' "Scope" "Timer" "Duration ms"
        printf '| ------------ | ------------------------- | -------------- |\n'
        for scope in modules plugins plugin-eval; do
            for timer in $(zplugins_metrics_scope_names ${scope}); do
                printf '| %-12s | %-25s | %14.4f |\n' "${scope}" "${timer}" $(($(zplugins_metrics_timer_value ${scope} ${timer}) * 1000))
            done
            printf '| %-12s | %25s | %14.4f |\n' "${scope}" "SUM" $(($(zplugins_metrics_scope_sum ${scope}) * 1000))
        done
    fi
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
function _zplugins_metrics_module_init() {
    zmodload zsh/datetime
}