#!/bin/zsh

CWD=${PWD}
GITCONFIG="gitconfig_local_zsh"
JUPYTER_CONFIG="jupyter_notebook_config.py"
PYCODESTYLE="pycodestyle"

# pycodestyle config
ln -sf "${CWD}/${PYCODESTYLE}" "${HOME}/.config/pycodestyle"

# git bash configuration
ln -sf "${CWD}/${GITCONFIG}" "${HOME}/.gitconfig"
ln -sf "${CWD}/${JUPYTER_CONFIG}" "${HOME}/.jupyter/${JUPYTER_CONFIG}"

# jupyter notebook user settings
JLab="${HOME}/.jupyter/lab/user-settings"
if [ -d "$JLab" ]; then
    rm -r "$JLab"; 
fi

mkdir -p "${HOME}/.jupyter/lab/user-settings" 
cp -rf "${CWD}/user-settings" "${HOME}/.jupyter/lab/"

# oh-my-zsh and the custom plugins .zshrc loads (skipped when already present)
ZSH_DIR="${HOME}/.oh-my-zsh"
[ -d "$ZSH_DIR" ] || git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$ZSH_DIR"
for repo in zsh-users/zsh-autosuggestions zsh-users/zsh-syntax-highlighting MichaelAquilina/zsh-you-should-use; do
    dest="${ZSH_DIR}/custom/plugins/${repo:t}"
    [ -d "$dest" ] || git clone --depth 1 "https://github.com/${repo}.git" "$dest"
done

# link zshrc; a regular file already there is kept as .zshrc.bak
[ -f "${HOME}/.zshrc" ] && [ ! -L "${HOME}/.zshrc" ] && mv "${HOME}/.zshrc" "${HOME}/.zshrc.bak"
ln -sf "${CWD}/other_config_files/.zshrc" "${HOME}/.zshrc"
