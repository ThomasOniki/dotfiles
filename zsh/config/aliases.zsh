alias c="clear; tmux clear-history"
alias d="trash"

gc() {
	local url="$1"
	shift
	rg "^[A-Za-z0-9-]+/[A-Za-z0-9-]+(.git)?$" >/dev/null <<<"$url" && url="https://github.com/$url"
	rg "^cb:[A-Za-z0-9-]+/[A-Za-z0-9-]+(.git)?$" >/dev/null <<<"$url" && url="https://codeberg.org/${url#cb:}"
	if [[ "$url" != https://* ]] && [[ "$url" != ssh://* ]] && [[ "$url" != file://* ]] && [[ "$url" != /* ]] && [[ "$url" != *:* ]]; then
		url="https://$url"
	fi
	[[ "$url" != *.git ]] && url="$url.git"
	git clone "$url" "$@"
}
gcs() {
	gc "$@" --depth=1
}
gcsr() {
	gc "$@" --depth=1 --recursive --shallow-submodules
}

gcp() {
	git clone --recursive --shallow-submodules "https://codeberg.org/ThomasOniki/$1.git" "$1"
	cd "$1"
	git remote set-url origin --push --add "git@codeberg.org:ThomasOniki/$1.git"
	git remote set-url origin --push --add "git@github.com:ThomasOniki/$1.git"
}

po() {
	local output
	output="$("$@")" && bat <<<"$output"
}

poe() {
	"$@" 2>&1 | bat
}

echroot() {
	local dirs=("home" "dev" "dev/pts" "proc" "sys")
	for dir in "${dirs[@]}"; do
		doas mount -o bind "/$dir" "/opt/gentoo/$dir"
	done
	doas chroot /opt/gentoo su - "$USER"
	sleep 0.1
	for ((i = ${#dirs[@]}; i > 0; i--)); do
		doas umount "/opt/gentoo/${dirs[i]}"
	done
}

alias ll="po lsd -lAh --color=always --icon=always"
alias l="lsd -A"

alias v="command nvim"
alias vimhost="v -c 'LiveShareHostStart'"

alias q="builtin exit"

alias withx="WAYLAND_DISPLAY= XDG_SESSION_TYPE=x11"

[[ -n "$NVIM" ]] && function man() {
	# used for completions
	if [[ "$*" = --- ]]; then
		command man ---
		return
	fi

	v --server "$NVIM" --remote-send "<cmd>hide Man $*<cr>"
}

h() {
	$@ --help | v +Man!
}

alias nts='tmux new -s "${PWD##*/}"'

alias fd='fd -E ".git" -E "z:" -E "/System/Volumes/Data"'

alias a='./a.out'

cc() {
	for arg in "$@"; do
		if [ "$arg" = "-c" ]; then
			local LDFLAGS=
		elif [ "$arg" = "--" ]; then
			break
		fi
	done
	sh -c "$CC $CPPFLAGS $CFLAGS $LDFLAGS \"\$@\"" arg0 "$@"
}
compdef '_dispatch "$CC" "${CC##*/}"' cc
cxx() { CC="$CXX" CFLAGS="$CXXFLAGS" cc "$@"; }
compdef '_dispatch "$CXX" "${CXX##*/}"' cxx

alias dis='po "$OBJDUMP" --disassemble --disassembler-color=on'
alias ctestat='ctest --output-on-failure --timeout=20s --test-dir'

alias cxxfilt="${CXXFILT:-c++filt}"
alias llfmt="${CLANG_FORMAT:-clang-format}"
alias lltidy="${CLANG_TIDY:-clang-tidy}"
alias llrtidy='${RUN_CLANG_TIDY:-run-clang-tidy} -clang-tidy-binary="${CLANG_TIDY:-clang-tidy}" -quiet'

samplegraph() {
	exe="$1"
	shift
	sample "${exe##*/}" -wait -f "$HOME/.cache/sample.out" -fullPaths 2>/dev/null &
	"$exe" "$@"
	wait
	stackcollapse-sample.awk <"$HOME/.cache/sample.out" | flamegraph.pl >"$HOME/.cache/flamegraph.svg"
	librewolf "$HOME/.cache/flamegraph.svg"
}

source "$XDG_CONFIG_HOME/zsh/profile/homebrew-toolchains.zsh"
