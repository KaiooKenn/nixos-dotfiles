import Quickshell
import QtQuick

Text {
    text: Qt.formatDateTime(clock.date, "hh:mm")
    color: root.fg

    font {
        family: "JetBrainsMono Nerd Font"
        letterSpacing: -1
        pixelSize: 18
        bold: true
    }

    SystemClock {
        id: clock
        precision: SystemClock.Minutes
    }
}
