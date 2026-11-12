#!/bin/bash

echo "\.DS_Store" >> ~/.stow-global-ignore
# also needed in any .stow-local-ignore files, because that overrides the global...