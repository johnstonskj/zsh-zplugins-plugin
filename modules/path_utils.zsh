# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: Module path_utils
# @brief: Simple functions for managing `PATH`, `MANPATH` and `FPATH`.
#
# @description
#
# A set of path utilities, these **not not** have a `zplugins` prefix as they are intended as 
# broad utilities.
#

###################################################################################################
# @section Functions for `PATH`
# @description Modification functions for the execution PATH/path 
#   variable/array.

#
# @description
#
# Add `$1` to the *end* of the environment variable `${PATH}`.
#
# @arg $1 path The directory path to append.
#
# @set PATH
#
function path_append() {
    if [[ ":${PATH}:" != *":${1}:"* ]]; then
        typeset -g PATH=${PATH}:${1}
    fi
}
zplugins_remember_fn zplugins path_append

#
# @description
#
# Add `$1` to the *end* of the environment variable `${PATH}` *only* if it exists.
#
# @arg $1 path The directory path to append.
#
# @set PATH
#
function path_append_if_exists() {
    if [[ -d "${1}" ]]; then
        path_append "${1}"
    fi
}
zplugins_remember_fn zplugins path_append_if_exists

#
# @description
#
# Add `$1` to the *beginning* of the environment variable `${PATH}`.
#
# @arg $1 path The directory path to prepend.
#
# @set PATH
#
function path_prepend() {
    if [[ ":${PATH}:" != *":${1}:"* ]]; then
        typeset -g PATH="${1}:${PATH}"
    fi
}
zplugins_remember_fn zplugins path_prepend

#
# @description
#
# Add `$1` to the *beginning* of the environment variable `${PATH}` *only* if it exists.
#
# @arg $1 path The directory path to prepend.
#
# @set PATH
#
function path_prepend_if_exists() {
    if [[ -d "${1}" ]]; then
        path_prepend "${1}"
    fi
}
zplugins_remember_fn zplugins path_prepend_if_exists

###################################################################################################
# @section Functions for `MANPATH`
# @description Modification functions for MANPATH variable.
#

# @description
#
# Add `$1` to the *end* of the environment variable `${MANPATH}`.
#
# @arg $1 path The directory path to append.
#
# @set MANPATH
#
function man_path_append() {
    if [[ ":$MANPATH:" != *":${1}:"* ]]; then
        typeset -g MANPATH="${MANPATH}:${1}"
    fi
}
zplugins_remember_fn zplugins man_path_append

#
# @description
#
# Add `$1` to the *end* of the environment variable `${MANPATH}` *only* if it exists.
#
# @arg $1 path The directory path to append.
#
# @set MANPATH
#
function man_path_append_if_exists() {
    if [[ -d "${1}" ]]; then
        man_path_append "${1}"
    fi
}
zplugins_remember_fn zplugins man_path_append_if_exists

#
# @description
#
# Add `$1` to the *beginning* of the environment variable `${MANPATH}`.
#
# @arg $1 path The directory path to prepend.
#
# @set MANPATH
#
function man_path_prepend() {
    if [[ ":$MANPATH:" != *":${1}:"* ]]; then
        typeset -g MANPATH="${1}:${MANPATH}"
    fi
}
zplugins_remember_fn zplugins man_path_prepend

#
# @description
#
# Add `$1` to the *beginning* of the environment variable `${MANPATH}` *only* if it exists.
#
# @arg $1 path The directory path to prepend.
#
# @set MANPATH
#
function man_path_prepend_if_exists() {
    if [[ -d "${1}" ]]; then
        man_path_append "${1}"
    fi
}
zplugins_remember_fn zplugins man_path_prepend_if_exists

###################################################################################################
# @section Functions for `FPATH`
# @description Modification functions for the function path FPATH/fpath 
#   variable/array.

#
# @description
#
# Add `$1` to the *end* of the environment variable `${FPATH}`.
#
# @arg $1 path The directory path to append.
#
# @set FPATH
#
function function_path_append() {
    if [[ ":${FPATH}:" != *":${1}:"* ]]; then
        typeset -g FPATH="${FPATH}:${1}"
    fi
}
zplugins_remember_fn zplugins  function_path_append

#
# @description
#
# Add `$1` to the *end* of the environment variable `${FPATH}` *only* if it exists.
#
# @arg $1 path The directory path to append.
#
# @set FPATH
#
function function_path_append_if_exists() {
    if [[ -d "${1}" ]]; then
        function_path_append "${1}"
    fi
}
zplugins_remember_fn zplugins  function_path_append_if_exists

#
# @description
#
# Add `$1` to the *beginning* of the environment variable `${FPATH}`.
#
# @arg $1 path The directory path to prepend.
#
# @set FPATH
#
function function_path_prepend() {
    if [[ ":${FPATH}:" != *":${1}:"* ]]; then
        typeset -g FPATH="${1}:${FPATH}"
    fi
}
zplugins_remember_fn zplugins  function_path_prepend

#
# @description
#
# Add `$1` to the *beginning* of the environment variable `${FPATH}` *only* if it exists.
#
# @arg $1 path The directory path to prepend.
#
# @set FPATH
#
function function_path_prepend_if_exists() {
    if [[ -d "${1}" ]]; then
        function_path_append "${1}"
    fi
}
zplugins_remember_fn zplugins  function_path_prepend_if_exists

###################################################################################################
# @section Sourcing
# @description Conditional script source function.

#
# @description
#
# @arg $1 path The file path for a script to source, but *only* if it exists as a non-empty file.
#
function source_if_exists() {
    # Don't bother to source zero-length files
    if [[ -s "${1}" ]]; then
        source "${1}"
    fi
}
zplugins_remember_fn zplugins source_if_exists
