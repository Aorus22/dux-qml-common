import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

DTextField {
    fieldHeight: DesignSystem.material ? Style.fieldHeightLarge : DesignSystem.fieldHeightLarge
    cornerRadius: DesignSystem.tahoe ? fieldHeight / 2 : (DesignSystem.adwaita || DesignSystem.paper ? DesignSystem.searchRadius : (Style.pillControls ? Style.fullRadius(width, height) : Style.cornerRadiusL))
    normalBorderColor: DesignSystem.material ? Style.outlineVariant : (DesignSystem.paper ? DesignSystem.borderStrong : DesignSystem.borderColor)
    focusedBorderColor: DesignSystem.material ? (Style.focusRingWidth > 0 ? Style.focusRingColor : normalBorderColor) : DesignSystem.focusedBorderColor
    borderWidth: DesignSystem.paper ? DesignSystem.borderWidth : (DesignSystem.adwaita ? 0 : Style.outlineWidth)
    focusedBorderWidth: Math.max(borderWidth, DesignSystem.focusedBorderWidth)
    placeholderColor: Style.surfaceTextSecondary
    leftIconName: "search"
    hidePlaceholderOnFocus: false
    showClearButton: true
}
