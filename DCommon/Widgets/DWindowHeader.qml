import QtQuick
import qs.DCommon.Common
import qs.DCommon.Design

Item {
    id: root

    required property var controls
    property string title: ""
    property real titleFontSize: DesignSystem.material ? Style.fontSizeLarge : DesignSystem.fontSizeHeader
    property int titleWeight: DesignSystem.material ? Style.fontWeightMedium : DesignSystem.headerFontWeight
    property int titleAlignment: DesignSystem.titleAlignment
    property bool wrapTitle: false
    property real horizontalPadding: -1
    property real verticalPadding: DesignSystem.tahoe ? 8 : (DesignSystem.adwaita ? 10 : Style.windowInset)
    property bool showDivider: false // !TODO: plugin compat, the header no longer draws a divider
    property string subtitle: ""
    property string iconName: "" // !TODO: plugin compat, the header no longer draws an icon
    property bool closeEnabled: true
    property string closeTooltipText: ""
    property bool compactOverlay: false
    default property alias actions: extraActions.data

    readonly property bool compositorDecorated: controls !== null && !(controls.ownDecorations ?? Host.ownWindowDecorations)
    readonly property bool hasActions: extraActions.implicitWidth > 0
    readonly property bool collapsed: compositorDecorated && !hasActions
    readonly property bool centered: titleAlignment === Text.AlignHCenter
    readonly property real edgeInset: horizontalPadding >= 0 ? horizontalPadding : Style.windowInset
    readonly property real titleGap: horizontalPadding >= 0 ? horizontalPadding : Style.spacingM
    readonly property real buttonsReserve: buttons.width + edgeInset + titleGap

    signal closeRequested

    implicitWidth: compactOverlay ? buttons.implicitWidth + edgeInset * 2 : 0
    implicitHeight: collapsed ? (compactOverlay ? 0 : verticalPadding) : (compactOverlay ? buttons.implicitHeight + verticalPadding * 2 : Math.max(buttons.implicitHeight, titleColumn.implicitHeight) + verticalPadding * 2)
    height: implicitHeight
    LayoutMirroring.enabled: I18n.isRtl
    LayoutMirroring.childrenInherit: true

    readonly property bool isTahoe: DesignSystem.tahoe

    HoverHandler {
        id: buttonsHover
        target: buttons
    }

    component WindowButton: DActionButton {
        property color tahoeColor: "transparent"
        buttonSize: root.isTahoe ? Math.round(DesignSystem.windowButtonSize) : (DesignSystem.material ? Style.buttonHeightXS : Math.max(DesignSystem.windowButtonSize, 24))
        iconSize: root.isTahoe ? 9 : Style.iconSizeSmall
        iconColor: root.isTahoe ? (buttonsHover.hovered ? Qt.rgba(0, 0, 0, 0.72) : "transparent") : Style.onSurfaceVariant
        backgroundColor: root.isTahoe ? tahoeColor : (DesignSystem.adwaita ? DesignSystem.controlFill : (DesignSystem.paper ? DesignSystem.cardBg : "transparent"))
        border.width: DesignSystem.paper ? 1 : 0
        border.color: DesignSystem.paper ? DesignSystem.borderColor : "transparent"
    }

    Rectangle {
        anchors.fill: parent
        visible: !root.compactOverlay && (DesignSystem.adwaita || DesignSystem.paper)
        color: DesignSystem.headerBg
    }

    Rectangle {
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.bottom: parent.bottom
        height: DesignSystem.dividerWidth
        visible: !root.compactOverlay && DesignSystem.paper
        color: DesignSystem.dividerColor
    }

    MouseArea {
        anchors.left: parent.left
        anchors.right: buttons.left
        anchors.top: parent.top
        anchors.bottom: parent.bottom
        anchors.rightMargin: Style.spacingM
        enabled: !root.compactOverlay && root.controls !== null && !root.compositorDecorated
        onPressed: root.controls.tryStartMove()
        onDoubleClicked: root.controls.tryToggleMaximize()
    }

    Column {
        id: titleColumn
        width: root.centered ? Math.max(0, root.width - 2 * Math.max(root.edgeInset, root.buttonsReserve)) : Math.max(0, root.width - root.edgeInset - root.buttonsReserve)
        x: root.centered ? (root.width - width) / 2 : (LayoutMirroring.enabled ? root.buttonsReserve : root.edgeInset)
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.spacingXS
        visible: !root.compactOverlay && !root.compositorDecorated

        StyledText {
            width: parent.width
            text: root.title
            font.pixelSize: root.titleFontSize
            font.weight: root.titleWeight
            color: Style.surfaceText
            horizontalAlignment: root.titleAlignment
            elide: root.wrapTitle ? Text.ElideNone : Text.ElideRight
            wrapMode: root.wrapTitle ? Text.Wrap : Text.NoWrap
        }

        StyledText {
            width: parent.width
            text: root.subtitle
            font.pixelSize: Style.fontSizeSmall
            color: Style.surfaceTextMedium
            horizontalAlignment: root.titleAlignment
            elide: Text.ElideRight
            wrapMode: Text.NoWrap
            visible: text !== ""
        }
    }

    Row {
        id: buttons
        anchors.right: parent.right
        anchors.rightMargin: root.edgeInset
        anchors.verticalCenter: parent.verticalCenter
        spacing: root.isTahoe ? DesignSystem.windowButtonSpacing : Style.windowInset

        Row {
            id: extraActions
            anchors.verticalCenter: parent.verticalCenter
            spacing: Style.windowInset
        }

        WindowButton {
            objectName: "minimizeWindow"
            visible: !root.compositorDecorated && (root.controls?.canMinimize ?? false)
            tahoeColor: "#febc2e"
            iconName: "minimize"
            Accessible.name: I18n.tr("Minimize")
            onClicked: root.controls.tryMinimize()
        }

        WindowButton {
            objectName: "maximizeWindow"
            visible: !root.compositorDecorated && (root.controls?.canMaximize ?? false)
            tahoeColor: "#28c840"
            iconName: root.controls?.targetWindow?.maximized ? "fullscreen_exit" : "fullscreen"
            Accessible.name: root.controls?.targetWindow?.maximized ? I18n.tr("Restore") : I18n.tr("Maximize")
            onClicked: root.controls.tryToggleMaximize()
        }

        WindowButton {
            objectName: "closeWindow"
            visible: !root.compositorDecorated
            enabled: root.closeEnabled
            tahoeColor: "#ff5f57"
            iconName: "close"
            backgroundColor: root.isTahoe ? tahoeColor : (DesignSystem.adwaita ? DesignSystem.controlFill : (DesignSystem.paper ? DesignSystem.cardBg : Style.secondaryContainer))
            iconColor: root.isTahoe ? (buttonsHover.hovered ? Qt.rgba(0, 0, 0, 0.72) : "transparent") : (DesignSystem.adwaita || DesignSystem.paper ? Style.onSurface : Style.onSecondaryContainer)
            tooltipText: root.closeTooltipText || null
            Accessible.name: root.closeTooltipText || I18n.tr("Close")
            onClicked: root.closeRequested()
        }
    }
}
