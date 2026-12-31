# # @name: Module xdg

# @brief: Bootstrap/setup the XDG Base Directory environment variables.

## Overview

A set of utilities for query of XDG folders, these **not not** have a `zplugins` prefix as they
are intended as broad utilities.

### Variables

* `XDG_USE_MACOS_LIBRARY`; if set, use the Apple _File System Programming
Guide_ for directories rather than the POSIX versions.

## Index

* [xdg_cache_exists_for](#xdgcacheexistsfor)
* [xdg_config_exists_for](#xdgconfigexistsfor)
* [xdg_data_exists_for](#xdgdataexistsfor)
* [xdg_runtime_exists_for](#xdgruntimeexistsfor)
* [xdg_state_exists_for](#xdgstateexistsfor)
* [xdg_cache_for](#xdgcachefor)
* [xdg_config_for](#xdgconfigfor)
* [xdg_data_for](#xdgdatafor)
* [xdg_runtime_for](#xdgruntimefor)
* [xdg_state_for](#xdgstatefor)
* [xdg_find_config_for](#xdgfindconfigfor)
* [xdg_find_data_for](#xdgfinddatafor)

## Predicates

File-system predicates.

### xdg_cache_exists_for

Determines if an XDG-compliant *cache* directory exists scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.

#### Exit codes

* **0**: if the cache directory exists.
* **1**: if the cache directory *does not* exist.

### xdg_config_exists_for

Determines if an XDG-compliant *config* directory exists scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.

#### Exit codes

* **0**: if the cache directory exists.
* **1**: if the cache directory *does not* exist.

### xdg_data_exists_for

Determines if an XDG-compliant *data* directory exists scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.

#### Exit codes

* **0**: if the cache directory exists.
* **1**: if the cache directory *does not* exist.

### xdg_runtime_exists_for

Determines if an XDG-compliant *runtime* directory exists scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.

#### Exit codes

* **0**: if the cache directory exists.
* **1**: if the cache directory *does not* exist.

### xdg_state_exists_for

Determines if an XDG-compliant *state* directory exists scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.

#### Exit codes

* **0**: if the cache directory exists.
* **1**: if the cache directory *does not* exist.

## Single-Valued Locations

File-system locations based on single-valued XDG variables.

### xdg_cache_for

Returns an XDG-compliant *cache* directory path scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.
* **$2** (create|true|yes|1): If set, will create the directory if it doesn't exist.

#### Output on stdout

* The resulting path.

### xdg_config_for

Returns an XDG-compliant *config* directory path scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.
* **$2** (create|true|yes|1): If set, will create the directory if it doesn't exist.

#### Output on stdout

* The resulting path.

### xdg_data_for

Returns an XDG-compliant *data* directory path scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.
* **$2** (create|true|yes|1): If set, will create the directory if it doesn't exist.

#### Output on stdout

* The resulting path.

### xdg_runtime_for

Returns an XDG-compliant *runtime* directory path scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.
* **$2** (create|true|yes|1): If set, will create the directory if it doesn't exist.

#### Output on stdout

* The resulting path.

### xdg_state_for

Returns an XDG-compliant *state* directory path scoped to the named package.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.
* **$2** (create|true|yes|1): If set, will create the directory if it doesn't exist.

#### Output on stdout

* The resulting path.

## Search Locations

File-system locations based on multi-valued XDG variables.

### xdg_find_config_for

Iterate through the directories in `XDG_CONFIG_DIRS` and see if it contains a scoped path for the
given package, if so return the path.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.

#### Exit codes

* **0**: Success.
* **5**: No directory found (`EC_NOT_FOUND_ERROR`).

#### Output on stdout

* The existing data path or an empty string.

### xdg_find_data_for

Iterate through the directories in `XDG_DATA_DIRS` and see if it contains a scoped path for the
given package, if so return the path.

#### Arguments

* **$1** (string): The name of a *package* to be included in the resulting path.

#### Exit codes

* **0**: Success.
* **5**: No directory found (`EC_NOT_FOUND_ERROR`).

#### Output on stdout

* The existing data path or an empty string.

