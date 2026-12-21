import QtQuick
import qs.DCommon.Common
import "../Common/Contrast.js" as Contrast

StyledButton {
    id: root

    property string iconName: ""
    property int iconSize: Style.iconSizeMedium
    property color iconColor: Style.onSurfaceVariant
    property bool iconFilled: false
    property color backgroundColor: "transparent"
    property color stateColor: iconColor
    property color focusRingColor: backgroundColor.a === 0 || Contrast.ratio(Style.focusRingColor, backgroundColor) >= 3 ? Style.focusRingColor : iconColor
    property bool circular: true
    property int buttonSize: Style.buttonHeightXS
    property var tooltipText: null
    property string tooltipSide: "bottom"
    property int shapeDuration: Style.expressiveDurations.expressiveEffects
    property var shapeCurve: Style.expressiveCurves.standard
    property int stateDuration: Style.shorterDuration
    property var stateCurve: Style.expressiveCurves.standardDecel
    // [patch lokal] macos tahoe ui mode
    readonly property bool macTahoeActive: (Style.settings?.macTahoeUiEnabled ?? false) && !(Style.settings?.paperModeEnabled ?? false)
    readonly property bool macTahoeTinted: macTahoeActive && (Style.settings?.macTahoeAppearance ?? "clear") === "tinted"
    readonly property bool macTahoeLight: (Style.onSurface.r + Style.onSurface.g + Style.onSurface.b) < 1.5
    // [patch lokal] paper mode: torn-paper buttons
    readonly property bool paperActive: Style.settings?.paperModeEnabled ?? false

    signal entered
    signal exited

    function showTooltip() {
        stateLayer.showTooltip();
    }

    paperSuppressSurface: paperActive
    implicitWidth: buttonSize
    implicitHeight: buttonSize
    radius: macTahoeActive ? (Math.min(width, height) / 2) : (Style.buttonRadius(width, height, buttonSize, pressed, circular))
    color: enabled || backgroundColor.a === 0 ? backgroundColor : Style.onSurface_10
    Accessible.role: Accessible.Button
    Accessible.name: tooltipText || iconName

    Behavior on radius {
        enabled: !Style.reduceMotion && Style.currentAnimationSpeed !== Style.AnimationSpeed.None
        DAnim {
            duration: root.shapeDuration
            easing.bezierCurve: root.shapeCurve
        }
    }

    PaperCutout {
        z: -1
        anchors.fill: parent
        visible: root.paperActive
        circular: root.circular
        fillColor: root.color
        outlined: root.border.width > 0
        stateColor: root.stateColor
        stateAlpha: stateLayer.stateAlpha
        seed: (root.iconName?.length ?? 0) * 5 + 3
    }

    FocusRing {
        visible: root.visualFocus
        border.color: root.focusRingColor
        anchors.margins: Style.focusRingWidth / 2
        radius: Math.max(0, parent.radius - Style.focusRingWidth / 2)
    }

    DIcon {
        anchors.centerIn: parent
        name: root.iconName
        size: root.iconSize
        filled: root.iconFilled
        color: root.enabled ? root.iconColor : Style.onSurface_38
    }

    StateLayer {
        id: stateLayer
        paperMode: root.paperActive
        control: root
        disabled: !root.enabled
        stateColor: root.stateColor
        transitionDuration: root.stateDuration
        transitionCurve: root.stateCurve
        onEntered: root.entered()
        onExited: root.exited()
        tooltipText: root.tooltipText
        tooltipSide: root.tooltipSide
    }
}
