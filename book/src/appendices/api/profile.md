# Module profile

Plugin profile discovery.

## Overview

The profile, specifically, the currently active profile, can be used during
load time to determine which plugins to load, and is the preferred mechanism
for plugins to determine optional behavior.

The profile name, is a string of non-whitespace characters, usually
alphanumeric with hyphens and underscores however this is not enforced. The
value for this name is determined from the following steps.

<!-- markdownlint-disable MD033 --><ol>
<li>The value of the environment variable <code>${ZPLUGINS_PROFILE}</code></li>
<li>The first <em>term</em> found in one of the following files in order:</li>
<ol>
<li><code>${ZPLUGINS_PLUGIN_HOME}/profile</code></li>
<li><code>$(xdg_config_for zplugins)/profile</code></li>
<li><code>${HOME}/zplugins-profile</code></li>
</ol>
<li>The value 'default'.</li>
</ol><!-- markdownlint-enable MD033 -->

This module defines the following variables:

* **`ZPLUGINS_PROFILE`**: The profile name that can be used to conditionally
load modules, based on the active profile. Typically 'home', 'work', or
'default'.

## Index

* [zplugins_active_profile](#zpluginsactiveprofile)
* [_zplugins_profile_discovery](#zpluginsprofilediscovery)

### zplugins_active_profile

This return the currently active profile name.

_Function has no arguments._

#### Output on stdout

* The active profile name.

## Plugin-Public Functions

These are all **internal** functions used across the zplugin plugin, it should **not** be used
by any other plugin.

### _zplugins_profile_discovery

Determine the current profile name from the known environment variable and file locations.

This implements the fallback logic outlined in the module description above.

_Function has no arguments._

#### Variables set

* ZPLUGINS_PROFILE

