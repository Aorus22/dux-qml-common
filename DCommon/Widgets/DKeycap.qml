import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design
import qs.DCommon.Widgets

Rectangle {
    id: root

    property alias text: label.text
    property alias reserveText: label.reserveText
    property alias textColor: label.color

    implicitWidth: Math.max(Math.ceil(label.reservedWidth) + Style.spacingS * 2, implicitHeight)
    implicitHeight: Math.round(label.font.pixelSize * 2)
    radius: DesignSystem.material ? Style.cornerRadiusS : (DesignSystem.paper ? 4 : (DesignSystem.adwaita ? 6 : Style.cornerRadiusXS))
    color: DesignSystem.material ? Style.chipSurfaceNested : DesignSystem.cardBg
    border.width: DesignSystem.material ? 0 : DesignSystem.borderWidth
    border.color: DesignSystem.paper ? DesignSystem.borderStrong : DesignSystem.borderColor

    NumericText {
        id: label
        anchors.fill: parent
        verticalAlignment: Text.AlignVCenter
        font.pixelSize: Style.fontSizeSmall
        font.weight: Style.fontWeightMedium
        color: Style.macTahoeActive ? Style.macGlassTextColor : Style.surfaceText
    }
}
