import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

Item {
    width: parent?.width ?? 0
    height: DesignSystem.tahoe ? 7 : FileBrowserMetrics.menuDividerHeight

    Rectangle {
        anchors.centerIn: parent
        width: parent.width - (DesignSystem.tahoe ? 12 : Style.spacingM * 2)
        height: Style.dividerWidth
        color: DesignSystem.tahoe ? Style.withAlpha(DesignSystem.textColor, DesignSystem.dark ? 0.12 : 0.10) : Style.outlineVariant
    }
}
