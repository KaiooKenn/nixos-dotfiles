import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Layouts

ShellRoot {
    id: root
    readonly property string bg: "#1d2021"
    readonly property string fg: "#ebdbb2"
    readonly property string lightPurple: "#d3869b"
    readonly property string darkPurple: "#b16286"

    PanelWindow {

        anchors {
            top: true
            right: true
            left: true
        }

        color: root.bg
        implicitHeight: 30
        RowLayout {
            anchors {
                fill: parent
                leftMargin: 10
                rightMargin: 10
            }

            Workspaces {}

            Item {
                Layout.fillWidth: true
            }

            Clock {}
        }
        FocusedApp {
            anchors.centerIn: parent
            width: Math.min(implicitWidth, parent.width * 0.4)
        }
    }
}
