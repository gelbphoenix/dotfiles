### Aliases ###
# clear #
alias cls='clear'
alias acls='history -c; clear'

# list #
alias list='ls -lACF'

# home directory #
alias ~='cd $HOME'

# better system commands #
if [ "$(lsb_release -si)" = "Debian" ]; then
	if command -v nala >/dev/null; then
		alias apt='sudo nala'
	else
		alias apt='sudo apt'
		alias apt-update='apt update && apt upgrade'
	fi
elif [ "$(lsb_release -si)" = "Fedora" ]; then
	alias dnf='sudo dnf'
fi

alias mkdir='mkdir -pv'
alias rmdir='rm -rdv'
alias ping='ping -c 5'

if command -v rg >/dev/null; then
	alias grep='rg'
fi

if command -v pwgen >/dev/null; then
	alias pwgen_sec="pwgen -cnysB1 20"
fi

# confirmations #
alias mv='mv -i'
alias cp='cp -i'
alias rm='rm -I'

# script commands #
alias start_frontcam='/bin/sh ~/.local/bin/front_cam.sh'
alias start_backcam='/bin/sh ~/.local/bin/back_cam.sh'

### Functions ###
up () {
	local d=""
	local limit="$1"

	# Default to limit of 1
	if [ -z "$limit" ] || [ "$limit" -le 0 ]; then
		limit=1
	fi

	for ((i=1;i<=limit;i++)); do
		d="../$d"
	done

	# perform cd. Show error if cd fails
	if ! cd "$d"; then
		echo "Kann nicht $limit Verzeichnisse hochgehen.";
	fi
}

check_script() {
    local url="$1"

    if command -v vim >/dev/null; then
        vim <(curl -fsSL "$url")
    elif command -v nano >/dev/null; then
        nano <(curl -fsSL "$url")
    elif command -v less >/dev/null; then
        less <(curl -fsSL "$url")
    else
        echo "Cannot check script" >&2
        return 1
    fi
}


### Custom aliases ###
alias fj='fj --host git.gelbphoenix.de'
alias cb='fj --host codeberg.org'
alias neowofetch='fastfetch'
