# .dotfiles
Portable config

## Set up a new machine
```
stow */ -n -vv	# dry run
stow */ -vv
```

## Adding new stuff to stow
```
mv ~/.zshrc ~/.dotfiles/zsh/.zshrc
stow zsh

mv ~/.oh-my-zsh/custom/aliases.zsh ~/.dotfiles/oh-my-zsh/.oh-my-zsh/custom/aliases.zsh
stow oh-my-zsh

```

## Local and Global Ignore Lists
echo "\.DS_Store" >> ~/.stow-global-ignore
- .also needed in any .stow-local-ignore files, because that overrides the global..???
~/.stow-global-ignore (can I put this in stow as well?? => yes, done)
.stow-local-ignore => used for the `scripts` directory, exclude everything there

## Verify what is stowed
find ~ -maxdepth 3 -type l -ls | grep "dotfiles/"
