import QtQuick
import QtQuick.Templates as T
import qs.DCommon.Common
import qs.DCommon.Design

T.Control {
    id: root

    property bool firstInGroup: true
    property bool lastInGroup: true
    readonly property color contentColor: enabled ? Style.onSurface : Style.onSurface_38
    readonly property color supportingContentColor: enabled ? Style.onSurfaceVariant : Style.onSurface_38

    implicitHeight: DesignSystem.material ? Style.listItemHeight : DesignSystem.listItemHeight
    focusPolicy: Qt.NoFocus
    hoverEnabled: false
    Accessible.role: Accessible.ListItem
    LayoutMirroring.enabled: I18n.isRtl
    LayoutMirroring.childrenInherit: true

    background: Rectangle {
        color: DesignSystem.material ? Style.foregroundColor(Style.cardSurface, Style.isFloatingWindow(root)) : DesignSystem.cardBg
        border.width: DesignSystem.material ? Style.layerOutlineWidth : (DesignSystem.paper ? DesignSystem.borderWidth : (root.firstInGroup ? DesignSystem.borderWidth : 0))
        border.color: DesignSystem.material ? Style.outlineMedium : DesignSystem.borderColor
        topLeftRadius: root.firstInGroup ? DesignSystem.groupedListOuterRadius : DesignSystem.groupedListInnerRadius
        topRightRadius: topLeftRadius
        bottomLeftRadius: root.lastInGroup ? DesignSystem.groupedListOuterRadius : DesignSystem.groupedListInnerRadius
        bottomRightRadius: bottomLeftRadius

        Rectangle {
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            height: DesignSystem.dividerWidth
            visible: DesignSystem.groupedListDivider && !root.lastInGroup
            color: DesignSystem.dividerColor
        }
    }
}
