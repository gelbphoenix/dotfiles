### Aliases ###
# helper commands #
has_cmd() {
	command -v "$1" >/dev/null 2>&1
}

### clear ###
alias cls='clear'
alias acls='history -c; clear'

### list ###
alias list='ls -lACF'

### home directory ###
alias ~='cd $HOME'

### better system commands ###
if [ -r /etc/os-release ]; then
	. /etc/os-release
	if [[ $ID =~ ^(debian|ubuntu)$ ]]; then
		if has_cmd nala; then
			alias apt='sudo nala'
		else
			alias apt='sudo apt'
			alias apt-update='apt update && apt upgrade'
		fi
	elif [[ $ID == fedora ]]; then
		alias dnf='sudo dnf'
	fi
fi

alias mkdir='mkdir -pv'
alias rmdir='rm -rdv'
alias ping='ping -c 5'

if has_cmd rg; then
	alias grep='rg'
fi

if has_cmd pwgen; then
	alias pwgen_sec="pwgen -cnysB1 20"
fi

### confirmations ###
alias mv='mv -i'
alias cp='cp -i'
alias rm='rm -I'

### script commands ###
alias start_frontcam='/bin/sh ~/.local/bin/front_cam.sh'
alias start_backcam='/bin/sh ~/.local/bin/back_cam.sh'

### Functions ###
up () {
	local d=""
	local limit="$1"

	# Default to limit of 1
	if ! [[ $limit =~ ^[1-9][0-9]*$ ]]; then
		limit=1
	fi

	for ((i=1;i<=limit;i++)); do
		d="../$d"

		if [[ "$(realpath -m "$d" 2>/dev/null)" == "/" ]]; then
			break
		fi
	done

	# perform cd. Show error if cd fails
	if ! cd "$d"; then
		echo "Unable to go up $limit directories." >&2
	fi
}

check_script() {
    local url="$1"

    if has_cmd vim; then
        vim <(curl -fsSL "$url")
    elif has_cmd nano; then
        nano <(curl -fsSL "$url")
    elif has_cmd less; then
        less <(curl -fsSL "$url")
    else
        echo "Cannot check script" >&2
        return 1
    fi
}


### Custom aliases ###
alias fj='fj --host git.gelbphoenix.de'
alias neowofetch='fastfetch'

# Unset helper commands #
unset -f has_cmd
