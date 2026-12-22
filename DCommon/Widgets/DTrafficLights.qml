pragma ComponentBehavior: Bound

import QtQuick
import qs.DCommon.Common

Row {
    id: root

    required property var controls
    readonly property bool windowActive: root.Window.active
    readonly property bool maximized: controls?.targetWindow?.maximized ?? false

    signal closeRequested

    component Dot: MouseArea {
        id: dot

        property color dotColor: "#ff5f57"
        property string glyph: ""
        signal triggered

        width: 26
        height: 32
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: triggered()
        Accessible.role: Accessible.Button
        Accessible.onPressAction: triggered()

        Rectangle {
            anchors.centerIn: parent
            width: 16
            height: width
            radius: width / 2
            color: root.windowActive || groupHover.hovered ? dot.dotColor : Style.withAlpha(Style.surfaceText, 0.24)
            opacity: dot.pressed ? 0.65 : 1
            border.width: Style.outlineWidth
            border.color: Qt.rgba(0, 0, 0, 0.14)

            DIcon {
                anchors.centerIn: parent
                visible: groupHover.hovered
                name: dot.glyph
                size: Math.round(parent.width * 0.7)
                color: Qt.rgba(0, 0, 0, 0.68)
            }
        }
    }

    HoverHandler {
        id: groupHover
    }

    Dot {
        objectName: "closeWindow"
        dotColor: "#ff5f57"
        glyph: "close"
        Accessible.name: I18n.tr("Close")
        onTriggered: root.closeRequested()
    }

    Dot {
        objectName: "minimizeWindow"
        visible: root.controls?.canMinimize ?? false
        dotColor: "#febc2e"
        glyph: "remove"
        Accessible.name: I18n.tr("Minimize")
        onTriggered: root.controls.tryMinimize()
    }

    Dot {
        objectName: "maximizeWindow"
        visible: root.controls?.canMaximize ?? false
        dotColor: "#28c840"
        glyph: root.maximized ? "fullscreen_exit" : "add"
        Accessible.name: root.maximized ? I18n.tr("Restore") : I18n.tr("Maximize")
        onTriggered: root.controls.tryToggleMaximize()
    }
}
