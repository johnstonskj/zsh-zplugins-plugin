# Plugin zplugins

Lightweight Zsh plugin pseudo-manager.

## Overview

A very bare-bones Zsh plugin manager which can be used as a set of plugin
utilities or as a framework.

### Plugin Life-cycle

The following state chart shows the basic lifecycle of a plugin, from
nothing, through loading, unloading and shell termination.

```text
┊                          (○)
┊                           │ load
┊                           ▼
┊   ╭────────┬──────────────┴───────────────────────────────╮
┊   │ source ▼              loading                         │
┊   │   ╭────┴────╮     ╭────────────╮     ╭────────────╮   │
┊   │   │ sourced ├────▶︎┤ pre-loaded ├────▶︎┤ registered │   │ 
┊   │   ╰────┬────╯ set ╰──────┬─────╯ add ╰──────┬─────╯   │
┊   │        ▼                 ▼                  ▼         │
┊   ╰───────(×)───────────────(×)─────────────────┼─────────╯
┊                             ┌──◀︎────────────────┘                   
┊                         ╭───┴────╮
┊                         │ loaded ├────────────────────────┐
┊                         ╰───┬────╯      shell-termination │
┊                             │ unload                      │
┊                             ▼                             │
┊      ╭──────────┬───────────┴───────────────────╮         │
┊      │   remove ▼        unloading              │         │
┊      │   ╭──────┴───────╮        ╭──────────╮   │         │
┊      │   │ unregistered ├───────▶︎┤ unloaded ├─▶︎─┼──▶︎(●)◀︎──┘  
┊      │   ╰──────────────╯ unset  ╰─────┬────╯   │
┊      │                                 ▼        │
┊      ╰────────────────────────────────(×)───────╯
```

Note that the symbol `(○)` denotes the initial state, `(●)` denotes the
final state, and `(×)` denotes an error (also final) state.

States:

* **loading**; a compound state denoting the process of finding the source
file, evaluating it and registering it as a plugin.
* **sourced**; the source file has been evaluated successfully.
* **pre-loaded**; the plugin auto-registration tasks are completed and the
plugin's `_init` function has been called.
* **registered**; the plugin has been added to the loaded plugin list.
* **loaded**; the plugin is now running.
* **unregistered**; the plugin has been removed from the loaded plugin list.
* **unloaded**; the plugin's `_unload` function has been called and all
auto-deregistration tasks are completed.

Events:

* **load**; corresponds to the `@zplugins_plugin_load` function being called.
* **source**; evaluate the plugin source file using the shell builtin
`source` command.
* **set**; set up the plugin by registering any relevant components.
* **add**; add the plugin to the managed list.
* **unload**; corresponds to the `@zplugins_plugin_unload` function being called.
* **shell-termination**; when a shell exits by any means.
* **remove**; remove the plugin from the managed list.
* **unset**; tear down the plugin by deregistering any relevant components.

### Plugin State Management

Rather than rely on global variables as described in
[standard-plugins-hash](https://wiki.zshell.dev/community/zsh_plugin_standard#standard-plugins-hash)
settings for this plugin itself and those it manages are stored in the zstyle
system. See the [context](./context.md) module for details.

### Variables

* **zplugins**: An array of strings of the form `name[=path]|` where plugin
names are required, however the path may be left empty **if** the plugin
conforms to naming conventions and exists in the directory
`ZPLUGINS_PLUGIN_HOME`.
* **zplugins_bootstrap**: As above, but for bootstrap plugins required
before the main list is loaded.
* **ZPLUGINS_ONLY_MODULES**: A space-speparated list of module names to be
loaded instead of the default (all). For advanced usage only.
* **ZPLUGINS_PLUGIN_HOME**: A path to a directory to act as the root for
plugin sources without explicit paths.

### Modules

* [aliases](./aliases.md)
* [context](./context.md)
* [env](./env.md)
* [errors](./errors.md)
* [fields](./fields.md)
* [functions](./functions.md)
* [load](./load.md)
* [log](./log.md)
* [manager](./manager.md)
* [paths](./paths.md)
* [profile](./profile.md)
* [remotes](./remotes.md)


