# dotfiles

Managed with [chezmoi](https://www.chezmoi.io). Fish on macOS, Nushell on Windows, and everything else shared.

## New Mac

```sh
sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply olivermrose
```

## New Windows PC

```powershell
setx XDG_CONFIG_HOME "$env:USERPROFILE\.config"
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
winget install twpayne.chezmoi
```

Then, in a new terminal:

```powershell
chezmoi init --apply olivermrose
```

## Daily use

```sh
chezmoi edit --apply <file>  # change a file
chezmoi re-add               # save edits made directly to live files (not templates)
chezmoi update               # pull and apply changes from the other machine
```
