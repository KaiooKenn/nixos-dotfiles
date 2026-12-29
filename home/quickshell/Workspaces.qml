import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

RowLayout {
    spacing: 8

    Repeater {
        model: 9

        Text {
            property bool isActive: Hyprland.focusedWorkspace?.id === (index + 1)
            property var ws: Hyprland.workspaces.values.find(w => w.id === index + 1)

            text: index + 1
            color: isActive ? root.darkPurple : (ws ? root.lightPurple : root.bg)
            font {
                family: "JetBrainsMono Nerd Font"
                pixelSize: isActive ? 18 : 16
                weight: isActive ? "600" : "400"
            }

            MouseArea {
                anchors.fill: parent
                onClicked: Hyprland.dispatch("hl.dsp.focus({ workspace = " + (index + 1) + "})")
            }
        }
    }
}
