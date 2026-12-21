// [patch lokal] uninstall confirm app icon + modal loading
import QtQuick
import Quickshell
import Quickshell.Widgets
import qs.DCommon.Common

Column {
    id: root

    property string confirmIcon: ""
    property bool busy: false
    property string busyStatus: ""
    property string busyTitle: ""
    property string busyMessage: ""
    property string confirmTitle: ""
    property string confirmMessage: ""
    property string confirmButtonText: I18n.tr("Confirm")
    property string cancelButtonText: I18n.tr("Cancel")
    property bool danger: false
    property string reviewUrl: ""
    property int selectedButton: 0
    property bool keyboardNavigation: false

    signal buttonActivated(int button)
    signal cancelled

    spacing: Style.spacingL
    LayoutMirroring.enabled: I18n.isRtl
    LayoutMirroring.childrenInherit: true
    Accessible.role: Accessible.Dialog
    Accessible.name: confirmTitle
    Accessible.description: confirmMessage

    onSelectedButtonChanged: {
        if (keyboardNavigation)
            focusSelection();
    }

    function focusSelection() {
        const button = selectedButton === 1 ? confirmButton : cancelButton;
        if (button.activeFocus && !button.visualFocus)
            button.focus = false;
        button.forceActiveFocus(Qt.TabFocusReason);
    }

    function reset() {
        keyboardNavigation = true;
        selectedButton = 0;
        focusSelection();
    }

    onBusyStatusChanged: {
        if (busyStatus !== "loading")
            progressBar.x = 0;
    }

    function handleKey(event) {
        if (root.busyStatus === "loading") {
            event.accepted = true;
            return;
        }
        if (root.busy) {
            if (event.key === Qt.Key_Escape) {
                cancelled();
                event.accepted = true;
            }
            return;
        }
        switch (event.key) {
        case Qt.Key_Escape:
            cancelled();
            break;
        case Qt.Key_Left:
        case Qt.Key_Right:
            keyboardNavigation = true;
            selectedButton = event.key === (I18n.isRtl ? Qt.Key_Left : Qt.Key_Right) ? 1 : 0;
            focusSelection();
            break;
        case Qt.Key_Return:
        case Qt.Key_Enter:
            if (!event.isAutoRepeat)
                buttonActivated(selectedButton === 1 ? 1 : 0);
            break;
        default:
            return;
        }
        event.accepted = true;
    }

    Row {
        id: headerRow
        width: parent.width
        spacing: root.confirmIcon !== "" ? Style.spacingL : 0

        Item {
            id: iconWrapper
            visible: root.confirmIcon !== ""
            width: 60
            height: 60
            anchors.verticalCenter: parent.verticalCenter

            IconImage {
                id: appIconImage
                anchors.fill: parent
                source: {
                    const ic = root.confirmIcon;
                    if (!ic)
                        return "";
                    if (ic.startsWith("file://") || ic.startsWith("image://"))
                        return ic;
                    if (ic.startsWith("/"))
                        return "file://" + ic;
                    return Quickshell.iconPath(ic, true);
                }
                implicitSize: 128
                backer.sourceSize: Qt.size(128, 128)
                smooth: true
                mipmap: true
                asynchronous: true
                scale: root.busyStatus === "loading" ? 0.72 : (root.busyStatus === "success" || root.busyStatus === "error" ? 0.4 : 1.0)
                opacity: root.busyStatus === "loading" ? 0.68 : (root.busyStatus === "success" || root.busyStatus === "error" ? 0.0 : 1.0)

                Behavior on scale {
                    NumberAnimation {
                        duration: 220
                        easing.type: Easing.OutCubic
                    }
                }

                Behavior on opacity {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.OutCubic
                    }
                }
            }

            DSpinner {
                anchors.centerIn: parent
                size: 60
                strokeWidth: 3
                color: root.danger ? Style.error : Style.primary
                visible: root.busyStatus === "loading"
                running: visible
            }

            Rectangle {
                id: statusBadge
                anchors.centerIn: parent
                width: 44
                height: 44
                radius: 22
                color: root.busyStatus === "error" ? Style.errorContainer : Style.primaryContainer
                visible: opacity > 0.01
                opacity: (root.busyStatus === "success" || root.busyStatus === "error") ? 1.0 : 0.0
                scale: (root.busyStatus === "success" || root.busyStatus === "error") ? 1.0 : 0.5

                Behavior on opacity {
                    NumberAnimation {
                        duration: 200
                        easing.type: Easing.OutCubic
                    }
                }

                Behavior on scale {
                    NumberAnimation {
                        duration: 260
                        easing.type: Easing.OutBack
                    }
                }

                DIcon {
                    anchors.centerIn: parent
                    name: root.busyStatus === "error" ? "error" : "check"
                    size: 24
                    color: root.busyStatus === "error" ? Style.onErrorContainer : Style.onPrimaryContainer
                }
            }
        }

        Column {
            width: root.confirmIcon !== "" ? (parent.width - iconWrapper.width - parent.spacing) : parent.width
            anchors.verticalCenter: parent.verticalCenter
            spacing: root.confirmIcon !== "" ? Style.spacingXS : Style.spacingL

            StyledText {
                width: parent.width
                text: (root.busy && root.busyTitle !== "") ? root.busyTitle : root.confirmTitle
                textFormat: Text.PlainText
                horizontalAlignment: Text.AlignLeft
                font.pixelSize: Style.fontSizeLarge
                font.weight: root.confirmIcon !== "" ? Font.DemiBold : Style.fontWeightMedium
                color: Style.onSurface
                wrapMode: Text.Wrap
            }

            StyledText {
                width: parent.width
                text: (root.busy && root.busyMessage !== "") ? root.busyMessage : root.confirmMessage
                textFormat: Text.PlainText
                horizontalAlignment: Text.AlignLeft
                font.pixelSize: Style.fontSizeMedium
                color: Style.onSurfaceVariant
                wrapMode: Text.Wrap
            }
        }
    }

    DButton {
        id: reviewButton
        KeyNavigation.tab: cancelButton
        KeyNavigation.backtab: confirmButton
        visible: root.reviewUrl !== ""
        text: I18n.tr("Review changes", "open plugin changes before updating")
        iconName: "open_in_new"
        maximumWidth: root.width
        wrapText: true
        variant: "tonal"
        onClicked: Qt.openUrlExternally(root.reviewUrl)
    }

    Item {
        width: parent.width
        implicitHeight: buttonRow.implicitHeight
        height: implicitHeight

        Row {
            id: buttonRow
            width: parent.width
            spacing: Style.spacingS
            opacity: root.busy ? 0.0 : 1.0
            enabled: !root.busy

            Behavior on opacity {
                NumberAnimation {
                    duration: 160
                    easing.type: Easing.OutCubic
                }
            }

            DButton {
                id: cancelButton
                KeyNavigation.tab: confirmButton
                KeyNavigation.backtab: reviewButton.visible ? reviewButton : confirmButton
                width: (parent.width - parent.spacing) / 2
                maximumWidth: width
                wrapText: true
                text: root.cancelButtonText
                variant: "tonal"
                onActiveFocusChanged: {
                    if (activeFocus)
                        root.selectedButton = 0;
                }
                onClicked: root.buttonActivated(0)
            }

            DButton {
                id: confirmButton
                KeyNavigation.tab: reviewButton.visible ? reviewButton : cancelButton
                KeyNavigation.backtab: cancelButton
                width: (parent.width - parent.spacing) / 2
                maximumWidth: width
                wrapText: true
                text: root.confirmButtonText
                variant: root.danger ? "tonal" : "filled"
                danger: root.danger
                onActiveFocusChanged: {
                    if (activeFocus)
                        root.selectedButton = 1;
                }
                onClicked: root.buttonActivated(1)
            }
        }

        Item {
            id: progressContainer
            anchors.fill: parent
            visible: opacity > 0.01
            opacity: root.busy ? 1.0 : 0.0

            Behavior on opacity {
                NumberAnimation {
                    duration: 180
                    easing.type: Easing.OutCubic
                }
            }

            Rectangle {
                id: progressTrack
                anchors.verticalCenter: parent.verticalCenter
                width: parent.width
                height: 6
                radius: 3
                color: Style.onSurface_12
                clip: true

                Rectangle {
                    id: progressBar
                    height: parent.height
                    radius: 3
                    width: root.busyStatus === "loading" ? parent.width * 0.36 : parent.width
                    color: root.busyStatus === "success" ? Style.primary : ((root.danger || root.busyStatus === "error") ? Style.error : Style.primary)

                    Behavior on width {
                        NumberAnimation {
                            duration: 240
                            easing.type: Easing.OutCubic
                        }
                    }

                    Behavior on color {
                        ColorAnimation {
                            duration: 200
                        }
                    }

                    SequentialAnimation on x {
                        loops: Animation.Infinite
                        running: root.busyStatus === "loading" && progressTrack.width > 0

                        NumberAnimation {
                            from: -progressTrack.width * 0.36
                            to: progressTrack.width
                            duration: 1100
                            easing.type: Easing.InOutQuad
                        }
                    }
                }
            }
        }
    }
}
