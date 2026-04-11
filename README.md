# mrs_uav_usb_configurator

We have to copy:
```
mkdir -p ~/Library/LaunchAgents/
cp ~/git/mrs_uav_usb_configurator/com.ctu-mrs.usb-configurator.plist \   ~/Library/LaunchAgents/com.ctu-mrs.usb-configurator.plist
``` 
to 
```
~/Library/LaunchAgents/com.ctu-mrs.usb-configurator.plist
```

And then we can start the service with:
```
lauchctl bootstrap gui/$(id -u) ~/Library/LaunchAgents/com.ctu-mrs.usb-configurator.plist
```
