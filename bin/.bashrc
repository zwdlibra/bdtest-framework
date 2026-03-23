export SPIRENT_TESTCENTER_DIR="$PROGRAMFILES\Spirent Communications\Spirent TestCenter 4.70\Spirent TestCenter Application"
export WIRESHARK_DIR="$PROGRAMFILES\Wireshark"

export ITCL_LIBRARY="$(cygpath -m "$TCLLIBPATH\itcl3.4")"
export TCLLIBPATH="{$(cygpath -m "$SPIRENT_TESTCENTER_DIR")} {$(cygpath -m "$TCLLIBPATH")} {$(cygpath -m "$TCLLIBPATH\tcl8.5")}"
export PATH="$(cygpath -u "$SPIRENT_TESTCENTER_DIR\Tcl\bin"):$(cygpath -u "$WIRESHARK_DIR"):$PATH"

tclsh() {
    if [[ $# -eq 0 ]]; then
        winpty tclsh85
    else
        winpty tclsh85 "$(cygpath -w "$1")" "${@:2}"
    fi
}

alias cls='printf "\033c"'
alias ping='winpty ping'
