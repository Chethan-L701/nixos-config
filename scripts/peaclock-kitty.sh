if [ "$DESKTOP_SESSION" == "hyprland-uwsm" ]; then
    peaclock_id=$(hyprctl clients -j | jq '.[] | select(.class=="peaclock-widget") | .address' | sed "s/\"//g")

    if [ -n "$peaclock_id" ]; then
        current_workspace=$(hyprctl activeworkspace -j | jq '.id')
        peaclock_workspace=$(hyprctl clients -j | jq ".[] | select(.address==\"$peaclock_id\") | .workspace.id")

        if [ "$current_workspace" == "$peaclock_workspace" ]; then 
            hyprctl dispatch "hl.dsp.window.move({ workspace = 'special:clock', window = 'address:$peaclock_id'})"
        else
            hyprctl dispatch  'hl.dsp.workspace.toggle_special("clock")'
        fi
    else
        uwsm app -- kitty --app-id peaclock-widget peaclock &
        #peaclock_id=$(hyprctl clients -j | jq '.[] | select(.class=="peaclock-widget") | .address' | sed "s/\"//g")
        #hyprctl dispatch "hl.dsp.window.move({ workspace = 'special:clock', window = 'address:$peaclock_id'})"
    fi


elif [ "$DESKTOP_SESSION" == "niri" ]; then
    echo "Detected user desktop session niri."

    peaclock_id=$(niri msg -j windows | jq '.[] | select(.app_id=="peaclock") | .id' | sed "s/\"//g")
    if [ -n "$peaclock_id" ]; then
        echo "peaclock window is open"
        echo "closing the window"

        niri msg action close-window --id $peaclock_id

        if [ "$?" == 0 ]; then
            echo "successfully closed the peaclock window"
        else
            echo "Failed to close the peaclock window"
        fi
    else
        echo "peaclock window is not active"
        echo "launching a new peaclock window"
        niri msg action spawn -- kitty --app-id peaclock peaclock
    fi
fi
