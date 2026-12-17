# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name profile
# @brief Plugin profile discovery.
#
# ### Variables
#
# * **ZPLUGINS_PROFILE**: A profile name that can be used to conditionally load modules, 
#     based on the active profile. Typically 'home', 'work', or 'default'.
#

typeset -g ZPLUGINS_PROFILE=${ZPLUGINS_PROFILE:-default}

# @internal
.zplugins_profile_discovery() {
    if [[ -f "${ZPLUGINS_PLUGIN_HOME}/profile" ]]; then
        .zplugins_log_trace zplugins "profile file found, reading profile"
        ZPLUGINS_PROFILE=$(sed -n -E '/[^[:space:]]/ { s/^[[:space:]]*([^[:space:]]+).*/\1/p; q; }' "${ZPLUGINS_PLUGIN_HOME}/profile")
    fi
    return 0
}
@zplugins_remember_fn zplugins .zplugins_profile_discovery

#
# @stdout The active profile name.
#
@zplugins_active_profile() {
    echo "${ZPLUGINS_PROFILE}"
}
@zplugins_remember_fn zplugins @zplugins_active_profile