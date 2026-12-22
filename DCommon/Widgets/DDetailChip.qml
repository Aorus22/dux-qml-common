import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

Rectangle {
    id: root

    property string label: ""
    property string value: ""

    implicitWidth: content.implicitWidth + Style.spacingM * 2
    implicitHeight: Style.buttonHeightXS
    radius: DesignSystem.material ? Style.cornerRadiusS : DesignSystem.chipRadius
    color: DesignSystem.material ? Style.floatingWindowFieldColor : DesignSystem.controlFill
    border.width: DesignSystem.material ? Style.outlineWidth : DesignSystem.borderWidth
    border.color: DesignSystem.material ? Style.floatingWindowFieldBorderColor : (DesignSystem.paper ? DesignSystem.borderStrong : DesignSystem.borderColor)
    Accessible.role: Accessible.StaticText
    Accessible.name: label + ": " + value

    Row {
        id: content
        anchors.centerIn: parent
        spacing: Style.spacingXS

        StyledText {
            text: root.label + ":"
            font.pixelSize: Style.fontSizeSmall
            color: Style.surfaceVariantText
            anchors.verticalCenter: parent.verticalCenter
        }

        StyledText {
            text: root.value
            font.pixelSize: Style.fontSizeSmall
            font.weight: Style.fontWeightMedium
            color: Style.surfaceText
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
