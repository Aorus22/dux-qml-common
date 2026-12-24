pragma ComponentBehavior: Bound

import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design
import qs.DCommon.Widgets

Row {
    id: pair
    property bool grouped: false

    property bool backEnabled: false
    property bool forwardEnabled: false

    signal backRequested
    signal forwardRequested

    spacing: FileBrowserMetrics.navPairGap
    LayoutMirroring.enabled: I18n.isRtl
    LayoutMirroring.childrenInherit: true

    component Segment: StyledButton {
        id: segment

        focusPolicy: Qt.TabFocus
        required property bool leading
        property string iconName: ""
        property string tooltipText: ""
        readonly property real outerRadius: DesignSystem.tahoe ? (DesignSystem.hasExplicitStyle ? height / 2 : 7) : (DesignSystem.adwaita || DesignSystem.paper ? DesignSystem.controlRadius : Style.fullRadius(FileBrowserMetrics.navPairSegmentWidth, FileBrowserMetrics.controlSize))
        readonly property real startRadius: DesignSystem.tahoe && !DesignSystem.hasExplicitStyle ? 7 : (leading ? outerRadius : FileBrowserMetrics.navPairInnerRadius)
        readonly property real endRadius: DesignSystem.tahoe && !DesignSystem.hasExplicitStyle ? 7 : (leading ? FileBrowserMetrics.navPairInnerRadius : outerRadius)

        width: pair.grouped ? height : FileBrowserMetrics.navPairSegmentWidth
        height: FileBrowserMetrics.controlSize
        color: pair.grouped || DesignSystem.tahoe && !DesignSystem.hasExplicitStyle ? "transparent" : (DesignSystem.material ? (enabled ? Style.chipSurface : Style.onSurface_12) : (enabled ? DesignSystem.controlFill : Style.onSurface_12))
        border.width: pair.grouped || DesignSystem.material || (DesignSystem.tahoe && !DesignSystem.hasExplicitStyle) ? 0 : (DesignSystem.paper ? DesignSystem.borderWidth : 1)
        border.color: DesignSystem.paper ? DesignSystem.borderStrong : DesignSystem.borderColor
        topLeftRadius: mirrored ? endRadius : startRadius
        bottomLeftRadius: mirrored ? endRadius : startRadius
        topRightRadius: mirrored ? startRadius : endRadius
        bottomRightRadius: mirrored ? startRadius : endRadius
        Accessible.name: tooltipText

        StateLayer {
            control: segment
            disabled: !segment.enabled
            stateColor: Style.surfaceText
            tooltipText: segment.tooltipText
        }

        DIcon {
            anchors.centerIn: parent
            name: segment.iconName
            size: Style.iconSizeMedium
            color: segment.enabled ? Style.surfaceText : Style.onSurface_38
        }

        FocusRing {
            visible: segment.visualFocus
            radius: segment.outerRadius
        }
    }

    Segment {
        leading: true
        enabled: pair.backEnabled
        iconName: pair.grouped ? (I18n.isRtl ? "chevron_right" : "chevron_left") : I18n.isRtl ? "arrow_forward" : "arrow_back"
        tooltipText: I18n.tr("Back", "tooltip on the button going to the previous location")
        onClicked: pair.backRequested()
    }

    Segment {
        leading: false
        enabled: pair.forwardEnabled
        iconName: pair.grouped ? (I18n.isRtl ? "chevron_left" : "chevron_right") : I18n.isRtl ? "arrow_back" : "arrow_forward"
        tooltipText: I18n.tr("Forward", "tooltip on the button going to the next location")
        onClicked: pair.forwardRequested()
    }
}
