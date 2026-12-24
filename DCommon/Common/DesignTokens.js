.pragma library

var styles = ["adwaita", "material", "tahoe", "paper"];

var metricsTable = {
    adwaita: {
        windowRadius: 15,
        dialogRadius: 15,
        cardRadius: 12,
        controlRadius: 9,
        fieldRadius: 9,
        searchRadius: 9,
        dropdownRadius: 9,
        popupRadius: 12,
        sidebarRadius: 0,
        navItemRadius: 9,
        tooltipRadius: 8,
        badgeRadius: 999,
        tabRadius: 9,
        chipRadius: 9,
        scrollbarRadius: 999,

        groupedListGap: 0,
        groupedListInnerRadius: 0,
        groupedListOuterRadius: 12,
        groupedListDivider: true,

        spacingXS: 4,
        spacingS: 8,
        spacingM: 12,
        spacingL: 18,
        spacingXL: 24,
        spacingXXL: 32,
        windowInset: 12,

        controlHeight: 34,
        buttonHeightXXS: 24,
        buttonHeightXS: 28,
        buttonHeightS: 34,
        buttonHeightM: 42,
        fieldHeight: 34,
        fieldHeightLarge: 38,
        listItemHeight: 48,
        listItemTwoLineHeight: 62,
        menuItemHeight: 36,

        sidebarWidth: 240,
        sidebarFloating: false,
        sidebarMargin: 0,
        headerHeight: 47,
        clampWidth: 860,

        windowButtonSize: 24,
        windowButtonSpacing: 10,
        windowControlsStyle: "adwaita",
        windowControlsSide: "right",

        navItemHeight: 38,
        navIconAccent: false,

        switchTrackWidth: 46,
        switchTrackHeight: 26,
        switchThumbInset: 3,
        switchThumbWidth: 20,
        switchOutlineWidth: 0,

        sliderTrackHeight: 6,
        sliderHandleWidth: 20,
        sliderHandleHeight: 20,

        borderWidth: 1,
        focusedBorderWidth: 2,
        dividerWidth: 1,
        scrollbarThickness: 6,

        pillControls: false,
        shapeMorph: false,
        enableRipples: false,
        glassEnabled: false,
        sketchEnabled: false,
        elevationEnabled: false,

        fontSizeDisplay: 24,
        fontSizeTitle: 17,
        fontSizeHeader: 14,
        fontSizeSubtitle: 15,
        fontSizeBody: 14,
        fontSizeSmall: 12,
        fontSizeCaption: 12,

        animShort: 130,
        animMedium: 180,
        animPage: 220,
        pressScale: 0.99,
        popupEnterScale: 0.95,
        bounceEnabled: false,

        stateLayerHover: 0.07,
        stateLayerFocus: 0.10,
        stateLayerPressed: 0.14,

        shadowOffsetX: 0,
        shadowOffsetY: 2,

        borderAlphaLight: 0.12,
        borderAlphaDark: 0.12,
        borderStrongAlphaLight: 0.20,
        borderStrongAlphaDark: 0.20,
        fillAlphaLight: 0.08,
        fillAlphaDark: 0.10,
        fillHoverAlphaLight: 0.12,
        fillHoverAlphaDark: 0.15,
        fillPressedAlphaLight: 0.18,
        fillPressedAlphaDark: 0.22
    },
    material: {
        windowRadius: 16,
        dialogRadius: 28,
        cardRadius: 12,
        controlRadius: 999,
        fieldRadius: 4,
        searchRadius: 999,
        dropdownRadius: 4,
        popupRadius: 16,
        sidebarRadius: 0,
        navItemRadius: 999,
        tooltipRadius: 4,
        badgeRadius: 999,
        tabRadius: 12,
        chipRadius: 8,
        scrollbarRadius: 999,

        groupedListGap: 2,
        groupedListInnerRadius: 4,
        groupedListOuterRadius: 16,
        groupedListDivider: false,

        spacingXS: 4,
        spacingS: 8,
        spacingM: 12,
        spacingL: 16,
        spacingXL: 24,
        spacingXXL: 32,
        windowInset: 12,

        controlHeight: 40,
        buttonHeightXXS: 28,
        buttonHeightXS: 32,
        buttonHeightS: 40,
        buttonHeightM: 56,
        fieldHeight: 42,
        fieldHeightLarge: 48,
        listItemHeight: 56,
        listItemTwoLineHeight: 72,
        menuItemHeight: 40,

        sidebarWidth: 240,
        sidebarFloating: false,
        sidebarMargin: 0,
        headerHeight: 56,
        clampWidth: 920,

        windowButtonSize: 32,
        windowButtonSpacing: 12,
        windowControlsStyle: "material",
        windowControlsSide: "right",

        navItemHeight: 44,
        navIconAccent: false,

        switchTrackWidth: 52,
        switchTrackHeight: 32,
        switchThumbInset: 4,
        switchThumbWidth: 24,
        switchOutlineWidth: 2,

        sliderTrackHeight: 16,
        sliderHandleWidth: 4,
        sliderHandleHeight: 44,

        borderWidth: 1,
        focusedBorderWidth: 2,
        dividerWidth: 1,
        scrollbarThickness: 6,

        pillControls: true,
        shapeMorph: true,
        enableRipples: true,
        glassEnabled: false,
        sketchEnabled: false,
        elevationEnabled: true,

        fontSizeDisplay: 28,
        fontSizeTitle: 16,
        fontSizeHeader: 16,
        fontSizeSubtitle: 15,
        fontSizeBody: 14,
        fontSizeSmall: 12,
        fontSizeCaption: 12,

        animShort: 150,
        animMedium: 250,
        animPage: 350,
        pressScale: 0.98,
        popupEnterScale: 0.92,
        bounceEnabled: true,

        stateLayerHover: 0.08,
        stateLayerFocus: 0.10,
        stateLayerPressed: 0.10,

        shadowOffsetX: 0,
        shadowOffsetY: 4,

        borderAlphaLight: 0.14,
        borderAlphaDark: 0.14,
        borderStrongAlphaLight: 0.24,
        borderStrongAlphaDark: 0.24,
        fillAlphaLight: 0.08,
        fillAlphaDark: 0.12,
        fillHoverAlphaLight: 0.12,
        fillHoverAlphaDark: 0.18,
        fillPressedAlphaLight: 0.16,
        fillPressedAlphaDark: 0.24
    },
    tahoe: {
        windowRadius: 26,
        dialogRadius: 28,
        cardRadius: 18,
        controlRadius: 999,
        fieldRadius: 999,
        searchRadius: 999,
        dropdownRadius: 999,
        popupRadius: 16,
        sidebarRadius: 18,
        navItemRadius: 11,
        tooltipRadius: 8,
        badgeRadius: 999,
        tabRadius: 999,
        chipRadius: 999,
        scrollbarRadius: 999,

        groupedListGap: 0,
        groupedListInnerRadius: 0,
        groupedListOuterRadius: 18,
        groupedListDivider: true,

        spacingXS: 4,
        spacingS: 8,
        spacingM: 12,
        spacingL: 18,
        spacingXL: 24,
        spacingXXL: 32,
        windowInset: 10,

        controlHeight: 32,
        buttonHeightXXS: 22,
        buttonHeightXS: 26,
        buttonHeightS: 32,
        buttonHeightM: 38,
        fieldHeight: 34,
        fieldHeightLarge: 38,
        listItemHeight: 38,
        listItemTwoLineHeight: 50,
        menuItemHeight: 28,

        sidebarWidth: 236,
        sidebarFloating: true,
        sidebarMargin: 8,
        headerHeight: 52,
        clampWidth: 1000,

        windowButtonSize: 14,
        windowButtonSpacing: 9,
        windowControlsStyle: "tahoe",
        windowControlsSide: "right",

        navItemHeight: 34,
        navIconAccent: true,

        switchTrackWidth: 50,
        switchTrackHeight: 24,
        switchThumbInset: 2,
        switchThumbWidth: 30,
        switchOutlineWidth: 1,

        sliderTrackHeight: 4,
        sliderHandleWidth: 16,
        sliderHandleHeight: 16,

        borderWidth: 1,
        focusedBorderWidth: 2,
        dividerWidth: 1,
        scrollbarThickness: 5,

        pillControls: true,
        shapeMorph: false,
        enableRipples: false,
        glassEnabled: true,
        sketchEnabled: false,
        elevationEnabled: true,

        fontSizeDisplay: 28,
        fontSizeTitle: 20,
        fontSizeHeader: 13,
        fontSizeSubtitle: 15,
        fontSizeBody: 13,
        fontSizeSmall: 11,
        fontSizeCaption: 11,

        animShort: 130,
        animMedium: 200,
        animPage: 220,
        pressScale: 0.99,
        popupEnterScale: 0.94,
        bounceEnabled: false,

        stateLayerHover: 0.06,
        stateLayerFocus: 0.08,
        stateLayerPressed: 0.11,

        shadowOffsetX: 0,
        shadowOffsetY: 6,

        borderAlphaLight: 0.11,
        borderAlphaDark: 0.17,
        borderStrongAlphaLight: 0.20,
        borderStrongAlphaDark: 0.28,
        fillAlphaLight: 0.06,
        fillAlphaDark: 0.10,
        fillHoverAlphaLight: 0.10,
        fillHoverAlphaDark: 0.16,
        fillPressedAlphaLight: 0.15,
        fillPressedAlphaDark: 0.22
    },
    paper: {
        windowRadius: 8,
        dialogRadius: 10,
        cardRadius: 8,
        controlRadius: 6,
        fieldRadius: 6,
        searchRadius: 6,
        dropdownRadius: 6,
        popupRadius: 8,
        sidebarRadius: 0,
        navItemRadius: 6,
        tooltipRadius: 4,
        badgeRadius: 4,
        tabRadius: 6,
        chipRadius: 6,
        scrollbarRadius: 2,

        groupedListGap: 0,
        groupedListInnerRadius: 0,
        groupedListOuterRadius: 8,
        groupedListDivider: true,

        spacingXS: 4,
        spacingS: 8,
        spacingM: 12,
        spacingL: 16,
        spacingXL: 24,
        spacingXXL: 32,
        windowInset: 12,

        controlHeight: 36,
        buttonHeightXXS: 24,
        buttonHeightXS: 28,
        buttonHeightS: 36,
        buttonHeightM: 44,
        fieldHeight: 36,
        fieldHeightLarge: 40,
        listItemHeight: 48,
        listItemTwoLineHeight: 64,
        menuItemHeight: 36,

        sidebarWidth: 238,
        sidebarFloating: false,
        sidebarMargin: 0,
        headerHeight: 48,
        clampWidth: 880,

        windowButtonSize: 28,
        windowButtonSpacing: 8,
        windowControlsStyle: "paper",
        windowControlsSide: "right",

        navItemHeight: 40,
        navIconAccent: false,

        switchTrackWidth: 48,
        switchTrackHeight: 26,
        switchThumbInset: 3,
        switchThumbWidth: 20,
        switchOutlineWidth: 1.5,

        sliderTrackHeight: 6,
        sliderHandleWidth: 18,
        sliderHandleHeight: 18,

        borderWidth: 1.5,
        focusedBorderWidth: 2,
        dividerWidth: 1,
        scrollbarThickness: 6,

        pillControls: false,
        shapeMorph: false,
        enableRipples: false,
        glassEnabled: false,
        sketchEnabled: true,
        elevationEnabled: false,

        fontSizeDisplay: 26,
        fontSizeTitle: 18,
        fontSizeHeader: 14,
        fontSizeSubtitle: 15,
        fontSizeBody: 14,
        fontSizeSmall: 12,
        fontSizeCaption: 12,

        animShort: 90,
        animMedium: 140,
        animPage: 180,
        pressScale: 0.97,
        popupEnterScale: 0.96,
        bounceEnabled: false,

        stateLayerHover: 0.08,
        stateLayerFocus: 0.12,
        stateLayerPressed: 0.16,

        shadowOffsetX: 2,
        shadowOffsetY: 2,

        borderAlphaLight: 0.34,
        borderAlphaDark: 0.38,
        borderStrongAlphaLight: 0.56,
        borderStrongAlphaDark: 0.58,
        fillAlphaLight: 0.05,
        fillAlphaDark: 0.08,
        fillHoverAlphaLight: 0.10,
        fillHoverAlphaDark: 0.14,
        fillPressedAlphaLight: 0.16,
        fillPressedAlphaDark: 0.20
    }
};

