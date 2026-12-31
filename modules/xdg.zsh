# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: Module xdg
# @brief: Bootstrap/setup the XDG Base Directory environment variables.
#
# @description
#
# A set of utilities for query of XDG folders, these **not not** have a `zplugins` prefix as they
# are intended as broad utilities.
#
# ### Variables
#
# * `XDG_USE_MACOS_LIBRARY`; if set, use the Apple _File System Programming
#   Guide_ for directories rather than the POSIX versions.
#

###################################################################################################
# Global Constants
#

typeset -gi EC_SUCCESS
typeset -gi EC_NOT_FOUND_ERROR

###################################################################################################
# @section Predicates
# @description File-system predicates.
#

#
# @description
#
# Determines if an XDG-compliant *cache* directory exists scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
#
# @exitcode 0 if the cache directory exists.
# @exitcode 1 if the cache directory *does not* exist.
#
function xdg_cache_exists_for() {
    emulate -L zsh

    local package="${1}"
    [[ -d $(xdg_cache_for "${package}") ]]
}
zplugins_remember_fn zplugins xdg_cache_exists_for

#
# @description
#
# Determines if an XDG-compliant *config* directory exists scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
#
# @exitcode 0 if the cache directory exists.
# @exitcode 1 if the cache directory *does not* exist.
#
function xdg_config_exists_for() {
    emulate -L zsh

    local package="${1}"
    [[ -d $(xdg_config_for "${package}") ]]
}
zplugins_remember_fn zplugins xdg_config_exists_for

#
# @description
#
# Determines if an XDG-compliant *data* directory exists scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
#
# @exitcode 0 if the cache directory exists.
# @exitcode 1 if the cache directory *does not* exist.
#
function xdg_data_exists_for() {
    emulate -L zsh

    local package="${1}"
    [[ -d $(xdg_data_for "${package}") ]]
}
zplugins_remember_fn zplugins xdg_data_exists_for

#
# @description
#
# Determines if an XDG-compliant *runtime* directory exists scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
#
# @exitcode 0 if the cache directory exists.
# @exitcode 1 if the cache directory *does not* exist.
#
function xdg_runtime_exists_for() {
    emulate -L zsh

    local package="${1}"
    [[ -d $(xdg_runtime_for "${package}") ]]
}
zplugins_remember_fn zplugins xdg_runtime_exists_for

#
# @description
#
# Determines if an XDG-compliant *state* directory exists scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
#
# @exitcode 0 if the cache directory exists.
# @exitcode 1 if the cache directory *does not* exist.
#
function xdg_state_exists_for() {
    emulate -L zsh

    local package="${1}"
    [[ -d $(xdg_state_for "${package}") ]]
}
zplugins_remember_fn zplugins xdg_state_exists_for

###################################################################################################
# @section Single-Valued Locations
# @description File-system locations based on single-valued XDG variables.
#

