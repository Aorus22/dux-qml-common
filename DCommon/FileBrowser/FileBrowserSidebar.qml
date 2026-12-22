pragma ComponentBehavior: Bound

import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design
import qs.DCommon.Widgets

DFlickable {
    id: sidebar

    property var places: []
    property string currentPath: ""

    readonly property var rows: places.concat([
        {
            "key": "root",
            "name": "/",
            "path": "/",
            "iconName": "drive-harddisk"
        }
    ])

    signal placeSelected(string path)

    function labelFor(place) {
        switch (place.key) {
        case "home":
            return I18n.tr("Home", "file browser quick access location");
        case "root":
            return I18n.tr("File System", "file browser sidebar entry for the root directory");
        default:
            return place.name;
        }
    }

    clip: true
    contentHeight: section.implicitHeight + FileBrowserMetrics.sidebarPadding * 2

    Rectangle {
        z: -1
        x: DesignSystem.sidebarMargin
        y: sidebar.contentY + DesignSystem.sidebarMargin
        width: Math.max(0, sidebar.width - DesignSystem.sidebarMargin * 2)
        height: Math.max(0, sidebar.height - DesignSystem.sidebarMargin * 2)
        visible: !DesignSystem.material
        radius: DesignSystem.sidebarRadius
        color: DesignSystem.sidebarBg
        border.width: DesignSystem.sidebarFloating || DesignSystem.paper ? DesignSystem.borderWidth : 0
        border.color: DesignSystem.borderColor
    }

    FilePlaceSection {
        id: section

        x: FileBrowserMetrics.sidebarPadding
        y: FileBrowserMetrics.sidebarPadding
        width: sidebar.width - FileBrowserMetrics.sidebarPadding * 2
        title: I18n.tr("Quick Access", "file browser sidebar section header")

        Repeater {
            model: sidebar.rows

            FilePlaceRow {
                required property var modelData

                label: sidebar.labelFor(modelData)
                iconName: modelData.iconName
                path: modelData.path
                selected: sidebar.currentPath === modelData.path
                onClicked: sidebar.placeSelected(modelData.path)
            }
        }
    }
}
