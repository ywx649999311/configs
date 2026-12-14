### Weixiang Yu's config files

Configuration files for a local macOS working environment.

- `gitconfig_local_zsh`: Git configuration (needs `git-lfs` installed).
- `user-settings/`: JupyterLab settings, same as seen under `Settings -> Advanced Settings Editor`.
- `jupyter_notebook_config.py`: Jupyter server settings.
- `notebook_templates/`: Notebook templates (not installed by the setup scripts).
- `pycodestyle`: pycodestyle settings.
- `viz/`: Matplotlib rc file (not installed by the setup scripts).
- `other_config_files/`: `.zshrc` and iTerm2 settings.
- `setup_local_zsh.sh`: Set up the environment using the above files, and install oh-my-zsh and its custom plugins if missing (soft links and copies).

Run from within this directory:

```
zsh setup_local_zsh.sh
```

Note: the setup script replaces `~/.jupyter/lab/user-settings` with the copy here, and
links `~/.zshrc` to the one here (a regular file already there is kept as `~/.zshrc.bak`).
Put secrets and machine-specific settings in `~/.zshrc.local`, which is sourced if present.
