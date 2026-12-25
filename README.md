# dotfiles

シンボリックリンク等の設定

```bash
ln -s ~/dotfiles/lazygit/config.yml ~/.config/lazygit/config.yml
ln -s ~/dotfiles/yazi/theme.toml ~/.config/yazi/theme.toml
ln -s ~/dotfiles/fastfetch/config.jsonc ~/.config/fastfetch/config.jsonc
ln -s ~/dotfiles/nvim ~/.config/nvim
ln -s ~/dotfiles/kitty ~/.config/kitty
ln -s ~/dotfiles/.bashrc ~/.bashrc
ln -s ~/dotfiles/.stylua.toml ~/.stylua.toml
sudo ln -s ~/dotfiles/keyd /etc/keyd
```

gitの設定

```bash
git config --global commit.template ~/dotfiles/.gitmessage.txt
```
