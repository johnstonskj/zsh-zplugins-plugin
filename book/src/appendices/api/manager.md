# Module manager

Plugin manager implementation.

## Overview

This module has **no** public interface, it is intended only to be called by
other modules. It defines specific behavior when used as a plugin manager as
defined by Zsh.

This module does define the following variable that may be set by the user
before initialization to determine the required behavior.

* **`ZPLUGINS_USE_AS_MANAGER`**: If set to `yes`, `true`, or `1` the plugin
will act as a limited plugin manager.


