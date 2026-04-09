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

    variable __name__       bdtest::network_device
    variable __version__    1.0
    variable __file__       [info script]
    variable __dir__        [file dirname $__file__]

    source [file join $__dir__ Device.itcl]
    source [file join $__dir__ Router.itcl]
    source [file join $__dir__ Switch.itcl]
    source [file join $__dir__ LinuxRouter.itcl]
    source [file join $__dir__ LinuxSwitch.itcl]
    source [file join $__dir__ VxWorksSwitch.itcl]

    variable ALLOWED_CLASS_NAMES {
        LinuxRouter
        LinuxSwitch
        VxWorksSwitch
    }

    variable logger [::logging::get_logger $__name__]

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

    package provide $__name__ $__version__
}
