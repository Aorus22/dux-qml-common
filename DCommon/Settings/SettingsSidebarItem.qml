import QtQuick
import qs.DCommon.Common
import qs.DCommon.Widgets

Rectangle {
    id: root

    property string iconName: ""
    property string title: ""
    property string hint: ""
    property string accent: ""
    property bool active: false
    // The keyboard cursor of a search field that keeps the focus itself
    property bool highlighted: false
    property bool highlightRing: false
    property bool pointerFocused: false

    signal clicked(bool keyboard)

    readonly property bool hovered: mouseArea.containsMouse

    function focusFromPointer() {
        pointerFocused = true;
        forceActiveFocus(Qt.MouseFocusReason);
    }

    onActiveFocusChanged: {
        if (!activeFocus)
            pointerFocused = false;
    }

    activeFocusOnTab: enabled
    Accessible.role: Accessible.Button
    Accessible.name: title
    Accessible.description: hint
    Accessible.onPressAction: clicked(true)

    Keys.onPressed: event => {
        switch (event.key) {
        case Qt.Key_Space:
        case Qt.Key_Return:
        case Qt.Key_Enter:
            root.clicked(true);
            event.accepted = true;
            break;
        }
    }

    readonly property var accentPair: Style.accent(accent)
    readonly property color macBadgeColor: {
        const key = (accent || iconName || title || "").toLowerCase();
        const palette = [[["wifi", "network", "bluetooth", "display", "monitor", "blue", "globe", "language", "keyboard"], "#007AFF"], [["battery", "power", "bolt", "energy", "green"], "#34C759"], [["wallpaper", "image", "cyan", "teal", "secondary"], "#30B0C7"], [["notif", "bell", "orange", "warn", "sun"], "#FF9500"], [["sound", "audio", "volume", "media", "red", "security", "shield", "lock"], "#FF3B30"], [["wellbeing", "focus", "purple", "night", "moon", "time"], "#AF52DE"], [["appearance", "layer", "style", "dock", "dark", "dash"], Style.isLightMode ? "#1C1C1E" : "#3A3A3C"], [["pink", "tertiary", "heart"], "#FF2D55"], [["user", "account", "person"], "#5856D6"]];
        return palette.find(entry => entry[0].some(word => key.includes(word)))?.[1] ?? "#8E8E93";
    }
    readonly property color badgeColor: {
        if (SettingsMetrics.isTahoe)
            return macBadgeColor;
        return SettingsMetrics.navIconBadges ? accentPair?.container ?? Style.withAlpha(Style.primary, Style.tonalTintAlpha) : "transparent";
    }
    readonly property color glyphColor: {
        if (SettingsMetrics.isTahoe)
            return "#ffffff";
        if (!SettingsMetrics.isMaterial)
            return active && SettingsMetrics.isPaper ? Style.primary : SettingsMetrics.contentTextColor;
        if (SettingsMetrics.navIconBadges)
            return accentPair?.onContainer ?? Style.primary;
        return active ? Style.onSelectedContainer : Style.primary;
    }
    readonly property color titleColor: {
        if (!active)
            return SettingsMetrics.contentTextColor;
        if (SettingsMetrics.isTahoe)
            return Style.onPrimary;
        return SettingsMetrics.isMaterial ? Style.onSelectedContainer : SettingsMetrics.contentTextColor;
    }
    readonly property int titleWeight: {
        if (SettingsMetrics.isAdwaita || SettingsMetrics.isPaper)
            return active ? Font.Bold : Font.Normal;
        return SettingsMetrics.isTahoe && active ? Font.DemiBold : Style.fontWeightMedium;
    }
    readonly property real contentInset: SettingsMetrics.isMaterial ? Style.spacingL : (SettingsMetrics.isTahoe ? 10 : 12)
    property bool isFirstInGroup: true
    property bool isLastInGroup: true
    property real topRadius: !SettingsMetrics.isMaterial || (active && Style.shapeMorph) || isFirstInGroup ? SettingsMetrics.sidebarItemRadius : SettingsMetrics.groupInnerRadius
    property real bottomRadius: !SettingsMetrics.isMaterial || (active && Style.shapeMorph) || isLastInGroup ? SettingsMetrics.sidebarItemRadius : SettingsMetrics.groupInnerRadius

    Behavior on topRadius {
        NumberAnimation {
            duration: Style.expressiveDurations.expressiveFastSpatial
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Style.expressiveCurves.expressiveFastSpatial
        }
    }

    Behavior on bottomRadius {
        NumberAnimation {
            duration: Style.expressiveDurations.expressiveFastSpatial
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Style.expressiveCurves.expressiveFastSpatial
        }
    }

    width: parent?.width ?? 0
    height: SettingsMetrics.isMaterial ? Math.max(SettingsMetrics.navItemMinHeight, textColumn.implicitHeight + Style.spacingS * 2) : SettingsMetrics.navItemMinHeight
    topLeftRadius: topRadius
    topRightRadius: topRadius
    bottomLeftRadius: bottomRadius
    bottomRightRadius: bottomRadius
    color: {
        if (SettingsMetrics.isMaterial)
            return active ? Style.selectedContainer : SettingsMetrics.rowColor;
        if (!active)
            return "transparent";
        if (SettingsMetrics.isTahoe)
            return Style.primary;
        return SettingsMetrics.isPaper ? Style.withAlpha(Style.primary, 0.16) : SettingsMetrics.controlSurface;
    }
    border.width: SettingsMetrics.isMaterial ? SettingsMetrics.groupEdgeWidth : (SettingsMetrics.isPaper && active ? 1 : 0)
    border.color: SettingsMetrics.rowBorderColor

    // Tactile bookmark strip on the active Paper item
    Rectangle {
        visible: SettingsMetrics.isPaper && root.active
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.topMargin: 5
        anchors.bottomMargin: 5
        width: 3
        radius: 1.5
        color: Style.primary
    }

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Style.spacingL
        anchors.rightMargin: Style.spacingL
        height: Style.dividerWidth
        visible: SettingsMetrics.isMaterial && SettingsMetrics.continuousGroups && !root.isFirstInGroup && !root.active
        color: SettingsMetrics.groupDividerColor
    }

    Behavior on color {
        ColorAnimation {
            duration: SettingsMetrics.fadeDuration
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Style.expressiveCurves.expressiveEffects
        }
    }

    Rectangle {
        anchors.fill: parent
        topLeftRadius: root.topRadius
        topRightRadius: root.topRadius
        bottomLeftRadius: root.bottomRadius
        bottomRightRadius: root.bottomRadius
        color: Style.surfaceText
        opacity: mouseArea.pressed ? Style.stateLayerPressed : focusRing.visible || root.highlighted ? Style.stateLayerFocus : (mouseArea.containsMouse ? Style.stateLayerHover : 0)

        Behavior on opacity {
            NumberAnimation {
                duration: SettingsMetrics.fadeDuration
                easing.type: Easing.BezierSpline
                easing.bezierCurve: Style.expressiveCurves.expressiveEffects
            }
        }
    }

    DRipple {
        id: ripple
        visible: SettingsMetrics.isMaterial
        rippleColor: Style.surfaceText
        topLeftRadius: root.topRadius
        topRightRadius: root.topRadius
        bottomLeftRadius: root.bottomRadius
        bottomRightRadius: root.bottomRadius
    }

    Rectangle {
        id: iconCircle
        width: SettingsMetrics.navIconSize
        height: SettingsMetrics.navIconSize
        radius: SettingsMetrics.isTahoe ? 6 : (SettingsMetrics.isPaper ? 4 : Style.fullRadius(width, height))
        anchors.left: parent.left
        anchors.leftMargin: root.contentInset
        anchors.verticalCenter: parent.verticalCenter
        color: root.badgeColor

        Behavior on color {
            ColorAnimation {
                duration: SettingsMetrics.fadeDuration
                easing.type: Easing.BezierSpline
                easing.bezierCurve: Style.expressiveCurves.expressiveEffects
            }
        }

        DIcon {
            anchors.centerIn: parent
            name: root.iconName
            size: SettingsMetrics.isMaterial ? Style.iconSizeMedium : (SettingsMetrics.isTahoe ? 14 : 16)
            color: root.glyphColor
            filled: root.active || SettingsMetrics.isTahoe
        }
    }

    Column {
        id: textColumn
        anchors.left: iconCircle.right
        anchors.leftMargin: SettingsMetrics.isMaterial ? Style.spacingM : 10
        anchors.right: parent.right
        anchors.rightMargin: SettingsMetrics.isMaterial ? Style.spacingL : 10
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.spacingXXS

        StyledText {
            width: parent.width
            text: root.title
            font.pixelSize: Style.fontSizeMedium
            font.weight: root.titleWeight
            color: root.titleColor
            wrapMode: SettingsMetrics.isMaterial ? Text.WordWrap : Text.NoWrap
            elide: SettingsMetrics.isMaterial ? Text.ElideNone : Text.ElideRight
            horizontalAlignment: Text.AlignLeft
        }

        StyledText {
            width: parent.width
            text: root.hint
            font.pixelSize: Style.fontSizeSmall
            color: root.active ? Style.onSelectedContainer : Style.surfaceVariantText
            wrapMode: Text.WordWrap
            visible: SettingsMetrics.isMaterial && root.hint !== ""
            horizontalAlignment: Text.AlignLeft
        }
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onPressed: mouse => {
            root.focusFromPointer();
            ripple.trigger(mouse.x, mouse.y);
        }
        onClicked: root.clicked(false)
    }

    FocusRing {
        id: focusRing
        visible: (root.activeFocus && !root.pointerFocused) || (root.highlighted && root.highlightRing)
        anchors.margins: Style.focusRingWidth / 2
        topLeftRadius: Math.max(0, root.topRadius - Style.focusRingWidth / 2)
        topRightRadius: topLeftRadius
        bottomLeftRadius: Math.max(0, root.bottomRadius - Style.focusRingWidth / 2)
        bottomRightRadius: bottomLeftRadius
    }
}