function isKnownStyle(value) {
    if (typeof value !== "string")
        return false;
    const s = value.trim().toLowerCase();
    return styles.indexOf(s) >= 0;
}

function normalizeStyle(designStyle, legacyPaper, legacyTahoe) {
    if (isKnownStyle(designStyle))
        return designStyle.trim().toLowerCase();
    if (legacyPaper)
        return "paper";
    if (legacyTahoe)
        return "tahoe";
    return "material";
}

function metrics(style) {
    const key = isKnownStyle(style) ? style.trim().toLowerCase() : "material";
    return metricsTable[key];
}

function radiusForControl(style, height, pill) {
    const m = metrics(style);
    if (pill === true || m.controlRadius >= 999)
        return Math.max(0, height / 2);
    return Math.max(0, Math.min(m.controlRadius, height / 2));
}

var curves = {
    adwaitaStandard: [0.25, 0.1, 0.25, 1, 1, 1],
    adwaitaEmphasized: [0.2, 0, 0, 1, 1, 1],
    materialStandard: [0.2, 0, 0, 1, 1, 1],
    materialEmphasized: [0.05, 0, 2 / 15, 0.06, 1 / 6, 0.4, 5 / 24, 0.82, 0.25, 1, 1, 1],
    tahoeStandard: [0.25, 0.1, 0.25, 1, 1, 1],
    tahoeEmphasized: [0.22, 1, 0.36, 1, 1, 1],
    paperStandard: [0.2, 0, 0.2, 1, 1, 1],
    paperEmphasized: [0.3, 0, 0.1, 1, 1, 1]
};

function standardCurve(style) {
    switch (normalizeStyle(style, false, false)) {
    case "adwaita":
        return curves.adwaitaStandard;
    case "tahoe":
        return curves.tahoeStandard;
    case "paper":
        return curves.paperStandard;
    default:
        return curves.materialStandard;
    }
}

function emphasizedCurve(style) {
    switch (normalizeStyle(style, false, false)) {
    case "adwaita":
        return curves.adwaitaEmphasized;
    case "tahoe":
        return curves.tahoeEmphasized;
    case "paper":
        return curves.paperEmphasized;
    default:
        return curves.materialEmphasized;
    }
}
