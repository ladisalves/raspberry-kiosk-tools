# raspberry-kiosk-tools

This repository contains a collection of tools and scripts to help set up and manage a Raspberry Pi as a kiosk device. The tools are designed to simplify the process of configuring the Raspberry Pi to run a web browser in full-screen mode, making
it ideal for digital signage, information displays, or interactive kiosks.

## Features

### start-browser.sh

A script to launch a web browser in kiosk mode. Assume the kiosk has DHCP networking.
Somewhere in the same network is a web server hosting the web application to be displayed.
It takes the default gateway IP and modifies it to the web server IP 
by changing the last octet to 77 (as an example).

Usage:
 - Copy `start-browser.sh` to your Raspberry Pi. 
 - Make it executable: `chmod +x start-browser.sh`
 - Incorporate it into your autostart configuration to run on boot.
