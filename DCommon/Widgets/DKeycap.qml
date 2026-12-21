import QtQuick
import qs.DCommon.Common
import qs.DCommon.Widgets

Rectangle {
    id: root

    property alias text: label.text
    property alias reserveText: label.reserveText
    property alias textColor: label.color

    readonly property real bevelDepth: Style.outlineWidthFocused

    implicitWidth: Math.max(Math.ceil(label.reservedWidth) + Style.spacingS * 2, implicitHeight)
    implicitHeight: Math.round(label.font.pixelSize * 2)
    radius: Style.cornerRadiusXS
    color: Style.outlineVariant

    Rectangle {
        anchors.fill: parent
        anchors.bottomMargin: root.bevelDepth
        radius: root.radius
        color: Style.macTahoeActive ? Style.macGlassControlFill : Style.chipSurface
        border.width: Style.macTahoeActive ? 1 : Style.outlineWidth
        border.color: Style.macTahoeActive ? Style.macGlassBorderColor : Style.outlineVariant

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
