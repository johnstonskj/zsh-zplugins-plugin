# Module errors

Generic definitions for exit codes and predicates.

## Overview

|   | Constant             | Description                        | Predicate                  |
|---|----------------------|------------------------------------|----------------------------|
| 0 | `EC_SUCCESS`         | All good.                          | `@is_success`              |
| 1 | `EC_ERROR`           | An unspecified error occurred.     | `@is_error`                |
| 2 | `EC_ARG_ERROR`       | Incorrect arguments provided.      | `@is_argument_error`       |
| 3 | `EC_EXEC_ERROR`      | Execution of sub-process failed.   | `@is_execution_error`      |
| 4 | `EC_EXISTS_ERROR`    | File system entity already exists. | `@is_already_exists_error` |
| 5 | `EC_NOT_FOUND_ERROR` | File system entity not found.      | `@is_not_found_error`      |

## Index

* [@is_success](#issuccess)
* [@is_not_success](#isnotsuccess)
* [@is_error](#iserror)
* [@is_argument_error](#isargumenterror)
* [@is_execution_error](#isexecutionerror)
* [@is_already_exists_error](#isalreadyexistserror)
* [@is_not_found_error](#isnotfounderror)

### @is_success

Test whether it's argument equals `EC_SUCCESS`.

#### Arguments

* **$1** (int): The value to test

#### Exit codes

* **0**: The value of `$1` **is** equal to `EC_SUCCESS`.
* **1**: The value of `$1` is **not** equal to `EC_SUCCESS`.

### @is_not_success

Test whether it's argument **does not** equal `EC_SUCCESS`.

#### Arguments

* **$1** (int): The value to test

#### Exit codes

* **0**: The value of `$1` is **not** equal to `EC_SUCCESS`.
* **1**: The value of `$1` **is** equal to `EC_SUCCESS`.

### @is_error

Test whether it's argument equals `EC_ERROR`.

#### Arguments

* **$1** (int): The value to test

#### Exit codes

* **0**: The value of `$1` **is** equal to `EC_ERROR`.
* **1**: The value of `$1` is **not** equal to `EC_ERROR`.

### @is_argument_error

Test whether it's argument equals `EC_ARG_ERROR`.

#### Arguments

* **$1** (int): The value to test

#### Exit codes

* **0**: The value of `$1` **is** equal to `EC_ARG_ERROR`.
* **1**: The value of `$1` is **not** equal to `EC_ARG_ERROR`.

### @is_execution_error

Test whether it's argument equals `EC_EXEC_ERROR`.

#### Arguments

* **$1** (int): The value to test

#### Exit codes

* **0**: The value of `$1` **is** equal to `EC_EXEC_ERROR`.
* **1**: The value of `$1` is **not** equal to `EC_EXEC_ERROR`.

### @is_already_exists_error

Test whether it's argument equals `EC_EXISTS_ERROR`.

#### Arguments

* **$1** (int): The value to test

#### Exit codes

* **0**: The value of `$1` **is** equal to `EC_EXISTS_ERROR`.
* **1**: The value of `$1` is **not** equal to `EC_EXISTS_ERROR`.

### @is_not_found_error

Test whether it's argument equals `EC_NOT_FOUND_ERROR`.

#### Arguments

* **$1** (int): The value to test

#### Exit codes

* **0**: The value of `$1` **is** equal to `EC_NOT_FOUND_ERROR`.
* **1**: The value of `$1` is **not** equal to `EC_NOT_FOUND_ERROR`.

