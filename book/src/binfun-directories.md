# Embedded Directories

The plugin manager, during load time for a plugin, treats two directories as
having special content, and if present will automatically trigger certain
behavior. The following documents the two special cases today.

## Function Directories

While writing plugin functions is easy, and when those functions are small or
small in number, it is convenient to keep them in the plugin file. However,
sometimes functions may become larger, or managing them outside the plugin's
main file is more manageable. To support this, during loading of a plugin if
the plugin has a directory named `functions` at the same level as the plugin
main file, it will be treated as a collection of loadable functions and added
to `FPATH`.

Each file in the directory is assumed to be a stand-alone function, so if shared
functions exist or non-visible elements these should be put in a sub-directory
of `functions` by convention. Each will be loaded by the manager, registered
with the plugin and therefore unloaded with the plugin.

```text
/
├─ functions/
│  ├─ hello-world
│  └─ goodbye-world
└─ zsh-hello-plugin
```

## Binary Directories

If the plugin has a directory named `bin` at the same level as the plugin main
file, it will be treated as the location of binary files and will automatically
be added to `PATH`. This registration is noted in the plugin context so that it
is removed on plugin unload.

This is useful for scripts which are stand-alone, i.e. not functions, and which
may be distributed with the plugin and do not need to be installed as they are
made automatically available by the plugin manager.

```text
/
├─ bin/
│  ├─ hello-world
│  └─ goodbye-world
└─ zsh-hello-plugin
```
