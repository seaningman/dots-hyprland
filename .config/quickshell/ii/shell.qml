//@ pragma UseQApplication
//@ pragma Env QS_NO_RELOAD_POPUP=1
//@ pragma Env QT_QUICK_CONTROLS_STYLE=Basic
//@ pragma Env QT_QUICK_FLICKABLE_WHEEL_DECELERATION=10000

// Remove two slashes below and adjust the value to change the UI scale
////@ pragma Env QT_SCALE_FACTOR=1

import "modules/common"
import "services"
import "panelFamilies"

import QtQuick
import QtQuick.Window
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland

ShellRoot {
    id: root

    // Stuff for every panel family
    ReloadPopup {}

    Component.onCompleted: {
        MaterialThemeLoader.reapplyTheme()
        Hyprsunset.load()
        FirstRunExperience.load()
        ConflictKiller.load()
        Cliphist.refresh()
        Wallpapers.load()
        Updates.load()
    }


    // Reload once after a burst of opacity edits in the settings window.
    Connections {
        target: Config.options.appearance.transparency
        enabled: Config.ready
        function onKittyBlurChanged() {
            blurReload.restart()
        }
        function onKittyBlurSizeChanged() {
            if (Config.options.appearance.transparency.kittyBlur)
                blurReload.restart()
        }
        function onKittyOpacityChanged() {
            kittyReload.restart()
        }
    }
    Timer {
        id: blurReload
        interval: 300
        onTriggered: Quickshell.execDetached(["hyprctl", "reload"])
    }
    Timer {
        id: kittyReload
        interval: 200
        onTriggered: Quickshell.execDetached(["pkill", "-USR1", "-u", String(Quickshell.env("USER")), "-x", "kitty"])
    }

    LazyLoader {
        active: Config.ready
        component: IllogicalImpulseFamily {}
    }
}

