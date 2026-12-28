# dotfiles

Personal shell, terminal, and tool configuration. Git stores the source files
and mise links them into your home directory.

## Set up a new machine

Install [mise](https://mise.jdx.dev/installing-mise.html) with support for
`mise dot`. The Zsh startup file expects mise at `~/.local/bin/mise`, where
the official mise installer puts it. Run the following from your existing shell.

```sh
git clone https://github.com/harryvince/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
mise trust ./mise.toml
mise dot apply --dry-run
mise dot apply
mise dot status --missing
```

You can also run `make setup` in the checkout to apply the links after
trusting the manifest. To install the CLI tools declared in the linked mise
config, run `mise install`. On macOS, with Homebrew installed, run `make brew`
from the checkout to install the apps and packages in `Brewfile`.

## Update an existing machine

From `~/.dotfiles`, run `git pull --ff-only` and repeat the trust, preview,
apply, and status commands above. Existing Stow links that already point into
this checkout can be used as-is. If the preview reports a conflicting file or
directory, keep a copy outside the target path and move the existing item out
of the way before applying. Review any symlink the preview says it will repoint.

On Linux the manifest links `~/Library` as a directory. On macOS it links
only the Ghostty config inside `~/Library`. If a previous setup linked the
entire `~/Library` on macOS to this checkout, move that symlink out of the
way before applying.

## Keep machine-specific launchers local

`~/.local/share/bin` links to the checkout's bin directory. To keep a local
`secret-vault` launcher out of Git status, add this line to
`~/.dotfiles/.git/info/exclude`:

```gitignore
/.local/share/bin/secret-vault
```
