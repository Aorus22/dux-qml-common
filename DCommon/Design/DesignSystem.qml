pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import qs.DCommon.Common
import "../Common/DesignTokens.js" as DesignTokens

Singleton {
    id: root

    // Follows the DCommon Style injection contract (DC.Style.theme = Theme).
    readonly property bool hasExplicitStyle: DesignTokens.isKnownStyle(Style.theme?.designStyle)
    readonly property string style: Style.designStyle
    readonly property bool adwaita: style === "adwaita"
    readonly property bool material: style === "material"
    readonly property bool tahoe: style === "tahoe"
    readonly property bool paper: style === "paper"

    readonly property bool isLightMode: Style.isLightMode
    readonly property bool dark: !isLightMode
    readonly property var m: DesignTokens.metrics(style)
    readonly property bool tahoeTinted: tahoe && (Style.settings?.macTahoeAppearance ?? "clear") === "tinted"
    readonly property bool tahoeSemantic: tahoe && (Style.settings?.macTahoeAccentStyle ?? "semantic") === "semantic"

    // Shape & radius
    readonly property real windowRadius: material ? Style.windowRadius : m.windowRadius
    readonly property real dialogRadius: material ? Style.cornerRadiusXL : m.dialogRadius
    readonly property real cardRadius: material ? Style.cornerRadiusM : m.cardRadius
    readonly property real controlRadius: m.controlRadius
    readonly property real fieldRadius: material ? Style.cornerRadiusXS : m.fieldRadius
    readonly property real searchRadius: material ? Style.cornerRadiusL : m.searchRadius
    readonly property real dropdownRadius: material ? Style.cornerRadiusXS : m.dropdownRadius
    readonly property real popupRadius: material ? Style.cornerRadiusL : m.popupRadius
    readonly property real sidebarRadius: m.sidebarRadius
    readonly property real navItemRadius: m.navItemRadius
    readonly property real tooltipRadius: material ? Style.cornerRadiusXS : m.tooltipRadius
    readonly property real badgeRadius: m.badgeRadius
    readonly property real tabRadius: material ? Style.cornerRadiusM : m.tabRadius
    readonly property real chipRadius: material ? Style.cornerRadiusS : m.chipRadius
    readonly property real scrollbarRadius: m.scrollbarRadius

    readonly property real groupedListGap: material ? Style.groupedListGap : m.groupedListGap
    readonly property real groupedListInnerRadius: material ? Style.groupedListInnerRadius : m.groupedListInnerRadius
    readonly property real groupedListOuterRadius: material ? Style.groupedListOuterRadius : m.groupedListOuterRadius
    readonly property bool groupedListDivider: m.groupedListDivider

    // Spacing & layout
    readonly property real spacingXS: m.spacingXS
    readonly property real spacingS: m.spacingS
    readonly property real spacingM: m.spacingM
    readonly property real spacingL: m.spacingL
    readonly property real spacingXL: m.spacingXL
    readonly property real spacingXXL: m.spacingXXL
    readonly property real windowInset: m.windowInset

    readonly property real controlHeight: m.controlHeight
    readonly property real buttonHeightXXS: m.buttonHeightXXS
    readonly property real buttonHeightXS: m.buttonHeightXS
    readonly property real buttonHeightS: m.buttonHeightS
    readonly property real buttonHeightM: m.buttonHeightM
    readonly property real fieldHeight: m.fieldHeight
    readonly property real fieldHeightLarge: m.fieldHeightLarge
    readonly property real listItemHeight: m.listItemHeight
    readonly property real listItemTwoLineHeight: m.listItemTwoLineHeight
    readonly property real menuItemHeight: m.menuItemHeight

    readonly property real sidebarWidth: m.sidebarWidth
    readonly property bool sidebarFloating: m.sidebarFloating
    readonly property real sidebarMargin: m.sidebarMargin
    readonly property real headerHeight: m.headerHeight
    readonly property real clampWidth: m.clampWidth

    readonly property real windowButtonSize: m.windowButtonSize
    readonly property real windowButtonSpacing: m.windowButtonSpacing
    readonly property string windowControlsStyle: m.windowControlsStyle
    readonly property string windowControlsSide: m.windowControlsSide

    readonly property real navItemHeight: m.navItemHeight
    readonly property bool navIconAccent: m.navIconAccent

    readonly property real switchTrackWidth: m.switchTrackWidth
    readonly property real switchTrackHeight: m.switchTrackHeight
    readonly property real switchThumbInset: m.switchThumbInset
    readonly property real switchThumbWidth: m.switchThumbWidth
    readonly property real switchOutlineWidth: m.switchOutlineWidth

    readonly property real sliderTrackHeight: m.sliderTrackHeight
    readonly property real sliderHandleWidth: m.sliderHandleWidth
    readonly property real sliderHandleHeight: m.sliderHandleHeight

    readonly property real borderWidth: material ? Style.layerOutlineWidth : m.borderWidth
    readonly property real focusedBorderWidth: m.focusedBorderWidth
    readonly property real dividerWidth: m.dividerWidth
    readonly property real scrollbarThickness: m.scrollbarThickness

    // Behavior flags
    readonly property bool pillControls: material ? Style.pillControls : m.pillControls
    readonly property bool shapeMorph: material ? Style.shapeMorph : m.shapeMorph
    readonly property bool enableRipples: material ? Style.enableRippleEffects : m.enableRipples
    readonly property bool glassEnabled: m.glassEnabled
    readonly property bool sketchEnabled: m.sketchEnabled
    readonly property bool elevationEnabled: material ? Style.elevationEnabled : m.elevationEnabled

    // Typography
    readonly property int titleAlignment: tahoe || paper ? Text.AlignLeft : Text.AlignHCenter
    readonly property int headerFontWeight: adwaita || paper ? Font.Bold : (tahoe ? Font.DemiBold : Style.fontWeightMedium)
    readonly property int controlFontWeight: adwaita || paper ? Font.Bold : (tahoe ? Font.DemiBold : Style.fontWeightMedium)
    readonly property int bodyFontWeight: Style.fontWeight

    readonly property real fontSizeDisplay: m.fontSizeDisplay
    readonly property real fontSizeTitle: m.fontSizeTitle
    readonly property real fontSizeHeader: m.fontSizeHeader
    readonly property real fontSizeSubtitle: m.fontSizeSubtitle
    readonly property real fontSizeBody: m.fontSizeBody
    readonly property real fontSizeSmall: m.fontSizeSmall
    readonly property real fontSizeCaption: m.fontSizeCaption

    // Motion
    readonly property bool motionEnabled: !Style.reduceMotion && Style.currentAnimationSpeed !== Style.AnimationSpeed.None
    readonly property int animShort: motionEnabled ? m.animShort : 0
    readonly property int animMedium: motionEnabled ? m.animMedium : 0
    readonly property int animPage: motionEnabled ? m.animPage : 0
    readonly property real pressScale: m.pressScale
    readonly property real popupEnterScale: m.popupEnterScale
    readonly property bool bounceEnabled: m.bounceEnabled
    readonly property int standardEasing: tahoe ? Easing.OutCubic : (paper ? Easing.OutQuad : Style.standardEasing)
    readonly property int emphasizedEasing: tahoe ? Easing.OutQuart : (paper ? Easing.OutCubic : Style.emphasizedEasing)
    readonly property var standardCurve: DesignTokens.standardCurve(style)
    readonly property var emphasizedCurve: DesignTokens.emphasizedCurve(style)

    // Surfaces & borders — derived strictly from existing Style color tokens
    readonly property color textColor: Style.onSurface
    readonly property color textMuted: Style.withAlpha(Style.onSurface, dark ? 0.64 : 0.66)
    readonly property color accentColor: Style.primary
    readonly property color onAccentColor: Style.onPrimary

    readonly property color windowBg: {
        if (tahoe)
            return dark ? Style.surface : Style.surfaceContainerLowest;
        if (adwaita)
            return Style.surfaceContainerLow;
        if (paper)
            return Style.surfaceContainerLow;
        return Style.surface;
    }
    readonly property color sidebarBg: {
        if (tahoe)
            return layer(dark ? 0.07 : 0.04);
        if (adwaita)
            return Style.surfaceContainerHigh;
        if (paper)
            return Style.surfaceContainer;
        return Style.surface;
    }
    readonly property color headerBg: {
        if (tahoe)
            return "transparent";
        if (adwaita)
            return Style.surfaceContainerLow;
        if (paper)
            return Style.surfaceContainer;
        return "transparent";
    }
    readonly property color cardBg: {
        if (tahoe)
            return layer(dark ? (tahoeTinted ? 0.11 : 0.07) : (tahoeTinted ? 0.08 : 0.045));
        if (adwaita)
            return dark ? layer(0.07) : Style.surfaceContainerLowest;
        if (paper)
            return Style.surfaceContainer;
        return Style.cardSurface;
    }
    readonly property color cardHover: Qt.tint(cardBg, Style.withAlpha(textColor, 0.05))
    readonly property color cardPressed: Qt.tint(cardBg, Style.withAlpha(textColor, 0.10))
    readonly property color popupBg: {
        if (tahoe)
            return dark ? Style.surfaceContainerHigh : Style.surfaceContainerLowest;
        if (adwaita)
            return dark ? Style.surfaceContainerHigh : Style.surfaceContainerLowest;
        if (paper)
            return Style.surfaceContainer;
        return Style.surfaceContainer;
    }
    readonly property color fieldBg: {
        if (tahoe)
            return Style.withAlpha(textColor, dark ? (tahoeTinted ? 0.14 : 0.10) : (tahoeTinted ? 0.09 : 0.06));
        if (adwaita)
            return Style.withAlpha(textColor, dark ? 0.10 : 0.08);
        if (paper)
            return Style.surfaceContainerLowest;
        return Style.chipSurface;
    }

    readonly property color controlFill: Style.withAlpha(textColor, (dark ? m.fillAlphaDark : m.fillAlphaLight) + (tahoeTinted ? 0.04 : 0))
    readonly property color controlFillHover: Style.withAlpha(textColor, (dark ? m.fillHoverAlphaDark : m.fillHoverAlphaLight) + (tahoeTinted ? 0.04 : 0))
    readonly property color controlFillPressed: Style.withAlpha(textColor, (dark ? m.fillPressedAlphaDark : m.fillPressedAlphaLight) + (tahoeTinted ? 0.04 : 0))
    readonly property color selectedFill: {
        if (tahoe)
            return dark ? Qt.rgba(1, 1, 1, tahoeTinted ? 0.24 : 0.18) : Qt.rgba(1, 1, 1, 0.90);
        if (adwaita)
            return controlFill;
        if (paper)
            return Style.withAlpha(Style.primary, dark ? 0.22 : 0.16);
        return Style.selectedContainer;
    }
    readonly property color hoverFill: Style.withAlpha(textColor, tahoe ? 0.04 : 0.07)
    readonly property color pressedFill: controlFillPressed
    readonly property color glassTint: dark ? Style.withAlpha(Style.surfaceContainerHighest, 0.62) : Style.withAlpha(Style.surfaceContainerLowest, 0.62)

    readonly property color borderColor: material ? Style.outlineMedium : Style.withAlpha(textColor, dark ? m.borderAlphaDark : m.borderAlphaLight)
    readonly property color borderStrong: material ? Style.outlineVariant : Style.withAlpha(textColor, dark ? m.borderStrongAlphaDark : m.borderStrongAlphaLight)
    readonly property color dividerColor: paper ? borderColor : Style.withAlpha(textColor, 0.10)
    readonly property color focusedBorderColor: Style.withAlpha(Style.primary, tahoe ? 0.55 : (adwaita ? 0.72 : 1.0))

    readonly property color shadowColor: paper ? Style.withAlpha(textColor, dark ? 0.28 : 0.22) : Qt.rgba(0, 0, 0, dark ? 0.36 : 0.16)
    readonly property real shadowOffsetX: m.shadowOffsetX
    readonly property real shadowOffsetY: m.shadowOffsetY

    readonly property color switchOffTrack: {
        if (tahoe)
            return Style.withAlpha(textColor, dark ? 0.16 : 0.14);
        if (adwaita)
            return controlFillHover;
        if (paper)
            return Style.surfaceContainerLowest;
        return Style.chipSurfaceNested;
    }
    readonly property color switchThumbOff: tahoe ? "#ffffff" : (paper ? textColor : (dark ? Style.withAlpha(textColor, 0.86) : "#ffffff"))
    readonly property color switchThumbOn: tahoe ? "#ffffff" : Style.onPrimary

    readonly property real stateLayerHover: m.stateLayerHover
    readonly property real stateLayerFocus: m.stateLayerFocus
    readonly property real stateLayerPressed: m.stateLayerPressed

    function layer(amount) {
        return Qt.tint(windowBg, Style.withAlpha(textColor, amount));
    }

    function controlRadiusFor(height, pill) {
        return DesignTokens.radiusForControl(style, height, pill);
    }

    function usesGlass() {
        return tahoe && glassEnabled;
    }
}
