# lambda.tcl --
#
# Copyright (c) 1994-2025 Shanghai Baud Data Communication Co., Ltd.

proc lambda {arguments body {ns ""}} {
    if {$ns eq ""} then {
        set ns [uplevel 1 [list namespace current]]
    }
    return [list $arguments $body $ns]
}
