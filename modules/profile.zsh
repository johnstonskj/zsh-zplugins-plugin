# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module profile
# @brief Plugin profile discovery.
#
# @description
#
# The profile, specifically, the currently active profile, can be used during
# load time to determine which plugins to load, and is the preferred mechanism
# for plugins to determine optional behavior.
#
# The profile name, is a string of non-whitespace characters, usually
# alphanumeric with hyphens and underscores however this is not enforced. The
# value for this name is determined from the following steps.
# 
# <!-- markdownlint-disable MD033 --><ol>
#   <li>The value of the environment variable <code>${ZPLUGINS_PROFILE}</code></li>
#   <li>The first <em>term</em> found in one of the following files in order:</li>
#   <ol>
#     <li><code>${ZPLUGINS_PLUGIN_HOME}/profile</code></li>
#     <li><code>$(xdg_config_for zplugins)/profile</code></li>
#     <li><code>${HOME}/zplugins-profile</code></li>
#   </ol>
#   <li>The value 'default'.</li>
# </ol><!-- markdownlint-enable MD033 -->
#
# This module defines the following variables:
#
# * **`ZPLUGINS_PROFILE`**: The profile name that can be used to conditionally
#   load modules, based on the active profile. Typically 'home', 'work', or
#   'default'.
#

###################################################################################################
# Global State

typeset -gi EC_SUCCESS

typeset -g ZPLUGINS_PROFILE

###################################################################################################
# Public Functions

#
# @description
#
# This return the currently active profile name.
#
# @noargs
# @stdout The active profile name.
#
zplugins_active_profile() {
    echo "${ZPLUGINS_PROFILE}"
}
zplugins_remember_fn zplugins zplugins_active_profile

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
# Determine the current profile name from the known environment variable and file locations.
#
# This implements the fallback logic outlined in the module description above.
#
# @noargs
#
# @set ZPLUGINS_PROFILE
#
_zplugins_profile_discovery() {
    if [[ -z "${ZPLUGINS_PROFILE}" ]]; then
        for profile_file in "${ZPLUGINS_PLUGIN_HOME}/profile" "$(xdg_config_for zplugins)/profile" "${HOME}/zplugins-profile"; do
            if [[ -f "${profile_file}" ]]; then
                _zplugins_log_trace zplugins "profile file found, reading '${profile_file}'"
                ZPLUGINS_PROFILE=$(sed -n -E '/[^[:space:]]/ { s/^[[:space:]]*([^[:space:]]+).*/\1/p; q; }' "${profile_file}")
                break
            fi
        done
    fi
    if [[ -z "${ZPLUGINS_PROFILE}" ]]; then
        ZPLUGINS_PROFILE=default
    fi
    return ${EC_SUCCESS}
}
zplugins_remember_fn zplugins _zplugins_profile_discovery
