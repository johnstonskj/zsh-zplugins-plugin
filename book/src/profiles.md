# Using Profiles

A profile, more specifically, the currently active profile,  is a simple string
identifier that can be used to name a *context* in which a particular plugin, or
plugins, should be loaded. For example, in the following `.zshrc` fragment we
append to the list of plugins we wish to load when we are at work.

```bash
zplugins+=(
    starship
)

if [[ "${ZPLUGINS_PROFILE}" == "work" ]]  ; then
    zplugins+=(
        vpn
        slack
    )
fi
```

This allows files such as `.zshrc` to be defined for multiple machines with
profile specific sections, and have these in version control and shared for
consistency. Tools such as [mise](https://mise.jdx.dev) allow for dynamic
sharing and synchronization of *bootstrap* files via Github for example. In such
an environment each machine only requires a single file, not under version
control, which sets it's profile, and which then determines how the shell
environment is constructed.

The active profile is also the preferred mechanism for plugins to determine
optional behavior as well.

## Defining a Profile

The profile name is any string of non-whitespace characters; usually
alphanumeric with hyphens and underscores however this is not enforced.

The value for this name is determined from the following steps

1. The value of the environment variable `${ZPLUGINS_PROFILE}`,
2. The first *term* found in one of the following files loaded in order:

   1. `${ZPLUGINS_PLUGIN_HOME}/profile`
   2. `$(xdg_config_for zplugins)/profile`
   3. `${HOME}/zplugins-profile`

3. The value 'default'.
