# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name Module remotes
# @brief Plugin remote repository definition/management.
#
# @description
#
# TBD
#

###################################################################################################
# Global State

typeset -gi EC_SUCCESS
typeset -gi EC_ARG_ERROR
typeset -gi EC_EXEC_ERROR
typeset -gi EC_EXISTS_ERROR
typeset -gi EC_NOT_FOUND_ERROR

typeset -gir SC_UP_TO_DATE=0
typeset -gir SC_LOCAL_IS_BEHIND=1
typeset -gir SC_LOCAL_IS_AHEAD=2
typeset -gir SC_ERROR=3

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
# Clone a remote repository as a local plugin.
#
# @exitcode 0  git command finished successfully (`EC_SUCCESS`).
# @exitcode 3  error executing git, pushd, or popd (`EC_EXEC_ERROR`).
# @exitcode 4  repository path cannot be an existing file or directory for clone (`EC_EXISTS_ERROR`).
# @exitcode 5  repository path parent is not an existing directory for clone (`EC_NOT_FOUND_ERROR`).
#
_zplugins_remote_clone() {
    local repository="${1}"
    local local_name="${2}"
    local local_path="${3:-ZPLUGINS_PLUGIN_HOME}"
    local plugin_path="${local_path}/${local_name}"

    if [[ -e "${local_name}" ]]; then
        log_error "clone: repository path cannot be an existing file or directory."
        return ${EC_EXISTS_ERROR}
    elif [[ ! -d $(basename "${local_name}") ]]; then
        log_error "clone: repository path parent is not an existing directory."
        return ${EC_NOT_FOUND_ERROR}
    else
        mkdir -p "${plugin_path}" >/dev/null 2>&1
        return _zplugins_remote_git clone "${repository}"
    fi
}
zplugins_remember_fn zplugins _zplugins_remote_clone

#
# @description
#
# Check a local plugin directory with regard to it's upstream repository.
# 
# @exitcode 0  local repository is up-to-date with upstream (`SC_UP_TO_DATE`).
# @exitcode 1  local repository is behind upstream, needs to pull (`SC_LOCAL_IS_BEHIND`).
# @exitcode 2  local repository is ahead of upstream, ERROR (`SC_LOCAL_IS_AHEAD`).
# @exitcode 3  other error (`SC_ERROR`).
#
_zplugins_remote_status() {
    local plugin_path="${1}"
    local exit_status
    
    if _zplugins_remote_git rev-parse "${plugin_path}" --is-inside-work-tree ; then
        _zplugins_remote_git fetch "${plugin_path}" --quiet
        
        # 3. Verify the current branch actually tracks an upstream branch
        UPSTREAM=$(_zplugins_remote_git rev-parse "${plugin_path}" --abbrev-ref --symbolic-full-name @{u})
        if [[ -n "$UPSTREAM" ]]; then
            # 4. Compare commit hashes
            LOCAL=$(git rev-parse @)
            REMOTE=$(git rev-parse @{u})
            BASE=$(git merge-base @ @{u})

            if [[ "$LOCAL" == "$REMOTE" ]]; then
                exit_status=${SC_UP_TO_DATE}
            elif [[ "$LOCAL" == "$BASE" ]]; then                log_info "upstream changes available (behind $UPSTREAM)"
                exit_status=${SC_LOCAL_IS_BEHIND}
            elif [[ "$REMOTE" == "$BASE" ]]; then
                exit_status=${SC_LOCAL_IS_AHEAD}
            else
                log_warning "branches have diverged from $UPSTREAM"
                exit_status=${SC_ERROR}
            fi
        else
            log_error "no upstream branch configured for current branch."
            exit_status=${SC_ERROR}
        fi
    else
        log_error "not inside a git repository, path: ${plugin_path}."
        exit_status=${SC_ERROR}
    fi

    return ${exit_status}
}
zplugins_remember_fn zplugins _zplugins_remote_status

#
# @description
#
# Update a local plugin directory from it's upstream repository.
#
# @exitcode 0  git command finished successfully (`EC_SUCCESS`).
# @exitcode 2  the provided plugin path is not a git repository (`EC_ARG_ERROR`).
# @exitcode 3  error executing git, pushd, or popd (`EC_EXEC_ERROR`).
#
_zplugins_remote_update() {
    local plugin_path="${1}"
    local exit_status
    
    if _zplugins_remote_git rev-parse "${plugin_path}" --is-inside-work-tree ; then
        return _zplugins_remote_git pull "${plugin_path}"
    else
        log_error "Error: Not inside a git repository, path: ${plugin_path}."
        return ${EC_ARG_ERROR}
    fi
}
zplugins_remember_fn zplugins _zplugins_remote_update

###################################################################################################
# Private Functions

#
# @internal
#
# @description
#
# Error-handling/reporting wrapper around `git`.
#
# @exitcode 0  git command finished successfully (`EC_SUCCESS`).
# @exitcode 3  error executing git, pushd, or popd (`EC_EXEC_ERROR`).
#
_zplugins_remote_git() {
    local command="${1}"
    local repo_path="${2}"
    shift 2
    local git_args=${@}

    pushd "${repo_path}" >/dev/null 2>&1 || return ${EC_EXEC_ERROR}

    git "$command" ${git_args}
    local errno=$?
    if ! errno ; then
        log_error "git failed to execute command '${command}', arguments: ${git_args}, error: $errno"
        return ${EC_EXEC_ERROR}
    fi

    popd >/dev/null 2>&1 || return ${EC_EXEC_ERROR}

    return ${EC_SUCCESS}
}
zplugins_remember_fn zplugins _zplugins_remote_git

#
# @internal
#
# @description 
#
# Called by the plugin manager to unload and unset any global state.
#
_zplugins_remotes_module_unload() {
    typeset +r SC_UP_TO_DATE
    unset SC_UP_TO_DATE
    typeset +r SC_LOCAL_IS_BEHIND
    unset SC_LOCAL_IS_BEHIND
    typeset +r SC_LOCAL_IS_AHEAD
    unset SC_LOCAL_IS_AHEAD
    typeset +r SC_ERROR
    unset SC_ERROR
}
