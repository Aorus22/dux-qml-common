pragma ComponentBehavior: Bound

import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design
import qs.DCommon.Widgets

StyledButton {
    id: root

    property string iconName: ""
    property string appIcon: ""
    property bool submenu: false
    property bool danger: false
    property bool highlighted: false
    property string shortcutText: ""
    property string trailingIconName: ""
    // whether each edge ends the menu, ends a section or meets another row
    property int topEdge: DMenuRows.Inner
    property int bottomEdge: DMenuRows.Inner
    property real topRadius: rowContainer?.radiusFor(topEdge) ?? fallbackRadius
    property real bottomRadius: rowContainer?.radiusFor(bottomEdge) ?? fallbackRadius

    // The shell's Tahoe menus light the row up in the accent color; the apps keep a compact row with a faint pill
    property bool accentMenu: DesignSystem.tahoe && (Style.theme?.menuAccentHighlight ?? false)
    readonly property bool compact: DesignSystem.tahoe && !accentMenu
    readonly property bool lit: enabled && (hovered || highlighted)
    property real itemPadding: compact ? 8 : Style.spacingM
    property real itemSpacing: compact ? 7 : Style.spacingM
    property real itemIconSize: compact ? 14 : Style.menuItemIconSize
    property real itemFontSize: compact ? 12 : (DesignSystem.material ? Style.fontSizeMedium : Style.fontSizeSmall)
    readonly property real fallbackRadius: DesignSystem.tahoe ? 6 : (DesignSystem.adwaita ? 7 : (DesignSystem.paper ? 4 : Style.cornerRadiusS))

    readonly property bool hasLeadingIcon: appIcon !== "" || iconName !== ""
    readonly property bool hasTrailingIcon: trailingIconName !== "" || submenu || checked

    readonly property DMenuRows rowContainer: {
        for (let item = parent; item; item = item.parent) {
            if (item instanceof DMenuRows)
                return item;
        }
        return null;
    }

    readonly property color contentColor: {
        if (!enabled)
            return Style.onSurface_38;
        if (danger)
            return Style.error;
        return accentMenu && lit ? Style.onPrimary : Style.surfaceText;
    }
    readonly property color iconColor: {
        if (!enabled)
            return Style.onSurface_38;
        if (danger)
            return Style.error;
        return accentMenu && lit ? Style.onPrimary : Style.surfaceVariantText;
    }

    width: parent?.width ?? 0
    implicitWidth: Math.ceil(itemPadding * 2 + (hasLeadingIcon ? itemIconSize + itemSpacing : 0) + label.implicitWidth + (hasTrailingIcon ? itemIconSize + itemSpacing : 0) + (shortcutText !== "" ? hint.implicitWidth + itemSpacing : 0))
    implicitHeight: compact ? 24 : (DesignSystem.material ? Style.menuRowHeight : DesignSystem.menuItemHeight)
    topLeftRadius: topRadius
    topRightRadius: topRadius
    bottomLeftRadius: bottomRadius
    bottomRightRadius: bottomRadius
    color: {
        if (!DesignSystem.tahoe || !lit)
            return "transparent";
        if (!accentMenu)
            return Style.withAlpha(Style.onSurface, DesignSystem.dark ? 0.13 : 0.08);
        if (danger)
            return Style.withAlpha(Style.error, 0.12);
        return down ? Style.withAlpha(Style.primary, 0.85) : Style.primary;
    }

    onRowContainerChanged: rowContainer?.scheduleEdges()
    onVisibleChanged: rowContainer?.scheduleEdges()
    onImplicitWidthChanged: rowContainer?.scheduleEdges()

    StateLayer {
        visible: !DesignSystem.tahoe
        control: root
        disabled: !root.enabled
        hovered: root.hovered || root.highlighted
        stateColor: root.contentColor
    }

    FocusRing {
        visible: root.visualFocus
        anchors.margins: Style.focusRingWidth / 2
        topLeftRadius: Math.max(0, root.topRadius - Style.focusRingWidth / 2)
        topRightRadius: Math.max(0, root.topRadius - Style.focusRingWidth / 2)
        bottomLeftRadius: Math.max(0, root.bottomRadius - Style.focusRingWidth / 2)
        bottomRightRadius: Math.max(0, root.bottomRadius - Style.focusRingWidth / 2)
    }

    Row {
        anchors.fill: parent
        anchors.leftMargin: root.itemPadding
        anchors.rightMargin: root.itemPadding
        spacing: root.itemSpacing

        Loader {
            anchors.verticalCenter: parent.verticalCenter
            width: root.itemIconSize
            height: root.itemIconSize
            active: root.appIcon !== ""
            visible: active
            sourceComponent: AppIconRenderer {
                iconValue: root.appIcon
                iconSize: root.itemIconSize
                iconColor: root.iconColor
                fallbackText: root.text.charAt(0).toUpperCase()
            }
        }

        DIcon {
            anchors.verticalCenter: parent.verticalCenter
            visible: root.appIcon === "" && root.iconName !== ""
            name: root.iconName
            size: root.itemIconSize
            color: root.iconColor
        }

        StyledText {
            id: label

            anchors.verticalCenter: parent.verticalCenter
            width: parent.width - (root.hasLeadingIcon ? root.itemIconSize + parent.spacing : 0) - (root.hasTrailingIcon ? root.itemIconSize + root.itemSpacing : 0) - (hint.visible ? hint.implicitWidth + root.itemSpacing : 0)
            text: root.text
            color: root.contentColor
            font.pixelSize: root.itemFontSize
            font.weight: root.accentMenu && root.lit && !root.danger ? Font.DemiBold : Style.fontWeight
            horizontalAlignment: Text.AlignLeft
            wrapMode: Text.NoWrap
            elide: Text.ElideRight
        }
    }

    StyledText {
        id: hint

        anchors.right: parent.right
        anchors.rightMargin: root.itemPadding + (root.hasTrailingIcon ? root.itemIconSize + root.itemSpacing : 0)
        anchors.verticalCenter: parent.verticalCenter
        visible: root.shortcutText !== ""
        text: root.shortcutText
        color: root.iconColor
        font.pixelSize: Style.fontSizeSmall
        wrapMode: Text.NoWrap
    }

    DIcon {
        anchors.right: parent.right
        anchors.rightMargin: root.itemPadding
        anchors.verticalCenter: parent.verticalCenter
        visible: root.hasTrailingIcon
        name: root.trailingIconName || (root.submenu ? "chevron_right" : "check")
        size: root.itemIconSize
        color: root.submenu || root.trailingIconName !== "" ? root.iconColor : (root.accentMenu && root.lit ? Style.onPrimary : Style.primary)
    }
}
