import QtQuick
import qs.DCommon.Common
import qs.DCommon.Widgets

NumericText {
    id: root

    required property SettingsSliderControl slider
    property string minimumLabel: ""
    property string label: ""

    readonly property bool atMinimum: minimumLabel !== "" && slider.currentValue === slider.minimum

    opacity: enabled ? 1 : SettingsMetrics.disabledOpacity
    text: {
        if (atMinimum)
            return minimumLabel;
        if (label !== "")
            return label;
        return slider.valueText;
    }
    reserveText: slider.widestValueText
    width: Math.max(reservedWidth, Math.ceil(Fonts.textWidth(font, minimumLabel)), SettingsMetrics.isTahoe ? SettingsMetrics.inlineValueWidth : 0)
    horizontalAlignment: Text.AlignRight
    font.pixelSize: Style.fontSizeSmall
    color: SettingsMetrics.mutedTextColor
    Accessible.ignored: true
}
