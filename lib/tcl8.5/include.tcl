# include.tcl --
#
# Copyright (c) 1994-2026 Shanghai Baud Data Communication Co., Ltd.

proc include {fileName} {
    set dir [file dirname [info script]]
    uplevel 1 [list source [file join $dir $fileName]]
}
