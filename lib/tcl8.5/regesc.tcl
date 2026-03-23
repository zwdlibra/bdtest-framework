# regesc.tcl --
#
# Copyright (c) 1994-2025 Shanghai Baud Data Communication Co., Ltd.

proc regesc {string} {
    return [regsub -all {[][\\$^.*+?(){}|]} $string {\\&}]
}
