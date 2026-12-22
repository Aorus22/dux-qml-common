import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

DActionButton {
    id: root

    property string size: "s"
    property string widthMode: "default"
    property string variant: "standard"
    property bool round: true
    property color containerColor: variant === "filled" ? Style.primary : Style.secondaryContainer
    property color contentColor: variant === "filled" ? Style.onPrimary : Style.onSecondaryContainer

    readonly property bool medium: size === "m"
    readonly property bool filled: variant === "filled" || variant === "tonal" || (checkable && checked)
    readonly property real squareRadius: Style.buttonRadius(width, height, buttonSize, false, false)
    readonly property real roundRadius: Style.buttonRadius(width, height, buttonSize, false, true)
    readonly property color macTahoeIconFill: DesignSystem.controlFill
    readonly property color macTahoeIconBorder: DesignSystem.borderColor
    readonly property real horizontalInset: {
        switch (widthMode) {
        case "narrow":
            return medium ? 12 : 4;
        case "wide":
            return medium ? 24 : 14;
        }
        return medium ? 16 : 8;
    }

    buttonSize: medium ? Style.buttonHeightM : Style.buttonHeightS
    width: iconSize + horizontalInset * 2
    iconSize: Style.iconSize
    radius: {
        if (macTahoeActive)
            return Math.min(width, height) / 2;
        if (adwaitaActive)
            return round ? Math.min(width, height) / 2 : DesignSystem.controlRadius;
        if (paperActive)
            return DesignSystem.controlRadius;
        if (!Style.shapeMorph)
            return round ? roundRadius : squareRadius;
        if (pressed)
            return Style.buttonRadius(width, height, buttonSize, true, false);
        return round !== (checkable && checked) ? roundRadius : squareRadius;
    }
    iconColor: macTahoeActive ? (checked ? Style.onPrimary : (filled ? Style.onSurface : Style.onSurfaceVariant)) : (filled ? contentColor : Style.onSurfaceVariant)
    iconFilled: checkable && checked
    backgroundColor: !enabled && filled ? Style.onSurface_10 : (macTahoeActive ? (checked ? Style.withAlpha(Style.primary, 0.85) : (filled ? macTahoeIconFill : "transparent")) : (adwaitaActive && variant === "tonal" ? DesignSystem.controlFill : (filled ? containerColor : "transparent")))
    border.width: (macTahoeActive && !paperActive && filled) ? 1 : (variant === "outlined" && !checked ? (paperActive ? DesignSystem.borderWidth : Style.outlineWidth) : 0)
    border.color: (macTahoeActive && !paperActive && filled) ? (checked ? Style.withAlpha(Style.onSurface, 0.24) : macTahoeIconBorder) : (paperActive ? DesignSystem.borderStrong : (enabled ? Style.outlineVariant : Style.onSurface_12))
    Accessible.checkable: checkable
    Accessible.checked: checked
}
