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

    readonly property color chipColor: Style.foregroundColor(Style.chipSurface, Style.isFloatingWindow(pair))

    signal backRequested
    signal forwardRequested

    spacing: FileBrowserMetrics.navPairGap
    LayoutMirroring.enabled: I18n.isRtl
    LayoutMirroring.childrenInherit: true

    ControlSegment {
        joinEnd: true
        grouped: pair.grouped
        fillColor: pair.chipColor
        enabled: pair.backEnabled
        iconName: pair.grouped ? (I18n.isRtl ? "chevron_right" : "chevron_left") : I18n.isRtl ? "arrow_forward" : "arrow_back"
        tooltipText: I18n.tr("Back", "tooltip on the button going to the previous location")
        onClicked: pair.backRequested()
    }

    ControlSegment {
        joinStart: true
        grouped: pair.grouped
        fillColor: pair.chipColor
        enabled: pair.forwardEnabled
        iconName: pair.grouped ? (I18n.isRtl ? "chevron_left" : "chevron_right") : I18n.isRtl ? "arrow_back" : "arrow_forward"
        tooltipText: I18n.tr("Forward", "tooltip on the button going to the next location")
        onClicked: pair.forwardRequested()
    }
}
