# Module booleans

Simple boolean predicates.

## Overview

Since boolean types are not present in Zsh, this module uses the typical
numeric `1` for true and `0` for false but also extends to textual values
to allow for user input.

| Type          | True      | False     |
|---------------|-----------|-----------|
| Numeric       | `1`       | `0`       |
| String        | `true`    | `false`   |
| String Input  | `yes`     | `no`      |

## Index

* [@boolean_is_true](#booleanistrue)
* [@boolean_is_truthy](#booleanistruthy)
* [@boolean_is_false](#booleanisfalse)
* [@boolean_is_valid](#booleanisvalid)

### @boolean_is_true

Test whether it's argument is a boolean _true_ value; values are `true`, `yes`, and `1`.

#### Arguments

* **$1** (string): The value to test

#### Exit codes

* **0**: The value of `$1` **is** a truth value.
* **1**: The value of `$1` is **not** a truth value.

### @boolean_is_truthy

Test whether it's argument is a _truthy_ value, basically _not false_.

#### Arguments

* **$1** (string): The value to test

#### Exit codes

* **0**: The value of `$1` **is** a _truthy_ value.
* **1**: The value of `$1` is **not** a _truthy_ value.

### @boolean_is_false

Test whether it's argument is a boolean _falsity_ value; values are `false`, `no`, and `0`.

#### Arguments

* **$1** (string): The value to test

#### Exit codes

* **0**: The value of `$1` **is** a falsity value.
* **1**: The value of `$1` is **not** a falsity value.

### @boolean_is_valid

Test whether it's argument is valid boolean value.

#### Arguments

* **$1** (string): The value to test

#### Exit codes

* **0**: The value of `$1` **is** a boolean value.
* **1**: The value of `$1` is **not** a boolean value.

