package require bdtest::network_device
package require cmdline

set session [::cmdline::getoptions argv {
    {protocol.arg   telnet          "Connection protocol."}
    {host.arg       10.115.100.102  "Hostname/IP address of target device."}
    {port.arg       23              "The destination port used to connect to the target device."}
    {username.arg   admin           "Username to authenticate against target device if required."}
    {password.arg   admin           "Password to authenticate against target device if required."}
}]

set switch [::bdtest::network_device::connect LinuxSwitch $session]

puts stdout [$switch execute_command "show version"]

$switch close
