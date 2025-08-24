# raspberry-kiosk-tools

This repository contains a collection of steps, tools, and scripts to help set up and manage a Raspberry Pi as a kiosk device. The tools are designed to simplify the process of configuring the Raspberry Pi to run a web browser in full-screen mode, making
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

### SSH Server

    1. Enter sudo raspi-config in a terminal window.
    2. Select Interfacing Options.
    3. Navigate to and select SSH.
    4. Choose Yes.
    5. Select Ok.
    6. Choose Finish.
    7. Test it, `ssh username@localhost`


### Autostart Configuration

- install unclutter: `sudo apt install unclutter`

- modify file: /etc/xdg/labwc/autostart

```
/usr/bin/lwrespawn /usr/bin/pcmanfm --desktop --profile LXDE-pi &
/usr/bin/lwrespawn /usr/bin/chromium-browser --app="http://$(ip route | grep default | awk '{print $3}' | sed 's/\.[0-9]*$/.2/admin/projection.php')" --kiosk --start-fullscreen --start-maximized --fast --fast-start --no-sandbox --no-first-run --noerrdialogs --disable-translate --disable-notifications --disable-infobars --disable-pinch --disable-features=TranslateUI --disk-cache-dir=/dev/null --ozone-platform=wayland --enable-features=OverlayScrollbar --overscroll-history-navigation=0 &
/usr/bin/kanshi &
/usr/bin/unclutter -idle 0.1 -root&
/usr/bin/lxsession-xdg-autostart
```
