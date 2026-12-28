# Dotfiles

This repo contains my dotfile configuration

## Install

### macOS

```
git clone <this-repo>
cd <this-repo>
./install/bootstrap
```

### Linux (Debian/Ubuntu)

```
git clone <this-repo>
cd <this-repo>
./install/linux
```

Installs packages, mise, neovim, zsh and oh-my-zsh, links the configs that make
sense on a server, and makes zsh the login shell. Run it as your normal user; it
asks for sudo when needed. Existing files are left alone, and it is safe to
re-run. Use `--skip-system` to skip the steps that need sudo.
