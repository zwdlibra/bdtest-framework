export SPIRENT_TESTCENTER_DIR="$PROGRAMFILES\Spirent Communications\Spirent TestCenter 4.70\Spirent TestCenter Application"
export WIRESHARK_DIR="$PROGRAMFILES\Wireshark"

export ITCL_LIBRARY="$(cygpath -m "$TCLLIBPATH\itcl3.4")"
export TCLLIBPATH="{$(cygpath -m "$SPIRENT_TESTCENTER_DIR")} {$(cygpath -m "$TCLLIBPATH")} {$(cygpath -m "$TCLLIBPATH\tcl8.5")}"
export PATH="$(cygpath -u "$SPIRENT_TESTCENTER_DIR\Tcl\bin"):$(cygpath -u "$WIRESHARK_DIR"):$PATH"

# Wrapper for tclsh85 in Cygwin/Mintty.
# Auto-converts Unix paths and conditionally applies winpty based on I/O stream states.
#
# [1] Interactive (stdin=TTY)         : tclsh
# [2] Piped/Redirect (stdin!=TTY)     : echo "..." | tclsh
# [3] Script to TTY (stdout=TTY)      : tclsh ./test.tcl
# [4] Script to Pipe (stdout!=TTY)    : tclsh ./test.tcl | grep PASS
tclsh() {
    if [[ $# -eq 0 ]]; then
        if [[ -t 0 ]]; then
            # [1]
            winpty tclsh85
        else
            # [2]
            tclsh85
        fi
    else
        set -- "$(cygpath -w "$1")" "${@:2}"
        if [[ -t 1 ]]; then
            # [3]
            winpty tclsh85 "$@"
        else
            # [4]
            tclsh85 "$@"
        fi
    fi
}

alias cls='printf "\033c"'
alias ping='winpty ping'
