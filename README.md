# mrs_uav_usb_configurator

We have to link the 
```
package/com.ctu-mrs.usb-configurator.plist
``` 
to 
```
~/Library/LaunchAgents/com.ctu-mrs.usb-configurator.plist
```

And then we can start the service with:
```
launchctl load ~/Library/LaunchAgents/com.ctu-mrs.usb-configurator.plist
```
