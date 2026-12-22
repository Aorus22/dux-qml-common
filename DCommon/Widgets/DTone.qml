import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

QtObject {
    id: root

    property string tone: ""
    property bool floatingWindow: false

    readonly property bool tahoeNeutral: DesignSystem.tahoe && DesignSystem.tahoeSemantic
    readonly property bool tinted: !tahoeNeutral && (tone === "primary" || tone === "secondary" || tone === "tertiary")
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
        if (tahoeNeutral)
            return DesignSystem.textColor;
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
    readonly property color mutedColor: tahoeNeutral ? DesignSystem.textMuted : (tinted ? Style.withAlpha(contentColor, 0.72) : Style.onSurfaceVariant)
    readonly property color chipColor: tahoeNeutral ? DesignSystem.controlFill : (tinted ? Style.foregroundColor(Style.withAlpha(contentColor, Style.stateLayerFocus), floatingWindow) : Style.foregroundColor(Style.chipSurface, floatingWindow))
    readonly property color surfaceColor: tahoeNeutral ? DesignSystem.cardBg : Style.foregroundColor(containerColor, floatingWindow)

    readonly property list<QtObject> roleBindings: [
        Binding {
            target: root
            property: "onAccentColor"
            value: root.tinted ? root.containerColor : Style.onPrimary
        }
    ]
}
