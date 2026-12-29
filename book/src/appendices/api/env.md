# Module env

Plugin environment variable helpers.

## Overview

This module provides the ability for a plugin to safely define global
environment variables; for example, it takes care of saving the old
value in the plugin context to be restored on unload.

## Index

* [zplugins_normalize_zero](#zpluginsnormalizezero)
* [zplugins_envvar_save](#zpluginsenvvarsave)
* [zplugins_envvar_restore](#zpluginsenvvarrestore)

### zplugins_normalize_zero

Normalize the value of the `$0` variable as described in
[zero-handling](https://wiki.zshell.dev/community/zsh_plugin_standard#zero-handling).

#### Example

```bash
0="$(@zplugins_normalize_zero "${0}")"
```

#### Arguments

* **$1** (string): The plugin's name.

#### Output on stdout

* The normalized path value.

### zplugins_envvar_save

Save the state of the variable `VARNAME`.

Variable values are stored in the plugin context with the name `old-VARNAME`.

#### Arguments

* **$1** (string): The plugin's name.
* **$2** (string): Name of the environment variable to save.

#### See also

* [@zplugins_envvar_restore](#zpluginsenvvarrestore)

### zplugins_envvar_restore

Restore the original state of the variable `VARNAME`.

Variable values are stored in the plugin context with the name `old-VARNAME`.

#### Arguments

* **$1** (string): The plugin's name.
* **$2** (string): Name of the environment variable to restore.

#### See also

* [@zplugins_envvar_save](#zpluginsenvvarsave)

