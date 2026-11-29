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
```diff
- echo "\.DS_Store" >> ~/.stow-global-ignore
```
(add the .DS_Store to any `.stow-local-ignore` files!)
(can I put this in stow as well?? => yes, done!)

<<<<<<< HEAD
.stow-local-ignore => used for the `_other` directory, exclude everything there
=======
`.stow-local-ignore` => used for the `_other` directory, exclude everything there
>>>>>>> 4ccb63c (use diff hack to highlight code in red instead of strikethrough)

## Verify what is stowed
`find ~ -maxdepth 3 -type l -ls | grep "dotfiles/"`
