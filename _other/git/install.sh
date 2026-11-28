#!/bin/bash

# Source - https://stackoverflow.com/a/8597411
# Posted by Timmmm, modified by community. See post 'Timeline' for change history
# Retrieved 2026-11-28, License - CC BY-SA 4.0

if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        # Linux
		sudo apt install git-all

elif [[ "$OSTYPE" == "darwin"* ]]; then
        # Mac OSX
		# https://git-scm.com/install/mac
		brew install git
else
        # Unknown.
		echo "Unknown OS, for Windows use Install.cmd"
fi