#
# @description
#
# Returns an XDG-compliant *cache* directory path scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
# @arg $2 create|true|yes|1 If set, will create the directory if it doesn't exist.
#
# @stdout The resulting path.
#
function xdg_cache_for() {
    emulate -L zsh

    local package="${1}"
    local create_if_not_exists="${2}"
    local package_path="${XDG_CACHE_HOME:-${HOME}/.cache}/${package}"

    if [[ ! -d "${package_path}" && "${create_if_not_exists}" =~ (#i)(create|true|yes|1) ]]; then
        mkdir -p "${package_path}"
    fi

    printf '%s' "${package_path:a}"
}
zplugins_remember_fn zplugins xdg_cache_for

#
# @description
#
# Returns an XDG-compliant *config* directory path scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
# @arg $2 create|true|yes|1 If set, will create the directory if it doesn't exist.
#
# @stdout The resulting path.
#
function xdg_config_for() {
    emulate -L zsh

    local package="${1}"
    local create_if_not_exists="${2}"
    local package_path="${XDG_CONFIG_HOME:-${HOME}/.config}/${package}"

    if [[ ! -d "${package_path}" && "${create_if_not_exists}" =~ (#i)(create|true|yes|1) ]]; then
        mkdir -p "${package_path}"
    fi

    printf '%s' "${package_path:a}"
}
zplugins_remember_fn zplugins xdg_config_for

#
# @description
#
# Returns an XDG-compliant *data* directory path scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
# @arg $2 create|true|yes|1 If set, will create the directory if it doesn't exist.
#
# @stdout The resulting path.
#
function xdg_data_for() {
    emulate -L zsh

    local package="${1}"
    local create_if_not_exists="${2}"
    local package_path="${XDG_DATA_HOME:-${HOME}/.local/share}/${package}"

    if [[ ! -d "${package_path}" && "${create_if_not_exists}" =~ (#i)(create|true|yes|1) ]]; then
        mkdir -p "${package_path}"
    fi

    printf '%s' "${package_path:a}"
}
zplugins_remember_fn zplugins xdg_data_for

#
# @description
#
# Returns an XDG-compliant *runtime* directory path scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
# @arg $2 create|true|yes|1 If set, will create the directory if it doesn't exist.
#
# @stdout The resulting path.
#
function xdg_runtime_for() {
    emulate -L zsh

    local package="${1}"
    local create_if_not_exists="${2}"
    local package_path="${XDG_RUNTIME_HOME:-/var}/${package}"

    if [[ ! -d "${package_path}" && "${create_if_not_exists}" =~ (#i)(create|true|yes|1) ]]; then
        mkdir -p "${package_path}"
    fi

    printf '%s' "${package_path:a}"
}
zplugins_remember_fn zplugins xdg_runtime_for

#
# @description
#
# Returns an XDG-compliant *state* directory path scoped to the named package.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
# @arg $2 create|true|yes|1 If set, will create the directory if it doesn't exist.
#
# @stdout The resulting path.
#
function xdg_state_for() {
    emulate -L zsh

    local package="${1}"
    local create_if_not_exists="${2}"
    local package_path="${XDG_STATE_HOME:-${HOME}/.local/state}/${package}"

    if [[ ! -d "${package_path}" && "${create_if_not_exists}" =~ (#i)(create|true|yes|1) ]]; then
        mkdir -p "${package_path}"
    fi

    printf '%s' "${package_path:a}"
}
zplugins_remember_fn zplugins xdg_state_for

###################################################################################################
# @section Search Locations
# @description File-system locations based on multi-valued XDG variables.
#

#
# @description
#
# Iterate through the directories in `XDG_CONFIG_DIRS` and see if it contains a scoped path for the
# given package, if so return the path.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
#
# @stdout The existing data path or an empty string.
#
# @exitcode 0 Success.
# @exitcode 5 No directory found (`EC_NOT_FOUND_ERROR`).
#
function xdg_find_config_for() {
    emulate -L zsh
        
    local package="${1}"
    local -a config_dirs
    IFS=':' read -r -A config_dirs <<< "${XDG_CONFIG_DIRS}"

    local config_dir
    for config_dir in "${config_dirs[@]}"; do
        if [[ -d "${config_dir}/${package}" ]]; then
            printf '%s' "${config_dir}/${package}"
            return ${EC_SUCCESS}
        fi
    done

    printf ''
    return ${EC_NOT_FOUND_ERROR}
}
zplugins_remember_fn zplugins xdg_find_config_for

#
# @description
#
# Iterate through the directories in `XDG_DATA_DIRS` and see if it contains a scoped path for the
# given package, if so return the path.
#
# @arg $1 string The name of a *package* to be included in the resulting path.
#
# @stdout The existing data path or an empty string.
#
# @exitcode 0 Success.
# @exitcode 5 No directory found (`EC_NOT_FOUND_ERROR`).
#
function xdg_find_data_for() {
    emulate -L zsh
        
    local package="${1}"
    local -a config_dirs
    IFS=':' read -r -A config_dirs <<< "${XDG_DATA_DIRS}"

    local config_dir
    for config_dir in "${config_dirs[@]}"; do
        if [[ -d "${config_dir}/${package}" ]]; then
            printf '%s' "${config_dir:a}/${package}"
            return ${EC_SUCCESS}
        fi
    done

    printf ''
    return ${EC_NOT_FOUND_ERROR}
}
zplugins_remember_fn zplugins xdg_find_data_for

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
function _zplugins_xdg_module_init() {
    emulate -L zsh

    load_and_export() {
        local file_name="${1}"
        while IFS= read -r line; do
            if [[ ${line} =~ ^XDG_[A-Z_]+= ]]; then
                eval "export ${line}"
            fi
        done < "${file_name}"
    }

    # This is for bootstrap purposes only
    zplugins_envvar_save xdg XDG_CONFIG_HOME
    if [[ "${OSTYPE}" == darwin* && -n "${XDG_USE_MACOS_LIBRARY}" ]]; then
        typeset -g XDG_CONFIG_HOME="${HOME}/Library/Application\ Support/.config"
    else
        typeset -g XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-${HOME}/.config}"
    fi

    if [[ -s ${XDG_CONFIG_HOME}/base-dirs.dirs ]]; then
        load_and_export ${XDG_CONFIG_HOME}/base-dirs.dirs
    else
        zplugins_envvar_save xdg XDG_CACHE_HOME
        if [[ -d "${HOME}/.cache" ]]; then
            typeset -g XDG_CACHE_HOME="${HOME}/.cache"
        elif [[ "${OSTYPE}" == darwin* && -n "${XDG_USE_MACOS_LIBRARY}" ]]; then
            typeset -g XDG_CACHE_HOME=$"${HOME}/Library/Application\ Support/Caches/.cache"
        else
            typeset -g XDG_CACHE_HOME="$(dirname "${TMPDIR}")/C/.cache"
        fi
        
        zplugins_envvar_save xdg XDG_CONFIG_DIRS
        if [[ "${OSTYPE}" == darwin* && -n "${XDG_USE_MACOS_LIBRARY}" ]]; then
            typeset -g XDG_CONFIG_DIRS="${XDG_CONFIG_HOME}"
        else
            typeset -g XDG_CONFIG_DIRS=":"
        fi
        
        zplugins_envvar_save xdg XDG_DATA_HOME
        if [[ "${OSTYPE}" == darwin* && -n "${XDG_USE_MACOS_LIBRARY}" ]]; then
            typeset -g XDG_DATA_HOME="${HOME}/Library/Application\ Support/.local/share"
        else
            typeset -g XDG_DATA_HOME="${HOME}/.local/share"
        fi
        
        zplugins_envvar_save xdg XDG_DATA_DIRS
        if [[ "${OSTYPE}" == darwin* && -n "${XDG_USE_MACOS_LIBRARY}" ]]; then
            typeset -g XDG_DATA_DIRS="${HOME}/.local/share:/usr/local/share:/usr/share"
        else
            typeset -g XDG_DATA_DIRS="/usr/local/share:/usr/share"
        fi

        zplugins_envvar_save xdg XDG_STATE_HOME
        if [[ "${OSTYPE}" == darwin* && -n "${XDG_USE_MACOS_LIBRARY}" ]]; then
            typeset -g XDG_STATE_HOME="${HOME}/Library/Application\ Support/.local/state"
        else
            typeset -g XDG_STATE_HOME="${HOME}/.local/state"
        fi
        
        zplugins_envvar_save xdg XDG_RUNTIME_HOME
        if [[ -d "${HOME}/.local/runtime" ]]; then
            typeset -g XDG_RUNTIME_HOME="${HOME}/.local/runtime"
        elif [[ "${OSTYPE}" == Linux* ]]; then
            typeset -g XDG_RUNTIME_DIR="/run/user/$(id -u)"
        else
            typeset -g XDG_RUNTIME_HOME="$(dirname "$TMPDIR")/T/.local/runtime"
        fi
    fi

    if [[ -s ${XDG_CONFIG_HOME}/user-dirs.dirs ]]; then
        load_and_export ${XDG_CONFIG_HOME}/user-dirs.dirs
    else
        zplugins_envvar_save xdg XDG_DESKTOP_DIR
        typeset -g XDG_DESKTOP_DIR="${HOME}/Desktop"
        zplugins_envvar_save xdg XDG_DOCUMENTS_DIR
        typeset -g XDG_DOCUMENTS_DIR="${HOME}/Documents"
        zplugins_envvar_save xdg XDG_DOWNLOAD_DIR
        typeset -g XDG_DOWNLOAD_DIR="${HOME}/Downloads"
        zplugins_envvar_save xdg XDG_TEMPLATES_DIR
        typeset -g XDG_TEMPLATES_DIR="${HOME}/Templates"
        zplugins_envvar_save xdg XDG_MUSIC_DIR
        typeset -g XDG_MUSIC_DIR="${HOME}/Music"
        zplugins_envvar_save xdg XDG_PICTURES_DIR
        typeset -g XDG_PICTURES_DIR="${HOME}/Pictures"
        zplugins_envvar_save xdg XDG_PUBLICSHARE_DIR
        typeset -g XDG_PUBLICSHARE_DIR="${HOME}/Public"
        zplugins_envvar_save xdg XDG_VIDEOS_DIR
        typeset -g XDG_VIDEOS_DIR="${HOME}/Movies"
    fi
}
zplugins_remember_fn zplugins _zplugins_xdg_module_init

#
# @internal
#
function _zplugins_xdg_module_unload() {
    emulate -L zsh

    zplugins_envvar_restore xdg XDG_CONFIG_HOME
    if [[ ! -s ${XDG_CONFIG_HOME}/base-dirs.dirs ]]; then
        zplugins_envvar_restore xdg XDG_CACHE_HOME
        zplugins_envvar_restore xdg XDG_CONFIG_DIRS
        zplugins_envvar_restore xdg XDG_DATA_HOME
        zplugins_envvar_restore xdg XDG_DATA_DIRS
        zplugins_envvar_restore xdg XDG_STATE_HOME        
        zplugins_envvar_restore xdg XDG_RUNTIME_HOME
    fi
    if [[ -s ${XDG_CONFIG_HOME}/user-dirs.dirs ]]; then
        zplugins_envvar_restore xdg XDG_DESKTOP_DIR
        zplugins_envvar_restore xdg XDG_DOWNLOAD_DIR
        zplugins_envvar_restore xdg XDG_TEMPLATES_DIR
        zplugins_envvar_restore xdg XDG_PUBLICSHARE_DIR
        zplugins_envvar_restore xdg XDG_DOCUMENTS_DIR
        zplugins_envvar_restore xdg XDG_MUSIC_DIR
        zplugins_envvar_restore xdg XDG_PICTURES_DIR
        zplugins_envvar_restore xdg XDG_VIDEOS_DIR
    fi
}
zplugins_remember_fn zplugins _zplugins_xdg_module_unload
