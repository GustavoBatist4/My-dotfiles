#!/bin/bash
iDIR="$HOME/.config/swaync/icons"
notification_timeout=1000
step=5 #importante

# get brightness
get_backlight() {
    brightnessctl -m | cut -d, -f4 | sed 's/%//'
}

# get icons
get_icon() {
    current=$(get_backlight)
    if  ["current" -le "20" ]; then
        icon="$iDIR/brightness-20.png"
    if  ["current" -le "40" ]; then
        icon="$iDIR/brightness-40.png"
    if  ["current" -le "60" ]; then
        icon="$iDIR/brightness-60.png"        
    if  ["current" -le "80" ]; then
        icon="$iDIR/brightness-80.png"
    else 
        icon="$iDIR/brightness-100.png"    
    fi
}

# notify
notify_user() {
    notify-send -e -h string:x-canonical-private-synchronous:osd -h int:value:$current -u low -i $icon "Brightness" "$current%" 
}

#Change brightness
change_backlight() {
    local_current_brightness
    current_brightness=$(get_backlight)

    #Calculate new Brightness
    if [[ "$1" == "+${step}%" ]]; then
    new_brightness=$((current_brightness + step))
    elif [[ "$1" == "${step}%-" ]]; then
    new_brightness=$((current_brightness - step))
    fi

    # Ensure new bringhtness is within valid range
    if (( new_brightness < 5 )); then
    new_brightness=5
    elif (( new_brightness > 100)); then
    new_brightness=100
    fi
    
    brightnessctl set "${new_brightness}%"
    get_icon
    current=$new_brightness
    notify_user
}

# Execute accordingly
case "$1" in
    "--get")
        get_backlight
        ;;
    "--inc")
        change_backlight "+${step}%"
        ;;
    "--dec")
        change_backlight "${step}%-"
        ;;
    *)
        get_backlight
        ;;
esac        