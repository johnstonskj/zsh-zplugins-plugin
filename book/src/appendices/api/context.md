# Module context

Manage plugin context (Zstyle) data.

## Overview

Plugin *context* data, that is the metadata used when loading the plugin,
as well as values defined by the plugin such as aliases and functions, are
managed using `zstyle`. This provides a hierarchical format where we can
store all this information safely.

| Context                 | Style          | Type    | Default   | Comment                                                            |
| ----------------------- | ------------   | ------- | --------- | ------------------------------------------------------------------ |
|`:zplugins`              | `as-manager`   | boolean | 'no'      | determines if the manager acts as a *full* Zsh plugin manager.     |
|`:zplugins:plugins:NAME` | `plugin-dir`   | string  | `${0:h}`  | the directory the plugin is sourced from.                          |
|`:zplugins:plugins:NAME` | `plugin-file`  | string  | `${0:t}`  | the file the plugin is sourced from.                               |
|`:zplugins:plugins:NAME` | `dependencies` | array   | `()`      | a list of plugin names that NAME depends upon.                     |
|`:zplugins:plugins:NAME` | `functions`    | array   | `()`      | a list of all functions defined by the plugin.                     |
|`:zplugins:plugins:NAME` | `aliases`      | array   | `()`      | a list of all aliases defined by the plugin.                       |
|`:zplugins:plugins:NAME` | `old-VARNAME`  | string  | `''`      | saved value of environment variable named `VARNAME`.               |
|`:zplugins:plugins:NAME` | `deferred`     | string  | `''`      | an expression to be `eval`-ed during the last stag of `.zshrc`.    |
|`:zplugins:plugins:NAME` | `old-VARNAME`  | string  | `''`      | saved value of environment variable named `VARNAME`.               |
|`:zplugins:plugins:NAME` | `path`         | array   | `()`      | a list of additional directories to add to `PATH`.                 |

The public functions in this module are mainly accessors for the context
properties above.

## Index

* [zplugins_plugin_context](#zpluginsplugincontext)
* [zplugins_plugin_context_data](#zpluginsplugincontextdata)
* [_zplugins_ctx_get](#zpluginsctxget)
* [_zplugins_ctx_set](#zpluginsctxset)
* [_zplugins_plugin_ctx_get](#zpluginspluginctxget)
* [_zplugins_plugin_ctx_set](#zpluginspluginctxset)

### zplugins_plugin_context

Return the context path for the named plugin. This is the specific Zstyle path used as a prefix
for a specific plugin's context data.

#### Example

```bash
echo $(zplugins_plugin_context hello)
```

#### Arguments

* **$1** (string): The plugin's name.

#### Output on stdout

* The context path for the named plugin.

### zplugins_plugin_context_data

Return all context data stored for a specific plugin.

#### Arguments

* **$1** (string): The plugin's name.

#### Output on stdout

* The complete context data for the named plugin.

## Plugin-Public Functions

These are all **internal** functions used across the zplugin plugin, it should **not** be used
by any other plugin.

### _zplugins_ctx_get

Get a non-plugin scoped context value.

Note: This is an **internal** function used across the zplugin manager, it should not be used
by any other plugin.

#### Arguments

* **$1** (string): The name of the context field.

### _zplugins_ctx_set

Set a non-plugin scoped context value.

Note: This is an **internal** function used across the zplugin manager, it should not be used
by any other plugin.

#### Arguments

* **$1** (string): The name of the context field.
* **$2** (any): The value to set.

### _zplugins_plugin_ctx_get

Get a plugin scoped context value.

Note: This is an **internal** function used across the zplugin manager, it should not be used
by any other plugin.

#### Arguments

* **$1** (string): The name of the plugin.
* **$2** (string): The name of the context field.

### _zplugins_plugin_ctx_set

Set a plugin scoped context value.

Note: This is an **internal** function used across the zplugin manager, it should not be used
by any other plugin.

#### Arguments

* **$1** (string): The name of the plugin.
* **$2** (any): The value to set.

