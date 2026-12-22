import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

Rectangle {
    id: root

    property alias text: label.text
    property alias textColor: label.color
    property real maximumWidth: Infinity
    property var tooltipText: null
    readonly property bool truncated: label.truncated

    implicitWidth: text ? Math.min(maximumWidth, Math.max(implicitHeight, Math.ceil(label.implicitWidth) + Style.spacingS * 2)) : implicitHeight
    implicitHeight: text ? Math.max(Style.spacingL + Style.spacingXS, Math.ceil(labelMetrics.tightBoundingRect.height) + Style.spacingXS * 2) : Style.spacingXS + Style.spacingXXS
    baselineOffset: label.y + label.baselineOffset
    radius: DesignSystem.paper ? DesignSystem.badgeRadius : height / 2
    color: DesignSystem.paper ? DesignSystem.cardBg : Style.primary
    border.width: DesignSystem.paper ? 1 : 0
    border.color: DesignSystem.paper ? DesignSystem.borderStrong : "transparent"
    Accessible.role: Accessible.StaticText
    Accessible.name: text

    StyledTextMetrics {
        id: labelMetrics
        font: label.font
        text: label.text
        renderType: label.renderType
    }

    StyledText {
        id: label
        anchors.horizontalCenter: parent.horizontalCenter
        y: Math.round((root.height - labelMetrics.tightBoundingRect.height) / 2 - baselineOffset - labelMetrics.tightBoundingRect.y)
        width: Math.min(implicitWidth, Math.max(0, root.maximumWidth - Style.spacingS * 2))
        font.pixelSize: DesignSystem.tahoe ? 10 : Style.fontSizeSmall
        font.weight: DesignSystem.tahoe || DesignSystem.adwaita || DesignSystem.paper ? Font.Bold : Style.fontWeightMedium
        color: DesignSystem.paper ? Style.onSurface : Style.onPrimary
        wrapMode: Text.NoWrap
        horizontalAlignment: Text.AlignHCenter
        verticalAlignment: Text.AlignTop
        visible: text !== ""
    }

    MouseArea {
        id: hoverArea
        anchors.fill: parent
        enabled: root.tooltipText !== null && root.tooltipText !== ""
        hoverEnabled: enabled
        acceptedButtons: Qt.NoButton
    }

    DTooltipHost {
        text: root.tooltipText
        target: root
        hoverArea: hoverArea
    }
}
