import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

QtObject {
    readonly property bool isAdwaita: DesignSystem.adwaita
    readonly property bool isMaterial: DesignSystem.material
    readonly property bool isTahoe: DesignSystem.tahoe
    readonly property bool isPaper: DesignSystem.paper

    readonly property bool paperShowTape: isPaper && (Style.settings?.paperShowTape ?? true)
    readonly property color paperLine: DesignSystem.dividerColor
    readonly property color paperBorder: DesignSystem.borderStrong

    readonly property real densityStepS: Style.densityLevel * Style.spacingXS
    readonly property real densityStepM: Style.densityLevel * Style.spacingS

    readonly property real contentMaxWidth: isMaterial ? 920 : DesignSystem.clampWidth
    // Comfortable page padding, for sizes that must not follow density
    readonly property real basePagePaddingV: isTahoe ? 16 : (isMaterial ? Style.spacingXL + Style.spacingS : DesignSystem.spacingL)
    readonly property real pagePaddingV: basePagePaddingV + densityStepM
    // Scroll containers clip at their bounds, so pages grow by this and inset their content to let focus rings bleed
    readonly property real focusGutter: Style.focusRingOffset + Style.focusRingWidth
    readonly property real cardGap: isMaterial ? Style.spacingL + densityStepS : (isTahoe ? 16 : (isAdwaita ? 20 : 18))

    readonly property real rowPaddingH: isMaterial ? Style.spacingL + Style.spacingXS + densityStepS : (isPaper ? 16 : 14)
    readonly property real rowPaddingV: isMaterial ? Style.spacingL + densityStepS : (isTahoe ? 8 : 10)
    readonly property real rowMinHeight: isMaterial ? Math.max(Style.listItemHeight + densityStepM, Style.buttonHeightS + Style.spacingXS) : DesignSystem.listItemHeight
    readonly property real rowMinHeightTwoLine: isMaterial ? Style.listItemTwoLineHeight + densityStepM : DesignSystem.listItemTwoLineHeight
    readonly property int rowTitleWeight: isTahoe ? Font.Medium : (isPaper ? Font.DemiBold : (isAdwaita ? Font.Normal : Style.fontWeightMedium))
    readonly property real rowContentSpacing: Style.spacingL
    readonly property real rowTextMinWidth: 140
    readonly property real sliderButtonBleed: (Style.iconButtonSize - Style.iconSizeMedium) / 2
    readonly property real inlineSliderMaxWidth: 300
    readonly property real inlineSliderRatio: 0.42
    readonly property real inlineValueWidth: 52
    readonly property real resetChipPaddingH: Style.spacingM
    readonly property real resetChipPaddingV: Style.spacingXS
    readonly property real heroLeadingSize: Style.avatarSize
    readonly property real buttonGroupCompactThreshold: 200
    readonly property real layoutTileMinWidth: 150
    readonly property real layoutPreviewRatio: 0.4
    readonly property real layoutPreviewSplit: 0.3

    readonly property real sectionLabelTopGap: isAdwaita ? 4 : Math.max(Style.spacingXS, Style.spacingS + densityStepS)
    readonly property real sectionLabelBottomGap: isMaterial ? Style.spacingM : (isTahoe ? 6 : 8)
    readonly property real sectionLabelLeftMargin: isTahoe ? 14 : (isMaterial ? Style.spacingS : 2)
    readonly property real sectionLabelSize: isTahoe ? 13 : (isAdwaita ? 15 : (isPaper ? 12 : Style.fontSizeMedium))
    readonly property int sectionLabelWeight: isMaterial ? Style.fontWeightMedium : Font.Bold
    readonly property color sectionLabelColor: isTahoe ? Style.macGlassTextColor : (isAdwaita ? DesignSystem.textColor : (isPaper ? DesignSystem.textMuted : Style.primary))
    readonly property bool sectionLabelUppercase: isPaper

    readonly property real sidebarWidth: isMaterial ? 336 : (isTahoe ? DesignSystem.sidebarWidth : (isAdwaita ? 248 : 256))
    readonly property real sidebarItemRadius: isMaterial ? Style.groupedListOuterRadius : DesignSystem.navItemRadius
    readonly property real sidebarItemSpacing: isMaterial ? groupGap : 2
    readonly property real paneMargin: isMaterial ? Style.windowInset : 0
    readonly property real navIconSize: isTahoe ? 22 : (isAdwaita ? 18 : (isPaper ? 20 : Style.avatarSize))
    readonly property bool navIconBadges: isMaterial && !Style.classicStyle
    readonly property real navItemMinHeight: isMaterial ? rowMinHeight : DesignSystem.navItemHeight
    readonly property real sidebarGroupGap: isTahoe ? 10 : Style.spacingM
    readonly property real searchBarGap: isTahoe ? 10 : (isAdwaita ? 8 : (isPaper ? 10 : Style.spacingM))

    readonly property real cardOuterRadius: isMaterial ? Style.groupedListOuterRadius : DesignSystem.groupedListOuterRadius
    readonly property bool continuousGroups: isMaterial ? Style.classicStyle : DesignSystem.groupedListDivider
    readonly property real groupGap: isMaterial ? (continuousGroups ? 0 : Style.groupedListGap) : DesignSystem.groupedListGap
    readonly property real groupInnerRadius: isMaterial ? (continuousGroups ? 0 : Style.groupedListInnerRadius) : DesignSystem.groupedListInnerRadius
    // Rows share one frame in a continuous group so Layer outline never doubles up between them
    readonly property real groupEdgeWidth: continuousGroups ? 0 : Style.layerOutlineWidth
    readonly property real groupFrameWidth: continuousGroups ? (isMaterial ? Style.layerOutlineWidth : DesignSystem.borderWidth) : 0
    readonly property color groupDividerColor: isMaterial ? Style.withAlpha(Style.outline, Style.sectionDividerOpacity) : (isTahoe ? Style.macGlassBorderColor : DesignSystem.dividerColor)
    readonly property real groupDividerInset: isTahoe || isPaper ? 14 : (isAdwaita ? 0 : rowPaddingH)

    readonly property real disabledOpacity: 0.38
    readonly property real highlightBlend: 0.2
    readonly property color rowColor: isMaterial ? Style.foregroundColor(Style.hostChipSurface, true) : (isTahoe ? Style.macGlassControlFill : DesignSystem.cardBg)
    readonly property color rowBorderColor: isMaterial ? Style.outlineMedium : (isTahoe ? Style.macGlassBorderColor : (isPaper ? DesignSystem.borderStrong : DesignSystem.borderColor))
    readonly property color controlSurface: isMaterial ? (Style.lightSurfaces ? Style.chipSurface : Style.chipSurfaceNested) : (isTahoe ? Style.macGlassControlFill : DesignSystem.controlFill)
    readonly property color controlColor: isMaterial ? Style.foregroundColor(controlSurface, true) : controlSurface
    readonly property color contentTextColor: isMaterial ? Style.surfaceText : (isTahoe ? Style.macGlassTextColor : DesignSystem.textColor)
    readonly property color mutedTextColor: isMaterial ? Style.surfaceVariantText : DesignSystem.textMuted
    readonly property color rowHighlightColor: Style.withAlpha(Style.primary, highlightBlend)
    readonly property color selectedRowColor: isMaterial ? Style.selectedContainer : (isTahoe ? Style.macGlassControlFillStrong : DesignSystem.selectedFill)
    readonly property color selectedContentColor: isMaterial ? Style.onSelectedContainer : contentTextColor
    readonly property color selectedMutedColor: isTahoe ? mutedTextColor : selectedContentColor

    readonly property int expandDuration: isMaterial ? Style.expressiveDurations.expressiveDefaultSpatial : DesignSystem.animMedium
    readonly property int fadeDuration: isMaterial ? Style.expressiveDurations.expressiveEffects : DesignSystem.animShort
}
