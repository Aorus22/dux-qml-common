import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

FocusScope {
    id: toggle

    LayoutMirroring.enabled: I18n.isRtl
    LayoutMirroring.childrenInherit: true

    property bool checked: false
    property bool toggling: false
    property string text: ""
    property string description: ""
    property color descriptionColor: Style.surfaceVariantText
    property bool hideText: false
    property string checkedIcon: "check"
    property string uncheckedIcon: Style.switchStateIcons ? "close" : ""
    readonly property bool macTahoeActive: DesignSystem.tahoe
    readonly property bool adwaitaActive: DesignSystem.adwaita
    readonly property bool paperActive: DesignSystem.paper
    readonly property bool macTahoeLight: DesignSystem.isLightMode
    readonly property color macTahoeOffTrack: DesignSystem.switchOffTrack
    readonly property color macTahoeBorder: DesignSystem.borderColor
    readonly property string thumbIcon: DesignSystem.material ? (checked ? checkedIcon : uncheckedIcon) : ""

    signal clicked
    signal toggled(bool checked)
    signal toggleCompleted(bool checked)

    readonly property bool showText: text && !hideText
    property bool _ready: false
    property bool _settling: false

    Component.onCompleted: {
        _ready = true;
        thumbSpring.snapTo(toggleTrack.thumbTarget);
        sizeSpring.snapTo(toggleTrack.thumbSize);
    }

    readonly property int trackWidth: DesignSystem.material ? Style.switchTrackWidth : DesignSystem.switchTrackWidth
    readonly property int trackHeight: DesignSystem.material ? Style.switchTrackHeight : DesignSystem.switchTrackHeight
    readonly property int insetCircle: Style.switchThumbSelected

    width: showText ? parent.width : trackWidth
    height: showText ? Math.max(trackHeight, (labelLoader.item?.implicitHeight ?? 0) + Style.spacingM * 2) : trackHeight
    activeFocusOnTab: enabled
    readonly property Item focusTarget: input
    readonly property var focusTargets: [input]

    StyledButton {
        id: input
        focus: true
        focusPolicy: Qt.ClickFocus
        Accessible.ignored: toggle.Accessible.ignored
        anchors.fill: parent
        enabled: toggle.enabled && !toggle.toggling
        checkable: true
        checked: toggle.checked
        Accessible.role: Accessible.CheckBox
        Accessible.name: toggle.Accessible.name || toggle.text
        Accessible.description: toggle.Accessible.description || toggle.description
        onClicked: toggle.handleClick()
    }

    function handleClick() {
        if (!enabled || toggling)
            return;
        clicked();
        toggled(!checked);
    }

    // Only a toggle that shows its own label needs the row state layer and the text
    Loader {
        id: labelLoader
        anchors.fill: parent
        active: toggle.showText
        sourceComponent: StyledRect {
            implicitHeight: textColumn.implicitHeight
            radius: Style.cornerRadiusM
            color: "transparent"

            StateLayer {
                control: input
                hovered: containsMouse || trackStateLayer.containsMouse
                disabled: !toggle.enabled || toggle.toggling
                stateColor: Style.primary
            }

            Column {
                id: textColumn
                anchors.left: parent.left
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.leftMargin: Style.spacingM
                anchors.rightMargin: toggle.trackWidth + Style.spacingM * 2
                spacing: Style.spacingXS

                StyledText {
                    text: toggle.text
                    font.pixelSize: Style.fontSizeMedium
                    font.weight: Style.fontWeightMedium
                    color: toggle.enabled ? Style.surfaceText : Style.onSurface_38
                    width: parent.width
                    wrapMode: Text.WordWrap
                    horizontalAlignment: Text.AlignLeft
                }

                StyledText {
                    text: toggle.description
                    font.pixelSize: Style.fontSizeSmall
                    color: toggle.enabled ? toggle.descriptionColor : Style.onSurface_38
                    wrapMode: Text.WordWrap
                    width: parent.width
                    visible: toggle.description.length > 0
                    horizontalAlignment: Text.AlignLeft
                }
            }
        }
    }

    StyledRect {
        id: toggleTrack

        readonly property bool pressed: input.pressed
        readonly property real customThumbWidth: DesignSystem.switchThumbWidth
        readonly property real customThumbHeight: trackHeight - DesignSystem.switchThumbInset * 2
        readonly property real macThumbSize: customThumbHeight
        readonly property real thumbSize: DesignSystem.material ? (pressed && Style.shapeMorph ? Style.switchThumbPressed : (toggle.checked || toggle.thumbIcon ? Style.switchThumbSelected : Style.switchThumbUnselected)) : customThumbHeight
        readonly property real edgeLeft: DesignSystem.material ? ((trackHeight - Style.switchThumbSelected) / 2) : DesignSystem.switchThumbInset
        readonly property real edgeRight: DesignSystem.material ? (width - Style.switchThumbSelected - edgeLeft) : (width - customThumbWidth - DesignSystem.switchThumbInset)
        readonly property real thumbTarget: toggle.checked ? edgeRight : edgeLeft

        width: trackWidth
        height: trackHeight
        anchors.right: parent.right
        anchors.rightMargin: showText ? Style.spacingM : 0
        anchors.verticalCenter: parent.verticalCenter
        radius: Style.fullRadius(width, height)

        color: {
            if (!toggle.enabled)
                return toggle.checked ? (DesignSystem.material ? Style.onSurface_12 : Style.withAlpha(Style.primary, 0.38)) : Style.withAlpha(Style.chipSurfaceNested, 0.12);
            if (!DesignSystem.material)
                return toggle.checked ? Style.primary : DesignSystem.switchOffTrack;
            return toggle.checked ? Style.primary : Style.chipSurfaceNested;
        }
        border.width: toggle.paperActive ? DesignSystem.switchOutlineWidth : (toggle.macTahoeActive ? 1 : (toggle.adwaitaActive ? 0 : (toggle.checked ? 0 : Style.switchOutlineWidth)))
        border.color: toggle.paperActive ? DesignSystem.borderStrong : (toggle.macTahoeActive ? (toggle.checked ? Style.withAlpha(Style.onSurface, 0.22) : toggle.macTahoeBorder) : (toggle.enabled ? Style.outline : Style.onSurface_12))
        opacity: toggle.toggling ? Style.pendingOpacity : 1

        Behavior on color {
            DColorAnim {
                duration: Style.expressiveDurations.expressiveEffects
                easing.bezierCurve: Style.expressiveCurves.expressiveEffects
            }
        }

        onThumbTargetChanged: {
            if (!toggle._ready)
                return;
            thumbSpring.retarget(thumbTarget);
            if (thumbSpring.running) {
                toggle._settling = true;
                return;
            }
            toggle.toggleCompleted(toggle.checked);
        }
        onWidthChanged: {
            if (!toggle._ready)
                return;
            thumbSpring.snapTo(thumbTarget);
        }

        SpringMotion {
            id: thumbSpring
            stiffness: Style.springPreset("fastSpatial").stiffness
            damping: Style.springPreset("fastSpatial").damping
            onRunningChanged: {
                if (running || !toggle._settling)
                    return;
                toggle._settling = false;
                toggle.toggleCompleted(toggle.checked);
            }
        }

        onThumbSizeChanged: {
            if (!toggle._ready)
                return;
            if (pressed) {
                sizeSpring.snapTo(thumbSize);
                return;
            }
            sizeSpring.retarget(thumbSize);
        }

        SpringMotion {
            id: sizeSpring
            stiffness: thumbSpring.stiffness
            damping: thumbSpring.damping
        }

        Rectangle {
            id: thumb

            readonly property real centerX: thumbSpring.value + (DesignSystem.material ? Style.switchThumbSelected : toggleTrack.customThumbWidth) / 2

            width: DesignSystem.tahoe ? toggleTrack.customThumbWidth : sizeSpring.value
            height: DesignSystem.tahoe ? toggleTrack.customThumbHeight : width
            radius: Style.fullRadius(width, height)
            x: input.mirrored ? toggleTrack.width - centerX - width / 2 : centerX - width / 2
            anchors.verticalCenter: parent.verticalCenter
            // Whole-pixel centering steps the thumb and its icon apart while the size springs
            anchors.alignWhenCentered: false

            color: {
                if (!toggle.enabled) {
                    if (!DesignSystem.material)
                        return Style.withAlpha(toggle.checked ? DesignSystem.switchThumbOn : DesignSystem.switchThumbOff, 0.38);
                    return toggle.checked ? Style.surface : Style.onSurface_38;
                }
                if (!DesignSystem.material)
                    return toggle.checked ? DesignSystem.switchThumbOn : DesignSystem.switchThumbOff;
                if (toggle.checked)
                    return toggleTrack.pressed ? Style.primaryContainer : Style.onPrimary;
                return toggleTrack.pressed ? Style.onSurfaceVariant : Style.outline;
            }

            DIcon {
                anchors.centerIn: parent
                anchors.alignWhenCentered: false
                anchors.verticalCenterOffset: emCenterShift()
                smoothTransform: true
                name: toggle.thumbIcon
                size: Style.iconSizeSmall
                visible: name !== ""
                color: {
                    if (!toggle.enabled)
                        return toggle.checked ? Style.onSurface_38 : Style.chipSurfaceNested;
                    return toggle.checked ? Style.onPrimaryContainer : Style.chipSurfaceNested;
                }
            }

            Behavior on color {
                DColorAnim {
                    duration: Style.expressiveDurations.expressiveEffects
                    easing.bezierCurve: Style.expressiveCurves.expressiveEffects
                }
            }
        }

        Rectangle {
            width: Style.iconButtonSize
            height: Style.iconButtonSize
            radius: Style.fullRadius(width, height)
            anchors.verticalCenter: parent.verticalCenter
            x: thumb.x + thumb.width / 2 - width / 2
            color: toggle.checked ? Style.primary : Style.onSurface
            opacity: (!toggle.enabled || toggle.macTahoeActive) ? 0 : (input.down ? Style.stateLayerPressed : (trackStateLayer.containsMouse ? Style.stateLayerHover : 0))

            Behavior on opacity {
                DAnim {
                    duration: Style.expressiveDurations.expressiveEffects
                    easing.bezierCurve: Style.expressiveCurves.expressiveEffects
                }
            }
        }

        StateLayer {
            id: trackStateLayer
            control: input
            disabled: !toggle.enabled || toggle.toggling
            stateColor: "transparent"
            enableRipple: false
        }

        FocusRing {
            visible: input.visualFocus
        }
    }
}
