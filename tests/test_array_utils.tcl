package require tcltest
namespace import tcltest::*
configure -out stdout -verbose {pass error}

array set colors {r red g green b blue w white k black}

test filter-keeps-green {keeps green} -setup {
    array set result [array_utils filter colors value {$value ne "red" && $value ne "black"}]
} -body {
    info exists result(g)
} -cleanup {
    unset result
} -result 1

test filter-keeps-blue {keeps blue} -setup {
    array set result [array_utils filter colors value {$value ne "red" && $value ne "black"}]
} -body {
    info exists result(b)
} -cleanup {
    unset result
} -result 1

test filter-removes-red {removes red} -setup {
    array set result [array_utils filter colors value {$value ne "red" && $value ne "black"}]
} -body {
    info exists result(r)
} -cleanup {
    unset result
} -result 0

test filter-removes-black {removes black} -setup {
    array set result [array_utils filter colors value {$value ne "red" && $value ne "black"}]
} -body {
    info exists result(k)
} -cleanup {
    unset result
} -result 0

test filter-returns-3-items {returns 3 items} -setup {
    array set result [array_utils filter colors value {$value ne "red" && $value ne "black"}]
} -body {
    array size result
} -cleanup {
    unset result
} -result 3

test filter-empty-result {empty result} -setup {
    array set result [array_utils filter colors value {$value eq "nonexistent"}]
} -body {
    array size result
} -cleanup {
    unset result
} -result 0

test filter-unset-var-error {unset var error} -body {
    array_utils filter nonexistent value {1}
} -returnCodes error -match glob -result "*isn't an array*"


array set nums {a 1 b 2 c 3}

test map-doubles-a {doubles a} -setup {
    array set result [array_utils map nums value {expr {$value * 2}}]
} -body {
    set result(a)
} -cleanup {
    unset result
} -result 2

test map-doubles-b {doubles b} -setup {
    array set result [array_utils map nums value {expr {$value * 2}}]
} -body {
    set result(b)
} -cleanup {
    unset result
} -result 4

test map-doubles-c {doubles c} -setup {
    array set result [array_utils map nums value {expr {$value * 2}}]
} -body {
    set result(c)
} -cleanup {
    unset result
} -result 6


array set merge_a {x 1 y 2 z 3}
array set merge_b {y 99 w 100}
array set merge_c {y 42 z 7}

test merge-keeps-x {keeps x from a} -setup {
    array set result [array_utils merge merge_a merge_b]
} -body {
    set result(x)
} -cleanup {
    unset result
} -result 1

test merge-overwrites-y {overwrites y with b} -setup {
    array set result [array_utils merge merge_a merge_b]
} -body {
    set result(y)
} -cleanup {
    unset result
} -result 99

test merge-keeps-z {keeps z from a} -setup {
    array set result [array_utils merge merge_a merge_b]
} -body {
    set result(z)
} -cleanup {
    unset result
} -result 3

test merge-adds-w {adds w from b} -setup {
    array set result [array_utils merge merge_a merge_b]
} -body {
    info exists result(w)
} -cleanup {
    unset result
} -result 1

test merge-three-wins-y {three arrays last wins y} -setup {
    array set result [array_utils merge merge_a merge_b merge_c]
} -body {
    set result(y)
} -cleanup {
    unset result
} -result 42

test merge-three-overrides-z {three arrays c overrides z} -setup {
    array set result [array_utils merge merge_a merge_b merge_c]
} -body {
    set result(z)
} -cleanup {
    unset result
} -result 7


array set person {name Alice age 30 city Shanghai}

test to-string-has-name {has name field} -setup {
    set result [array_utils to_string person]
} -body {
    string match "*person(name)*" $result
} -cleanup {
    unset result
} -result 1

test to-string-has-age {has age field} -setup {
    set result [array_utils to_string person]
} -body {
    string match "*person(age)*" $result
} -cleanup {
    unset result
} -result 1

test to-string-has-alice {has value Alice} -setup {
    set result [array_utils to_string person]
} -body {
    string match "*Alice*" $result
} -cleanup {
    unset result
} -result 1


array set fruits {a apple b banana c cherry d date}

test values-glob-a {glob a*} -setup {
    set result [array_utils values fruits {a*}]
} -body {
    expr {[llength $result] == 1 && [lindex $result 0] eq "apple"}
} -cleanup {
    unset result
} -result 1

test values-regexp-c {regexp ^c} -setup {
    set result [array_utils values fruits -regexp {^c}]
} -body {
    expr {[llength $result] == 1 && [lindex $result 0] eq "cherry"}
} -cleanup {
    unset result
} -result 1

test values-exact-banana {exact banana} -setup {
    set result [array_utils values fruits -exact banana]
} -body {
    expr {[llength $result] == 1 && [lindex $result 0] eq "banana"}
} -cleanup {
    unset result
} -result 1


test walk-add-5-to-x {add 5 to x} -setup {
    array set result {x 10 y 20 z 30}
    array_utils walk result {name value} {
        set value [expr {$value + 5}]
    }
} -body {
    set result(x)
} -cleanup {
    unset result
} -result 15

test walk-add-5-to-y {add 5 to y} -setup {
    array set result {x 10 y 20 z 30}
    array_utils walk result {name value} {
        set value [expr {$value + 5}]
    }
} -body {
    set result(y)
} -cleanup {
    unset result
} -result 25

test walk-add-5-to-z {add 5 to z} -setup {
    array set result {x 10 y 20 z 30}
    array_utils walk result {name value} {
        set value [expr {$value + 5}]
    }
} -body {
    set result(z)
} -cleanup {
    unset result
} -result 35

test walk-deletes-b {deletes b} -setup {
    array set result {a 1 b 2 c 3}
    array_utils walk result {name value} {
        if {$name eq "b"} { unset value }
    }
} -body {
    info exists result(b)
} -cleanup {
    unset result
} -result 0

test walk-keeps-a {keeps a} -setup {
    array set result {a 1 b 2 c 3}
    array_utils walk result {name value} {
        if {$name eq "b"} { unset value }
    }
} -body {
    set result(a)
} -cleanup {
    unset result
} -result 1

test walk-keeps-c {keeps c} -setup {
    array set result {a 1 b 2 c 3}
    array_utils walk result {name value} {
        if {$name eq "b"} { unset value }
    }
} -body {
    set result(c)
} -cleanup {
    unset result
} -result 3

cleanupTests
