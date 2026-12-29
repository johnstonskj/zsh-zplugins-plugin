# Current Plugins

## Bootstrap Plugins

* **`paths`**: simple functions for managing `PATH`, `MANPATH` and `FPATH`.
* **`shlog`**: logging utility functions for shell scripts.
* **`xdg`**: bootstrap/setup the XDG Base/User Directory environment
  variables.

## Zsh Plugins

* **`completion`**: configure Zsh core completion, including ensuring completion
  directories exist and loading builtins. The plugin also provides a set of
  public functions for adding and removing completion directories, and the
  ability to generate a completion file from a command.
* **`history`**: configure Zsh core history functionality, also provide `he` and
  **`hf`**: utility functions.

## Environment/Utility Plugins

* **`bat`**: defines aliases `cat`, and `battail` for bat, as well as setting the
  environment variables `MANPAGER` and `MANROFFOPT` to use bat.
* **`brew`**: defines the `HOMEBREW_PREFIX` and `HOMEBREW_CMD` environment
  variables and a set of useful predicates and functions for formulae and cask
  tests.
* **`eza`**: only defines a set of aliases for `eza` to take place of `ls`.
* **`fzf`**:
* **`getopt`**: ensure the `getopt` installed by homebrew is on the path prior to
  the default version.
* **`gnupg`**: set the environment variables `GNUPGHOME` and `GPG_TTY` if necessary.
* `**gsed`: se**: aliases for `sed` to call `gsed`.
* **`hd`**: set an alias `hd` for hex dump`.
* **`intelli_shell`**:
* **`less`**: set the environment variables `LESSHISTFILE` and `PAGER`, check that
  the history file directory exists, and alias `more` to `less`.
* **`myip`**: simply define the alias `myip`.
* **`nix`**: determine/set the environment variables `NIX_PROFILE` and `NIX_ROOT`,
  adding the relevant `bin` directory to `PATH`.
* **`starship`**:
* **`todo`**:
* **`zoxide`**:

## Developer Plugins

* **`antigravity`**: simply adds the non-standard package `bin` directory to `PATH`.
* **`bun`**: ensures the environment variable `BUN_INSTALL_CACHE_DIR` includes *at
  least* a user-local cache directory.
* **`cargo`**: ensures the `CARGO_HOME` environment variable contains the directory
  of the user-local Cargo installation. Additionally, adds rustup and cargo
  `bin` directories to `PATH`.
* **`code_puppy`**: sets the `CODE_PUPPY_NAME` environment variable if not present,
  and also creates a bare-bones `puppy.cfg` if it doesn't exist.
* **`emacs`**: Set emacs `EMACS_CONF` environment variable, and common shell
  variables `EDITOR`, `ALTERNATE_EDITOR`, and `VISUAL` appropriately
* **`gcloud`**: set the `GCLOUD_SDK_HOME` environment variable if the `gcloud-cli`
  formula is installed, then add to `PATH`, and add completions.
* **`gh`**: ensure completions are setup for the `gh` command.
* **`git`**: ensure the `git` installed by homebrew is on the path prior to the
  default version.
* **`guile`**: manage the set of Guile environment variables.
* **`kiro`**: set up environment when running inside AWS's Kiro IDE.
* **`llvm`**: set the standard build variables such as `LDFLAGS` and `CPPFLAGS` as
  well as specific ones such as `CLANG_CONFIG_FILE_SYSTEM_DIR` and
  `CLANG_CONFIG_FILE_USER_DIR`.
* **`mcfly`**:
* **`mise`**: Ensure mise is installed, and set the environment variables
  `MISE_CONFIG_DIR` and `MISE_ENV`.
* **`nix`**:
* **`openssh`**: set the `SSH_KEY_PATH` environment variable to the primary key
  pair.
* **`orbstack`**: set the `ORB_HOME` environment variable and update both `PATH` and
  `FPATH`.
* **`racket`**: set the `RACKET_HOME`, `RACKET_USER`, and `RACKET_VERSION`
  environment variables, adding to `PATH` as necessary.
* **`ruby`**:
* **`rust`**:
* **`rvm`**:
* **`vim`**:
* **`xcode`**:
