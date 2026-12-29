# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module errors
# @brief Generic definitions for exit codes and predicates.
# 
# @description
# 
# |   | Constant                        | Description                           | Predicate                             |
# |---|---------------------------------|---------------------------------------|---------------------------------------|
# | 0 | `EC_SUCCESS`                    | All good.                             | `is_success`                          |
# | 1 | `EC_ERROR`                      | An unspecified error occurred.        | `is_error`                            |
# | 2 | `EC_ARG_ERROR`                  | Incorrect arguments provided.         | `is_argument_error`                   |
# | 3 | `EC_EXEC_ERROR`                 | Execution of sub-process failed.      | `is_execution_error`                  |
# | 4 | `EC_EXISTS_ERROR`               | File system entity already exists.    | `is_already_exists_error`             |
# | 5 | `EC_NOT_FOUND_ERROR`            | File system entity not found.         | `is_not_found_error`                  |
# | 6 | `EC_NOT_INSTALLED_ERROR`        | Command/tool not installed.           | `is_command_not_installed_error`      |
# | 7 | `EC_ALREADY_INSTALLED_ERROR`    | Command/tool already installed.       | `is_command_already_installed_error`  |
# | 8 | `EC_NOT_LOADED_ERROR`           | Plugin not loaded.                    | `is_plugin_not_loaded_error`          |
# | 9 | `EC_ALREADY_LOADED_ERROR`       | Plugin already loaded.                | `is_plugin_already_loaded_error`      |
#
# @example
#    typeset -gi EC_SUCCESS
#    typeset -gi EC_ERROR
#
#    example_fn() {
#        if some_other_thing; then
#            return ${EC_SUCCESS}
#        else
#            return ${EC_ERROR}
#        fi
#    }
# 

###################################################################################################
# Public Constants

typeset -gir EC_SUCCESS=0
typeset -gir EC_ERROR=1
typeset -gir EC_ARG_ERROR=2
typeset -gir EC_EXEC_ERROR=3
typeset -gir EC_EXISTS_ERROR=4
typeset -gir EC_NOT_FOUND_ERROR=5
typeset -gir EC_NOT_INSTALLED_ERROR=6
typeset -gir EC_ALREADY_INSTALLED_ERROR=7
typeset -gir EC_NOT_LOADED_ERROR=8
typeset -gir EC_ALREADY_LOADED_ERROR=9

###################################################################################################
# Public Functions

#
# @description 
#
# Test whether it's argument equals `EC_SUCCESS`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_SUCCESS`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_SUCCESS`.
#
is_success() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_SUCCESS} ]]
}

#
# @description 
#
# Test whether it's argument **does not** equal `EC_SUCCESS`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` is **not** equal to `EC_SUCCESS`.
# @exitcode 1 The value of `$1` **is** equal to `EC_SUCCESS`.
#
is_not_success() {
    local -i exit_code=${1}
    [[ ${exit_code} -ne ${EC_SUCCESS} ]]
}
# not loaded: zplugins_remember_fn zplugins is_not_success

#
# @description 
#
# Test whether it's argument equals `EC_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_ERROR`.
#
is_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_error

#
# @description 
#
# Test whether it's argument equals `EC_ARG_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_ARG_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_ARG_ERROR`.
#
is_argument_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_ARG_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_argument_error

#
# @description 
#
# Test whether it's argument equals `EC_EXEC_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_EXEC_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_EXEC_ERROR`.
#
is_execution_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_EXEC_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_execution_error

#
# @descriptio 
#
# Test whether it's argument equals `EC_EXISTS_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_EXISTS_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_EXISTS_ERROR`.
#
is_already_exists_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_EXISTS_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_already_exists_error

#
# @description 
#
# Test whether it's argument equals `EC_NOT_FOUND_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_NOT_FOUND_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_NOT_FOUND_ERROR`.
#
is_not_found_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_NOT_FOUND_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_not_found_error

#
# @description 
#
# Test whether it's argument equals `EC_NOT_INSTALLED_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_NOT_INSTALLED_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_NOT_INSTALLED_ERROR`.
#
is_command_not_installed_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_NOT_INSTALLED_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_command_not_installed_error

#
# @description 
#
# Test whether it's argument equals `EC_ALREADY_INSTALLED_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_ALREADY_INSTALLED_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_ALREADY_INSTALLED_ERROR`.
#
is_command_already_installed_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_ALREADY_INSTALLED_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_command_already_installed_error

#
# @description 
#
# Test whether it's argument equals `EC_NOT_LOADED_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_NOT_LOADED_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_NOT_LOADED_ERROR`.
#
is_plugin_not_loaded_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_NOT_LOADED_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_plugin_not_loaded_error

#
# @description 
#
# Test whether it's argument equals `EC_ALREADY_LOADED_ERROR`.
#
# @arg $1 int The exit-code value to test.
#
# @exitcode 0 The value of `$1` **is** equal to `EC_ALREADY_LOADED_ERROR`.
# @exitcode 1 The value of `$1` is **not** equal to `EC_ALREADY_LOADED_ERROR`.
#
is_plugin_already_loaded_error() {
    local -i exit_code=${1}
    [[ ${exit_code} -eq ${EC_ALREADY_LOADED_ERROR} ]]
}
# not loaded: zplugins_remember_fn zplugins is_plugin_already_loaded_error

#
# @internal
#
# @description 
#
# Called by the plugin manager to unload and unset any global state.
#
_zplugins_error_module_unload() {
    typeset +r EC_SUCCESS
    unset EC_SUCCESS
    typeset +r EC_ERROR
    unset EC_ERROR
    typeset +r EC_ARG_ERROR
    unset EC_ARG_ERROR
    typeset +r EC_EXEC_ERROR
    unset EC_EXEC_ERROR
    typeset +r EC_EXISTS_ERROR
    unset EC_EXISTS_ERROR
    typeset +r EC_NOT_FOUND_ERROR
    unset EC_NOT_FOUND_ERROR
    typeset +r EC_NOT_INSTALLED_ERROR
    unset EC_NOT_INSTALLED_ERROR
    typeset +r EC_ALREADY_INSTALLED_ERROR
    unset EC_ALREADY_INSTALLED_ERROR
    typeset +r EC_NOT_LOADED_ERROR
    unset EC_NOT_LOADED_ERROR
    typeset +r EC_ALREADY_LOADED_ERROR
    unset EC_ALREADY_LOADED_ERROR
}
