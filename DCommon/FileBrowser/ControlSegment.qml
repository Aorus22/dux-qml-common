pragma ComponentBehavior: Bound

import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design
import qs.DCommon.Widgets

StyledButton {
    id: segment

    property bool joinStart: false
    property bool joinEnd: false
    // Bare icon inside a toolbar group that draws the frame
    property bool grouped: false
    property color fillColor: Style.foregroundColor(Style.chipSurface, Style.isFloatingWindow(segment))
    readonly property bool bare: grouped || (DesignSystem.tahoe && !DesignSystem.hasExplicitStyle)
    property string iconName: ""
    property color iconColor: Style.surfaceText
    property string tooltipText: ""
    property string tooltipSide: "bottom"

    readonly property real outerRadius: DesignSystem.tahoe ? (DesignSystem.hasExplicitStyle ? height / 2 : 7) : (DesignSystem.adwaita || DesignSystem.paper ? DesignSystem.controlRadius : Style.fullRadius(width, height))
    readonly property real innerRadius: DesignSystem.tahoe && !DesignSystem.hasExplicitStyle ? 7 : FileBrowserMetrics.navPairInnerRadius
    readonly property real startRadius: joinStart ? innerRadius : outerRadius
    readonly property real endRadius: joinEnd ? innerRadius : outerRadius

    focusPolicy: Qt.TabFocus
    width: grouped ? height : FileBrowserMetrics.navPairSegmentWidth
    height: FileBrowserMetrics.controlSize
    color: bare ? "transparent" : (!enabled ? Style.onSurface_12 : (DesignSystem.material ? fillColor : DesignSystem.controlFill))
    border.width: bare || DesignSystem.material ? 0 : (DesignSystem.paper ? DesignSystem.borderWidth : 1)
    border.color: DesignSystem.paper ? DesignSystem.borderStrong : DesignSystem.borderColor
    topLeftRadius: mirrored ? endRadius : startRadius
    bottomLeftRadius: mirrored ? endRadius : startRadius
    topRightRadius: mirrored ? startRadius : endRadius
    bottomRightRadius: mirrored ? startRadius : endRadius
    Accessible.name: tooltipText

    component Morph: Behavior {
        enabled: FileBrowserMetrics.animationsEnabled

        DAnim {
            duration: Style.expressiveDurations.expressiveEffects
            easing.bezierCurve: Style.expressiveCurves.expressiveEffects
        }
    }

    Morph on topLeftRadius {}
    Morph on bottomLeftRadius {}
    Morph on topRightRadius {}
    Morph on bottomRightRadius {}

    StateLayer {
        control: segment
        disabled: !segment.enabled
        stateColor: segment.iconColor
        tooltipText: segment.tooltipText
        tooltipSide: segment.tooltipSide
    }

    DIcon {
        anchors.centerIn: parent
        visible: segment.iconName !== ""
        name: segment.iconName
        size: Style.iconSizeMedium
        color: segment.enabled ? segment.iconColor : Style.onSurface_38
    }

    FocusRing {
        visible: segment.visualFocus
        radius: segment.outerRadius
    }
}
