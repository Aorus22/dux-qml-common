pragma ComponentBehavior: Bound

import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design
import qs.DCommon.Widgets

StyledButton {
    id: root

    property string iconName: ""
    property bool submenu: false
    property bool danger: false
    property bool highlighted: false

    readonly property color contentColor: {
        if (!enabled)
            return Style.onSurface_38;
        return danger ? Style.error : Style.surfaceText;
    }
    readonly property color iconColor: {
        if (!enabled)
            return Style.onSurface_38;
        return danger ? Style.error : Style.surfaceVariantText;
    }

    width: parent?.width ?? 0
    implicitHeight: DesignSystem.tahoe ? 24 : (DesignSystem.material ? Style.menuRowHeight : DesignSystem.menuItemHeight)
    radius: DesignSystem.tahoe ? 6 : (DesignSystem.adwaita ? 7 : (DesignSystem.paper ? 4 : Style.cornerRadiusS))
    color: DesignSystem.tahoe && (root.hovered || root.highlighted) && root.enabled
        ? Style.withAlpha(Style.onSurface, DesignSystem.dark ? 0.13 : 0.08)
        : "transparent"

    StateLayer {
        control: root
        visible: !DesignSystem.tahoe
        disabled: !root.enabled
        hovered: root.hovered || root.highlighted
        stateColor: root.contentColor
    }

    FocusRing {
        visible: root.visualFocus
        anchors.margins: Style.focusRingWidth / 2
        radius: Math.max(0, root.radius - Style.focusRingWidth / 2)
    }

    readonly property real itemPadH: DesignSystem.tahoe ? 8 : Style.spacingM
    readonly property real itemSpacing: DesignSystem.tahoe ? 7 : Style.spacingM
    readonly property int itemIconSize: DesignSystem.tahoe ? 14 : Style.menuItemIconSize

    Row {
        anchors.fill: parent
        anchors.leftMargin: root.itemPadH
        anchors.rightMargin: root.itemPadH
        spacing: root.itemSpacing

        DIcon {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.iconName !== ""
            name: root.iconName
            size: root.itemIconSize
            color: root.iconColor
        }

        StyledText {
            anchors.verticalCenter: parent.verticalCenter
            width: parent.width - (root.iconName !== "" ? root.itemIconSize + parent.spacing : 0) - (root.submenu || root.checked ? root.itemIconSize + root.itemSpacing : 0)
            text: root.text
            color: root.contentColor
            font.pixelSize: DesignSystem.tahoe ? 12 : Style.fontSizeMedium
            horizontalAlignment: Text.AlignLeft
            wrapMode: Text.NoWrap
            elide: Text.ElideRight
        }
    }

    DIcon {
        anchors.right: parent.right
        anchors.rightMargin: root.itemPadH
        anchors.verticalCenter: parent.verticalCenter
        visible: root.submenu || root.checked
        name: root.submenu ? "chevron_right" : "check"
        size: root.itemIconSize
        color: root.submenu ? Style.surfaceVariantText : Style.primary
    }
}
