# moved from .zshrc on 2022-11-23
alias dateUTC='date +"%Y-%m-%d %H:%M:%S"'
alias ytdl='yt-dlp --cookies ~/www.youtube.com_cookies.txt --remote-components ejs:github'
alias ytdls='yt-dlp --cookies ~/www.youtube.com_cookies.txt --remote-components ejs:github --sleep-requests 3 --sleep-interval 10'
alias ytdla='ytdl -f 251 --remote-components ejs:github'
alias gdlxid='gallery-dl --filesize-min 30K --directory $id "r:$x/$id" --filter "not re.search(r'\''(?i)webm'\'', extension) and not re.search(r'\''(?i)precomposed|md|xs|sm|xl'\'', filename) and not re.search(r'\''(?i)precomposed|md|xs|sm'\'', path)"'
alias 400_600_sips='for f in *; do sips -g pixelWidth -g pixelHeight "$f" 2>/dev/null | awk -v f="$f" '\''/pixelWidth/{w=$2} /pixelHeight/{h=$2} END{if (w <= 400 || h <= 600) print f}'\''; done'
alias 400_600_identify='identify -format "%w %h %i\n" *.jpg *.avif 2>/dev/null | awk '\''$1 <= 400 || $2 <= 600 {print $3}'\'''
alias dups='ls * | awk -F"_" '\''{print $8 }'\'' | sort | uniq -d'
alias iapdf='ia download --glob="*.pdf"'
alias brewfresh='brew update && brew outdated && brew upgrade && brew cleanup'
alias bi='brew install'
alias gitlog="git log --graph --all --pretty='format:%C(auto)%h %C(cyan)%ar %C(auto)%d %C(magenta)%an %C(auto)%s'"
alias francinette=/Users/orbanbalage/francinette/tester.sh
alias paco=/Users/orbanbalage/francinette/tester.sh
alias ccc='cc -Wall -Wextra -Werror'
