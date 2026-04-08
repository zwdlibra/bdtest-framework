# __init__.tcl --
#
# Copyright (c) 1994-2025 Shanghai Baud Data Communication Co., Ltd.

if {[package vcompare $tcl_version 8.6] < 0} then {
    package require try
}
package require Expect
package require Itcl
package require logging

namespace eval ::bdtest::network_device {

    proc __import__ {} {
        set dir [file dirname [info script]]
        source [file join $dir Device.itcl]
        source [file join $dir Router.itcl]
        source [file join $dir Switch.itcl]
        source [file join $dir LinuxRouter.itcl]
        source [file join $dir LinuxSwitch.itcl]
        source [file join $dir VxWorksSwitch.itcl]

        rename __import__ {}
    }
    __import__

    variable ALLOWED_CLASS_NAMES {
        LinuxRouter
        LinuxSwitch
        VxWorksSwitch
    }

    variable logger [::logging::get_logger bdtest::network_device]

    proc connect {class_name config args} {
        variable ALLOWED_CLASS_NAMES

        if {$class_name ni $ALLOWED_CLASS_NAMES} then {
            return -code error "invalid class name \"$class_name\":\
                must be one of [join $ALLOWED_CLASS_NAMES ", "]"
        }

        set session [_create_session $config]

        set ns [uplevel 1 [list namespace current]]
        if {$ns eq "::"} then {
            set device [$class_name ::#auto $session]
        } else {
            set device [$class_name ${ns}::#auto $session]
        }

        try {
            $device configure {*}$args
            $device connect
        } on error {result options} {
            ::itcl::delete object $device
            return -options $options $result
        }

        return [namespace tail $device]
    }

    proc _create_session {config} {
        return $config
    }

    proc close_all {} {
        set devices [::itcl::find objects -isa Device]
        foreach device $devices {
            $device disconnect
        }
        ::itcl::delete object {*}$devices
    }
}

package provide bdtest::network_device 1.0
