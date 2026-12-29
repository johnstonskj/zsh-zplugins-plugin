# Module remotes

Plugin remote repository definition/management.

## Overview

These are all **internal** functions used across the zplugin plugin, it should **not** be used
by any other plugin.

## Index

* [_zplugins_remote_clone](#zpluginsremoteclone)
* [_zplugins_remote_status](#zpluginsremotestatus)
* [_zplugins_remote_update](#zpluginsremoteupdate)

## Plugin-Public Functions

These are all **internal** functions used across the zplugin plugin, it should **not** be used
by any other plugin.

### _zplugins_remote_clone

Clone a remote repository as a local plugin.

#### Exit codes

* **0**:  git command finished successfully (`EC_SUCCESS`).
* **3**:  error executing git, pushd, or popd (`EC_EXEC_ERROR`).
* **4**:  repository path cannot be an existing file or directory for clone (`EC_EXISTS_ERROR`).
* **5**:  repository path parent is not an existing directory for clone (`EC_NOT_FOUND_ERROR`).

### _zplugins_remote_status

Check a local plugin directory with regard to it's upstream repository.

#### Exit codes

* **0**:  local repository is up-to-date with upstream (`SC_UP_TO_DATE`).
* **1**:  local repository is behind upstream, needs to pull (`SC_LOCAL_IS_BEHIND`).
* **2**:  local repository is ahead of upstream, ERROR (`SC_LOCAL_IS_AHEAD`).
* **3**:  other error (`SC_ERROR`).

### _zplugins_remote_update

Update a local plugin directory from it's upstream repository.

#### Exit codes

* **0**:  git command finished successfully (`EC_SUCCESS`).
* **2**:  the provided plugin path is not a git repository (`EC_ARG_ERROR`).
* **3**:  error executing git, pushd, or popd (`EC_EXEC_ERROR`).

