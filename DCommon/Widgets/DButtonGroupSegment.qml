import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

// One segment of a connected button row; children are its content, colored with contentColor.
StyledButton {
    id: root

    property bool first: false
    property bool last: false
    property real outerRadius: DesignSystem.tahoe ? height / 2 : (!DesignSystem.material ? DesignSystem.controlRadius : (Style.pillControls ? Style.fullRadius(height, height) : Style.cornerRadiusL))
    property real innerRadius: !DesignSystem.material ? 0 : (Style.pillControls ? Math.min(Style.innerRadius("s"), outerRadius) : outerRadius)
    property real pressedInnerRadius: !DesignSystem.material ? 0 : Math.min(Style.innerRadius("xs"), outerRadius)
    property bool animateShape: true
    property bool animateColor: true
    property color selectedColor: Style.buttonBg
    property color selectedContentColor: Style.buttonText
    property color unselectedColor: Style.foregroundColor(Style.secondaryContainer, !Style.isFloatingWindow(root))
    property color unselectedContentColor: Style.onSecondaryContainer
    property color focusRingColor: Style.focusRingColor
    property string tooltipText: ""

    readonly property real joinRadius: !DesignSystem.material || !Style.shapeMorph ? innerRadius : (pressed ? pressedInnerRadius : (checked ? outerRadius : innerRadius))
    readonly property real startRadius: first ? outerRadius : joinRadius
    readonly property real endRadius: last ? outerRadius : joinRadius
    readonly property color contentColor: {
        if (!enabled)
            return Style.onSurface_38;
        if (DesignSystem.tahoe)
            return checked ? DesignSystem.textColor : DesignSystem.textMuted;
        if (DesignSystem.adwaita)
            return Style.onSurface;
        if (DesignSystem.paper)
            return checked ? Style.onPrimary : Style.onSurface;
        return checked ? selectedContentColor : unselectedContentColor;
    }

    Accessible.role: Accessible.RadioButton
    Accessible.name: text
    checkable: true

    color: {
        if (!enabled)
            return Style.onSurface_10;
        if (DesignSystem.tahoe)
            return DesignSystem.controlFill;
        if (DesignSystem.adwaita)
            return checked ? DesignSystem.controlFillPressed : DesignSystem.controlFill;
        if (DesignSystem.paper)
            return checked ? Style.primary : DesignSystem.cardBg;
        return checked ? selectedColor : unselectedColor;
    }
    border.color: DesignSystem.paper ? DesignSystem.borderStrong : (DesignSystem.adwaita ? DesignSystem.borderColor : "transparent")
    border.width: DesignSystem.paper ? DesignSystem.borderWidth : (DesignSystem.adwaita ? 1 : 0)

    Rectangle {
        visible: DesignSystem.tahoe && root.checked
        anchors.fill: parent
        anchors.margins: 3
        radius: Math.max(0, root.outerRadius - 3)
        color: DesignSystem.selectedFill
        border.width: 1
        border.color: DesignSystem.borderStrong
    }

    topLeftRadius: mirrored ? endRadius : startRadius
    bottomLeftRadius: mirrored ? endRadius : startRadius
    topRightRadius: mirrored ? startRadius : endRadius
    bottomRightRadius: mirrored ? startRadius : endRadius

    Behavior on topLeftRadius {
        enabled: root.animateShape && !Style.reduceMotion
        DAnim {
            duration: Style.expressiveDurations.expressiveSlowEffects
            easing.bezierCurve: Style.expressiveCurves.expressiveSlowEffects
        }
    }

    Behavior on topRightRadius {
        enabled: root.animateShape && !Style.reduceMotion
        DAnim {
            duration: Style.expressiveDurations.expressiveSlowEffects
            easing.bezierCurve: Style.expressiveCurves.expressiveSlowEffects
        }
    }

    Behavior on bottomLeftRadius {
        enabled: root.animateShape && !Style.reduceMotion
        DAnim {
            duration: Style.expressiveDurations.expressiveSlowEffects
            easing.bezierCurve: Style.expressiveCurves.expressiveSlowEffects
        }
    }

    Behavior on bottomRightRadius {
        enabled: root.animateShape && !Style.reduceMotion
        DAnim {
            duration: Style.expressiveDurations.expressiveSlowEffects
            easing.bezierCurve: Style.expressiveCurves.expressiveSlowEffects
        }
    }

    Behavior on color {
        enabled: root.animateColor && !Style.reduceMotion
        DColorAnim {
            duration: Style.expressiveDurations.expressiveEffects
            easing.bezierCurve: Style.expressiveCurves.expressiveEffects
        }
    }

    StateLayer {
        control: root
        enabled: root.enabled
        disabled: !root.enabled
        stateColor: root.contentColor
        transitionDuration: Style.expressiveDurations.expressiveEffects
        transitionCurve: Style.expressiveCurves.expressiveEffects
        tooltipText: root.tooltipText
    }

    FocusRing {
        radius: Math.min(Style.fullRadius(width, height), root.outerRadius + Style.focusRingOffset)
        visible: root.visualFocus
        border.color: root.focusRingColor
    }
}
