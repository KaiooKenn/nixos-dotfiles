import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts

Text {
    text: ToplevelManager.activeToplevel?.title ?? ""
    color: root.fg

    elide: Text.ElideRight
    horizontalAlignment: Text.AlignHCenter
    textFormat: Text.PlainText

    font {
        pixelSize: 16
        family: "JetBrainsMono Nerd Font"
        weight: Font.Light
    }
}
