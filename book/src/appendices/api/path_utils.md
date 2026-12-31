# # @name: Module path_utils

# @brief: Simple functions for managing `PATH`, `MANPATH` and `FPATH`.

## Overview

A set of path utilities, these **not not** have a `zplugins` prefix as they are intended as 
broad utilities.

## Index

* [path_append](#pathappend)
* [path_append_if_exists](#pathappendifexists)
* [path_prepend](#pathprepend)
* [path_prepend_if_exists](#pathprependifexists)
* [man_path_append](#manpathappend)
* [man_path_append_if_exists](#manpathappendifexists)
* [man_path_prepend](#manpathprepend)
* [man_path_prepend_if_exists](#manpathprependifexists)
* [function_path_append](#functionpathappend)
* [function_path_append_if_exists](#functionpathappendifexists)
* [function_path_prepend](#functionpathprepend)
* [function_path_prepend_if_exists](#functionpathprependifexists)
* [source_if_exists](#sourceifexists)

## Functions for `PATH`

Modification functions for the execution PATH/path 
variable/array.

### path_append

Add `$1` to the *end* of the environment variable `${PATH}`.

#### Arguments

* **$1** (path): The directory path to append.

#### Variables set

* PATH

### path_append_if_exists

Add `$1` to the *end* of the environment variable `${PATH}` *only* if it exists.

#### Arguments

* **$1** (path): The directory path to append.

#### Variables set

* PATH

### path_prepend

Add `$1` to the *beginning* of the environment variable `${PATH}`.

#### Arguments

* **$1** (path): The directory path to prepend.

#### Variables set

* PATH

### path_prepend_if_exists

Add `$1` to the *beginning* of the environment variable `${PATH}` *only* if it exists.

#### Arguments

* **$1** (path): The directory path to prepend.

#### Variables set

* PATH

## Functions for `MANPATH`

Modification functions for MANPATH variable.

### man_path_append

Add `$1` to the *end* of the environment variable `${MANPATH}`.

#### Arguments

* **$1** (path): The directory path to append.

#### Variables set

* MANPATH

### man_path_append_if_exists

Add `$1` to the *end* of the environment variable `${MANPATH}` *only* if it exists.

#### Arguments

* **$1** (path): The directory path to append.

#### Variables set

* MANPATH

### man_path_prepend

Add `$1` to the *beginning* of the environment variable `${MANPATH}`.

#### Arguments

* **$1** (path): The directory path to prepend.

#### Variables set

* MANPATH

### man_path_prepend_if_exists

Add `$1` to the *beginning* of the environment variable `${MANPATH}` *only* if it exists.

#### Arguments

* **$1** (path): The directory path to prepend.

#### Variables set

* MANPATH

## Functions for `FPATH`

Modification functions for the function path FPATH/fpath 
variable/array.

### function_path_append

Add `$1` to the *end* of the environment variable `${FPATH}`.

#### Arguments

* **$1** (path): The directory path to append.

#### Variables set

* FPATH

### function_path_append_if_exists

Add `$1` to the *end* of the environment variable `${FPATH}` *only* if it exists.

#### Arguments

* **$1** (path): The directory path to append.

#### Variables set

* FPATH

### function_path_prepend

Add `$1` to the *beginning* of the environment variable `${FPATH}`.

#### Arguments

* **$1** (path): The directory path to prepend.

#### Variables set

* FPATH

### function_path_prepend_if_exists

Add `$1` to the *beginning* of the environment variable `${FPATH}` *only* if it exists.

#### Arguments

* **$1** (path): The directory path to prepend.

#### Variables set

* FPATH

## Sourcing

Conditional script source function.

### source_if_exists

#### Arguments

* **$1** (path): The file path for a script to source, but *only* if it exists as a non-empty file.

