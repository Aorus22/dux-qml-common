import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design
import qs.DCommon.Widgets

Rectangle {
    id: root

    property alias text: label.text
    property alias reserveText: label.reserveText
    property alias textColor: label.color

    readonly property real bevelDepth: Style.outlineWidthFocused

    implicitWidth: Math.max(Math.ceil(label.reservedWidth) + Style.spacingS * 2, implicitHeight)
    implicitHeight: Math.round(label.font.pixelSize * 2)
    radius: DesignSystem.paper ? 4 : (DesignSystem.adwaita ? 6 : Style.cornerRadiusXS)
    color: DesignSystem.paper ? DesignSystem.borderStrong : Style.outlineVariant

    Rectangle {
        anchors.fill: parent
        anchors.bottomMargin: root.bevelDepth
        radius: root.radius
        color: DesignSystem.material ? Style.chipSurface : DesignSystem.cardBg
        border.width: DesignSystem.material ? Style.outlineWidth : DesignSystem.borderWidth
        border.color: DesignSystem.material ? Style.outlineVariant : (DesignSystem.paper ? DesignSystem.borderStrong : DesignSystem.borderColor)

        NumericText {
            id: label
            anchors.fill: parent
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: Style.fontSizeSmall
            font.weight: Style.fontWeightMedium
            color: Style.macTahoeActive ? Style.macGlassTextColor : Style.secondary
        }
    }
}
