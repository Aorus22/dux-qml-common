import QtQuick
import qs.DCommon.Common

// [patch lokal] Gaya macOS: ganti gradien gelap scroll edge dengan hairline
// separator 1px tipis yang muncul halus hanya saat masih ada konten di atas/bawah.
Item {
    id: root

    required property Flickable target
    property real length: Style.spacingXL
    property bool bottomEnabled: true

    readonly property color hairlineColor: Style.onSurface_12
    readonly property bool hasTopContent: (target.contentY - target.originY) > 2
    readonly property bool hasBottomContent: (target.originY + target.contentHeight - target.height - target.contentY) > 2

    Rectangle {
        anchors.top: parent.top
        anchors.left: parent.left
        anchors.right: parent.right
        height: 1
        color: root.hairlineColor
        opacity: root.hasTopContent ? 1 : 0
        visible: opacity > 0

        Behavior on opacity {
            NumberAnimation {
                duration: Style.mediumDuration
                easing.type: Easing.OutCubic
            }
        }
    }

    Rectangle {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        height: 1
        color: root.hairlineColor
        opacity: (root.bottomEnabled && root.hasBottomContent) ? 1 : 0
        visible: opacity > 0

        Behavior on opacity {
            NumberAnimation {
                duration: Style.mediumDuration
                easing.type: Easing.OutCubic
            }
        }
    }
}
