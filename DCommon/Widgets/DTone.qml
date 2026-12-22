import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

QtObject {
    id: root

    property string tone: ""
    property bool floatingWindow: false

    readonly property bool macTahoeActive: DesignSystem.tahoe
    readonly property bool macTahoeTinted: DesignSystem.tahoeTinted
    readonly property bool macTahoeSemantic: DesignSystem.tahoeSemantic
    readonly property bool macTahoeLight: DesignSystem.isLightMode
    readonly property color macTahoeSurface: DesignSystem.cardBg
    readonly property color macTahoeText: DesignSystem.textColor
    readonly property color macTahoeMuted: DesignSystem.textMuted
    readonly property color macTahoeChip: DesignSystem.controlFill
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
