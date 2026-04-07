# array_utils.tcl --
#
# Copyright (c) 1994-2025 Shanghai Baud Data Communication Co., Ltd.

namespace eval array_utils {

    proc filter {array_name args} {
        if {[llength $args] != 2} then {
            return -code error "wrong # args: should be\
                \"[lindex [info level 0] 0] array_name value_var filter_expression\""
        }
        lassign $args value_var filter_expression

        upvar 1 $array_name array $value_var value
        if {![array exists array]} then {
            return -code error "\"$array_name\" isn't an array"
        }

        set result [dict create]
        foreach {name value} [array get array] {
            if {[uplevel 1 [list expr $filter_expression]]} then {
                dict set result $name $value
            }
        }

        return $result
    }

    proc map {array_name args} {
        if {[llength $args] != 2} then {
            return -code error "wrong # args: should be\
                \"[lindex [info level 0] 0] array_name value_var script\""
        }
        lassign $args value_var script

        upvar 1 $array_name array $value_var value
        if {![array exists array]} then {
            return -code error "\"$array_name\" isn't an array"
        }

        set result [dict create]
        foreach {name value} [array get array] {
            dict set result $name [uplevel 1 $script]
        }

        return $result
    }

    proc merge {array_name args} {
        set result [dict create]
        foreach array_name [linsert $args 0 $array_name] {
            upvar 1 $array_name array
            if {![array exists array]} then {
                return -code error "\"$array_name\" isn't an array"
            }
            set result [dict merge $result [array get array]]
        }

        return $result
    }

    proc to_string {array_name args} {
        if {[llength $args] > 2} then {
            return -code error "wrong # args: should be\
                \"[lindex [info level 0] 0] array_name ?mode? ?pattern?\""
        }

        upvar 1 $array_name array
        if {![array exists array]} then {
            return -code error "\"$array_name\" isn't an array"
        }

        set maxl 0
        set names [lsort [array names array {*}$args]]
        foreach name $names {
            set l [string length $name]
            if {$l > $maxl} then {
                set maxl $l
            }
        }
        set maxl [expr {$maxl + [string length $array_name] + 2}]

        set result ""
        foreach name $names {
            append result [format "%-*s = %s\n" $maxl ${array_name}($name) $array($name)]
        }

        return [string range $result 0 end-1]
    }

    proc values {array_name args} {
        if {[llength $args] > 2} then {
            return -code error "wrong # args: should be\
                \"[lindex [info level 0] 0] array_name ?mode? ?pattern?\""
        } elseif {[llength $args] == 2} then {
            set mode [lindex $args 0]
            if {$mode ni {-exact -glob -regexp}} then {
                return -code error "bad option \"$mode\": must be -exact, -glob, or -regexp"
            }
            set pattern [lindex $args end]
        } else {
            set mode "-glob"
            set pattern [lindex $args end]
        }

        upvar 1 $array_name array
        if {![array exists array]} then {
            return -code error "\"$array_name\" isn't an array"
        }

        set result [list]
        foreach name [array names array] {
            if {($pattern eq "") || [switch -exact -- $mode {
                -exact  {string equal $pattern $array($name)}
                -glob   {string match $pattern $array($name)}
                -regexp {regexp $pattern $array($name)}
            }]} then {
                lappend result $array($name)
            }
        }

        return $result
    }

    proc walk {array_name args} {
        if {[llength $args] != 2} then {
            return -code error "wrong # args: should be\
                \"[lindex [info level 0] 0] array_name {name_var value_var} script\""
        }
        lassign $args vars script
        if {[llength $vars] != 2} then {
            return -code error "must have exactly two variable names"
        }
        lassign $vars name_var value_var

        upvar 1 $array_name array $name_var name $value_var value
        if {![array exists array]} then {
            return -code error "\"$array_name\" isn't an array"
        }

        foreach {name value} [array get array] {
            uplevel 1 $script
            if {[info exists value]} then {
                set array($name) $value
            } else {
                unset array($name)
            }
        }
    }

    namespace export *
    namespace ensemble create
}
