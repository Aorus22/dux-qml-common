import QtQuick
import qs.DCommon.Common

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
    // [patch lokal] macos tahoe ui mode
    readonly property color macTahoeIconFill: macTahoeLight ? Qt.rgba(0, 0, 0, macTahoeTinted ? 0.095 : 0.055) : Qt.rgba(1, 1, 1, macTahoeTinted ? 0.145 : 0.095)
    readonly property color macTahoeIconBorder: macTahoeLight ? Qt.rgba(0, 0, 0, macTahoeTinted ? 0.14 : 0.10) : Qt.rgba(1, 1, 1, macTahoeTinted ? 0.22 : 0.16)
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
        if (!Style.shapeMorph)
            return round ? roundRadius : squareRadius;
        if (pressed)
            return Style.buttonRadius(width, height, buttonSize, true, false);
        return round !== (checkable && checked) ? roundRadius : squareRadius;
    }
    iconColor: macTahoeActive ? (checked ? "#ffffff" : (filled ? Style.onSurface : Style.onSurfaceVariant)) : (filled ? contentColor : Style.onSurfaceVariant)
    iconFilled: checkable && checked
    backgroundColor: !enabled && filled ? Style.onSurface_10 : (macTahoeActive ? (checked ? Qt.rgba(Style.primary.r, Style.primary.g, Style.primary.b, 0.85) : (filled ? macTahoeIconFill : "transparent")) : (filled ? containerColor : "transparent"))
    border.width: (macTahoeActive && !paperActive && filled) ? 1 : (variant === "outlined" && !checked ? Style.outlineWidth : 0)
    border.color: (macTahoeActive && !paperActive && filled) ? (checked ? Qt.rgba(1, 1, 1, 0.24) : macTahoeIconBorder) : (enabled ? Style.outlineVariant : Style.onSurface_12)
    Accessible.checkable: checkable
    Accessible.checked: checked
}
