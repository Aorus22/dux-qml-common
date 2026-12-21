import QtQuick
import QtQuick.Templates as T
import QtQuick.Shapes
import "../Common/TabNavigation.js" as TabNavigation
import qs.DCommon.Common

T.Control {
    id: tabBar

    property alias model: tabRepeater.model
    property int currentIndex: 0
    spacing: Style.spacingL
    property int tabHeight: Style.buttonHeightM
    property bool showIcons: true
    property bool showDivider: true
    property bool equalWidthTabs: true
    property bool enableArrowNavigation: true
    property bool cycleOnTab: false
    property Item nextFocusTarget: null
    property Item previousFocusTarget: null
    // [patch lokal] macos tahoe ui mode
    readonly property bool macTahoeActive: (Style.settings?.macTahoeUiEnabled ?? false) && !(Style.settings?.paperModeEnabled ?? false)
    readonly property bool macTahoeTinted: macTahoeActive && (Style.settings?.macTahoeAppearance ?? "clear") === "tinted"
    readonly property bool macTahoeLight: (Style.onSurface.r + Style.onSurface.g + Style.onSurface.b) < 1.5
    readonly property color macTahoeTrackFill: macTahoeLight ? Qt.rgba(0, 0, 0, macTahoeTinted ? 0.085 : 0.055) : Qt.rgba(1, 1, 1, macTahoeTinted ? 0.11 : 0.07)
    readonly property color macTahoeTrackBorder: macTahoeLight ? Qt.rgba(0, 0, 0, macTahoeTinted ? 0.12 : 0.09) : Qt.rgba(1, 1, 1, macTahoeTinted ? 0.20 : 0.14)
    readonly property color macTahoeActiveFill: macTahoeLight ? Qt.rgba(1, 1, 1, 0.90) : Qt.rgba(1, 1, 1, macTahoeTinted ? 0.24 : 0.18)
    readonly property color macTahoeActiveBorder: macTahoeLight ? Qt.rgba(0, 0, 0, 0.12) : Qt.rgba(1, 1, 1, 0.28)
    readonly property color macTahoeActiveText: macTahoeLight ? "#1d1d1f" : "#ffffff"
    readonly property color macTahoeInactiveText: macTahoeLight ? Qt.rgba(0, 0, 0, 0.68) : Qt.rgba(1, 1, 1, 0.72)

    signal tabClicked(int index)
    signal actionTriggered(int index)

    focus: false
    focusPolicy: Qt.TabFocus
    implicitHeight: Math.max(tabHeight, tabRow.implicitHeight + Style.tabIndicatorHeight)
    height: implicitHeight

    Keys.onPressed: event => {
        if (!enabled)
            return;
        switch (event.key) {
        case Qt.Key_Space:
        case Qt.Key_Return:
        case Qt.Key_Enter:
            if (!event.isAutoRepeat)
                tabRepeater.itemAt(currentIndex)?.click();
            event.accepted = true;
            return;
        }
        event.accepted = TabNavigation.handleKeyEvent(event, tabBar, tabRepeater, I18n.isRtl);
    }

    Rectangle {
        visible: tabBar.macTahoeActive && tabRepeater.count > 0
        anchors.fill: tabRow
        radius: Math.min(height / 2, 18)
        color: tabBar.macTahoeTrackFill
        border.width: 1
        border.color: tabBar.macTahoeTrackBorder
    }

    Row {
        id: tabRow
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.top: parent.top
        spacing: tabBar.spacing
        LayoutMirroring.enabled: false
        layoutDirection: I18n.isRtl ? Qt.RightToLeft : Qt.LeftToRight
        onLayoutDirectionChanged: indicatorUpdate.restart()

        Repeater {
            id: tabRepeater

            onItemAdded: indicatorUpdate.restart()
            onItemRemoved: indicatorUpdate.restart()

            StyledButton {
                id: tabItem
                focusPolicy: isAction ? Qt.TabFocus : Qt.NoFocus
                property bool isAction: modelData && modelData.isAction === true
                onIsActionChanged: indicatorUpdate.restart()
                property bool isActive: !isAction && tabBar.currentIndex === index
                property bool hasIcon: tabBar.showIcons && !!modelData?.icon?.length
                property bool hasText: !!modelData?.text?.length
                Accessible.role: isAction ? Accessible.Button : Accessible.PageTab
                Accessible.name: modelData?.text ?? ""
                Accessible.selected: isActive
                onClicked: {
                    if (!tabBar.enabled)
                        return;
                    if (isAction) {
                        tabBar.actionTriggered(index);
                        return;
                    }
                    tabBar.tabClicked(index);
                }
                readonly property real contentWidth: contentCol.implicitWidth
                radius: tabBar.macTahoeActive ? Math.min(height / 2, 16) : Style.cornerRadiusM

                width: tabBar.equalWidthTabs ? Math.max(0, tabBar.width - tabBar.spacing * Math.max(0, tabRepeater.count - 1)) / Math.max(1, tabRepeater.count) : Math.max(contentCol.implicitWidth + Style.spacingXL, Style.tabMinWidth)
                height: Math.max(tabBar.tabHeight - Style.tabIndicatorHeight, contentCol.implicitHeight + Style.spacingXS * 2)
                anchors.verticalCenter: tabRow.verticalCenter

                Rectangle {
                    visible: tabBar.macTahoeActive && tabItem.isActive
                    anchors.fill: parent
                    anchors.margins: 3
                    radius: Math.min(height / 2, 14)
                    color: tabBar.macTahoeActiveFill
                    border.width: 1
                    border.color: tabBar.macTahoeActiveBorder
                }

                Column {
                    id: contentCol
                    onImplicitWidthChanged: indicatorUpdate.restart()
                    anchors.centerIn: parent
                    spacing: Style.spacingXS

                    DIcon {
                        name: modelData.icon || ""
                        anchors.horizontalCenter: parent.horizontalCenter
                        size: Style.iconSize
                        color: tabBar.macTahoeActive ? (tabItem.isActive ? tabBar.macTahoeActiveText : tabBar.macTahoeInactiveText) : (tabItem.isActive ? Style.primary : Style.onSurfaceVariant)
                        filled: tabItem.isActive
                        visible: hasIcon

                        Behavior on color {
                            enabled: !Style.reduceMotion && Style.currentAnimationSpeed !== Style.AnimationSpeed.None
                            DColorAnim {
                                duration: Style.expressiveDurations.expressiveEffects
                                easing.bezierCurve: Style.expressiveCurves.expressiveEffects
                            }
                        }
                    }

                    StyledText {
                        text: modelData.text || ""
                        anchors.horizontalCenter: parent.horizontalCenter
                        font.pixelSize: Style.fontSizeMedium
                        color: tabBar.macTahoeActive ? (tabItem.isActive ? tabBar.macTahoeActiveText : tabBar.macTahoeInactiveText) : (tabItem.isActive ? Style.primary : Style.onSurfaceVariant)
                        font.weight: Style.fontWeightMedium
                        visible: hasText

                        Behavior on color {
                            enabled: !Style.reduceMotion && Style.currentAnimationSpeed !== Style.AnimationSpeed.None
                            DColorAnim {
                                duration: Style.expressiveDurations.expressiveEffects
                                easing.bezierCurve: Style.expressiveCurves.expressiveEffects
                            }
                        }
                    }
                }

                StateLayer {
                    control: tabItem
                    disabled: !tabBar.enabled
                    stateColor: Style.primary
                    transitionDuration: Style.expressiveDurations.expressiveEffects
                    transitionCurve: Style.expressiveCurves.expressiveEffects
                }

                FocusRing {
                    radius: Math.min(Style.fullRadius(width, height), Style.cornerRadiusM + Style.focusRingOffset)
                    visible: tabItem.visualFocus || (tabBar.visualFocus && tabItem.isActive)
                }
            }
        }
    }

    Rectangle {
        width: parent.width
        height: Style.dividerWidth
        anchors.bottom: parent.bottom
        color: Style.outlineVariant
        visible: tabBar.showDivider && !tabBar.macTahoeActive
    }

    Shape {
        id: indicator

        property bool animationEnabled: false
        property bool initialSetupComplete: false
        property bool movingRight: true
        property real leftX: 0
        property real rightX: 0
        readonly property real cornerRadius: Math.min(width / 2, height, Style.cornerRadiusS)

        anchors.bottom: parent.bottom
        height: Style.tabIndicatorHeight
        x: leftX
        width: Math.max(0, rightX - leftX)
        visible: false
        opacity: tabBar.macTahoeActive ? 0 : 1
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            strokeWidth: 0
            fillColor: Style.primary
            startX: 0
            startY: indicator.height

            PathLine {
                x: 0
                y: indicator.cornerRadius
            }
            PathArc {
                x: indicator.cornerRadius
                y: 0
                radiusX: indicator.cornerRadius
                radiusY: indicator.cornerRadius
            }
            PathLine {
                x: indicator.width - indicator.cornerRadius
                y: 0
            }
            PathArc {
                x: indicator.width
                y: indicator.cornerRadius
                radiusX: indicator.cornerRadius
                radiusY: indicator.cornerRadius
            }
            PathLine {
                x: indicator.width
                y: indicator.height
            }
            PathLine {
                x: 0
                y: indicator.height
            }
        }

        Behavior on leftX {
            enabled: indicator.animationEnabled && !Style.reduceMotion && Style.currentAnimationSpeed !== Style.AnimationSpeed.None
            DAnim {
                duration: indicator.movingRight ? Style.expressiveDurations.expressiveDefaultSpatial : Style.expressiveDurations.expressiveFastSpatial
                easing.bezierCurve: Style.expressiveCurves.emphasized
            }
        }

        Behavior on rightX {
            enabled: indicator.animationEnabled && !Style.reduceMotion && Style.currentAnimationSpeed !== Style.AnimationSpeed.None
            DAnim {
                duration: indicator.movingRight ? Style.expressiveDurations.expressiveFastSpatial : Style.expressiveDurations.expressiveDefaultSpatial
                easing.bezierCurve: Style.expressiveCurves.emphasized
            }
        }
    }

    Timer {
        id: indicatorUpdate
        interval: 0
        onTriggered: tabBar.updateIndicator()
    }

    function updateIndicator() {
        if (tabRepeater.count === 0 || currentIndex < 0 || currentIndex >= tabRepeater.count) {
            indicator.visible = false;
            indicator.initialSetupComplete = false;
            return;
        }

        const item = tabRepeater.itemAt(currentIndex);
        if (!item || item.isAction) {
            indicator.visible = false;
            indicator.initialSetupComplete = false;
            return;
        }

        tabRow.forceLayout();
        const tabPos = item.mapToItem(tabBar, 0, 0);
        const tabCenterX = tabPos.x + item.width / 2;
        const indicatorWidth = Math.max(0, Math.min(item.width, Math.max(Style.tabIndicatorMinWidth, item.contentWidth - Style.tabIndicatorInset * 2)));
        const targetLeft = tabCenterX - indicatorWidth / 2;
        const targetRight = tabCenterX + indicatorWidth / 2;

        indicator.movingRight = targetLeft >= indicator.leftX;
        if (!indicator.initialSetupComplete) {
            indicator.animationEnabled = false;
            indicator.leftX = targetLeft;
            indicator.rightX = targetRight;
            indicator.visible = true;
            indicator.initialSetupComplete = true;
            indicator.animationEnabled = true;
            return;
        }
        indicator.leftX = targetLeft;
        indicator.rightX = targetRight;
        indicator.visible = true;
    }

    function snapIndicator() {
        indicator.initialSetupComplete = false;
        updateIndicator();
    }

    onCurrentIndexChanged: {
        indicatorUpdate.restart();
    }
    onWidthChanged: indicatorUpdate.restart()
    onSpacingChanged: indicatorUpdate.restart()
    onEqualWidthTabsChanged: indicatorUpdate.restart()
    Component.onCompleted: indicatorUpdate.restart()
}
