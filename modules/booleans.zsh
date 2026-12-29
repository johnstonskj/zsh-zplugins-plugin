# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module booleans
# @brief Simple boolean predicates.
#
# @description
#
# Since boolean types are not present in Zsh, this module uses the typical
# numeric `1` for true and `0` for false but also extends to textual values
# to allow for user input.
# 
# | Type          | True      | False     |
# |---------------|-----------|-----------|
# | Numeric       | `1`       | `0`       |
# | String        | `true`    | `false`   |
# | String Input  | `yes`     | `no`      |
# 

###################################################################################################
# Public Functions

#
# @description
#
# Test whether it's argument is a boolean _true_ value; values are `true`, `yes`, and `1`.
#
# @arg $1 string The value to test
#
# @exitcode 0 The value of `$1` **is** a truth value.
# @exitcode 1 The value of `$1` is **not** a truth value.
#
boolean_is_true() {
    [[ "${1:l}" =~ ^(true|yes|1)$ ]]
}
# not loaded: zplugins_remember_fn zplugins boolean_is_true

#
# @description
#
# Test whether it's argument is a _truthy_ value, basically _not false_.
#
# @arg $1 string The value to test
#
# @exitcode 0 The value of `$1` **is** a _truthy_ value.
# @exitcode 1 The value of `$1` is **not** a _truthy_ value.
#
boolean_is_truthy() {
    ! @boolean_is_false "${1}"
}
# not loaded: zplugins_remember_fn zplugins boolean_is_truthy

#
# @description
#
# Test whether it's argument is a boolean _falsity_ value; values are `false`, `no`, and `0`.
#
# @arg $1 string The value to test
#
# @exitcode 0 The value of `$1` **is** a falsity value.
# @exitcode 1 The value of `$1` is **not** a falsity value.
#
boolean_is_false() {
    [[ "${1:l}" =~ ^(false|no|0)$ ]]
}
# not loaded: zplugins_remember_fn zplugins boolean_is_false

#
# @description
#
# Test whether it's argument is valid boolean value.
#
# @arg $1 string The value to test
#
# @exitcode 0 The value of `$1` **is** a boolean value.
# @exitcode 1 The value of `$1` is **not** a boolean value.
#
boolean_is_valid() {
    @boolean_is_true "${1}" || @boolean_is_false "${1}"
}
# not loaded: zplugins_remember_fn zplugins boolean_is_valid
