import QtQuick
import qs.DCommon.Common

QtObject {
    id: root

    property string tone: ""
    property bool floatingWindow: false

    // [patch lokal] macos tahoe ui mode
    readonly property bool macTahoeActive: (Style.settings?.macTahoeUiEnabled ?? false) && !(Style.settings?.paperModeEnabled ?? false)
    readonly property bool macTahoeTinted: macTahoeActive && (Style.settings?.macTahoeAppearance ?? "clear") === "tinted"
    readonly property bool macTahoeSemantic: macTahoeActive && (Style.settings?.macTahoeAccentStyle ?? "semantic") === "semantic"
    readonly property bool macTahoeLight: (Style.onSurface.r + Style.onSurface.g + Style.onSurface.b) < 1.5
    readonly property color macTahoeSurface: macTahoeLight ? Qt.rgba(0, 0, 0, macTahoeTinted ? 0.08 : 0.045) : Qt.rgba(1, 1, 1, macTahoeTinted ? 0.12 : 0.07)
    readonly property color macTahoeText: macTahoeLight ? "#1d1d1f" : "#f5f5f7"
    readonly property color macTahoeMuted: macTahoeLight ? Qt.rgba(0, 0, 0, 0.62) : Qt.rgba(1, 1, 1, 0.68)
    readonly property color macTahoeChip: macTahoeLight ? Qt.rgba(0, 0, 0, 0.06) : Qt.rgba(1, 1, 1, 0.10)
    readonly property bool tinted: !(macTahoeActive && macTahoeSemantic) && (tone === "primary" || tone === "secondary" || tone === "tertiary")
    readonly property color containerColor: {
        switch (tone) {
        case "primary":
            return Style.primaryContainer;
        case "secondary":
            return Style.secondaryContainer;
        case "tertiary":
            return Style.tertiaryContainer;
        }
        return Style.cardSurface;
    }
    readonly property color contentColor: {
        if (macTahoeActive && macTahoeSemantic)
            return macTahoeText;
        switch (tone) {
        case "primary":
            return Style.onPrimaryContainer;
        case "secondary":
            return Style.onSecondaryContainer;
        case "tertiary":
            return Style.onTertiaryContainer;
        }
        return Style.surfaceText;
    }
    readonly property color accentColor: tinted ? contentColor : Style.primary
    property color onAccentColor
    readonly property color mutedColor: (macTahoeActive && macTahoeSemantic) ? macTahoeMuted : (tinted ? Style.withAlpha(contentColor, 0.72) : Style.onSurfaceVariant)
    readonly property color chipColor: (macTahoeActive && macTahoeSemantic) ? macTahoeChip : (tinted ? Style.foregroundColor(Style.withAlpha(contentColor, Style.stateLayerFocus), floatingWindow) : Style.foregroundColor(Style.chipSurface, floatingWindow))
    readonly property color surfaceColor: (macTahoeActive && macTahoeSemantic) ? macTahoeSurface : Style.foregroundColor(containerColor, floatingWindow)

    readonly property list<QtObject> roleBindings: [
        Binding {
            target: root
            property: "onAccentColor"
            value: root.tinted ? root.containerColor : Style.onPrimary
        }
    ]
}
