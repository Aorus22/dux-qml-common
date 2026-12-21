import QtQuick
import qs.Common

// [local patch] PaperSurface — GPU-accelerated 9-slice torn-paper card/strip for DMS Paper Mode.
// Uses pre-baked seamless BorderImage textures + GPU washi tape Image, keeping popout/menu
// resize and expand animations locked at 144Hz with zero CPU Canvas/shadowBlur overhead.
Item {
    id: root

    // Kept for API compatibility with all callers.
    property real seed: 17.3
    property real roughness: 4.5
    property color paperColor: Theme.isLightMode ? "#F3ECDC" : "#272D35"
    property color edgeColor: Theme.isLightMode ? "#C5B9A0" : "#39414B"
    property real grainStrength: 0.045
    property bool tearTop: true
    property bool tearBottom: true
    property bool tearLeft: true
    property bool tearRight: true
    property bool showTape: false
    property string tapeCorner: "topRight" // "topRight", "topLeft", "topCenter", "both"
    property color tapeColor: Theme.isLightMode ? "#DFD2B0" : "#3A4450"
    property bool showShadow: true
    property real shadowOpacity: 0.24

    readonly property real bleed: Math.max(4, roughness + 3)
    readonly property bool bottomOnlyTear: !tearTop && !tearLeft && !tearRight && tearBottom
    readonly property real tapeWidth: Math.min(54, Math.max(30, width * 0.22))

    BorderImage {
        id: paperNineSlice
        anchors.fill: parent
        source: {
            if (root.bottomOnlyTear)
                return Qt.resolvedUrl(Theme.isLightMode
                    ? "assets/paper-surface-bottom-9slice.png"
                    : "assets/paper-surface-dark-bottom-9slice.png");
            if (Qt.colorEqual(root.paperColor, "#FAF5E8") && Theme.isLightMode)
                return Qt.resolvedUrl("assets/paper-surface-light-9slice.png");
            return Qt.resolvedUrl(Theme.isLightMode
                ? "assets/paper-surface-9slice.png"
                : "assets/paper-surface-dark-9slice.png");
        }
        border {
            left: root.tearLeft ? 24 : 4
            right: root.tearRight ? 24 : 4
            top: root.tearTop ? 24 : 4
            bottom: root.tearBottom ? 24 : 4
        }
        horizontalTileMode: BorderImage.Repeat
        verticalTileMode: BorderImage.Repeat
        asynchronous: true
        cache: true
        smooth: true
    }

    Image {
        visible: root.showTape && (root.tapeCorner === "topRight" || root.tapeCorner === "both")
        width: root.tapeWidth
        height: 14
        x: root.width - (root.tearRight ? 6 : 0) - width * 0.85
        y: (root.tearTop ? 6 : 0) - 5
        rotation: 16
        source: Qt.resolvedUrl(Theme.isLightMode ? "assets/paper-washi-tape.png" : "assets/paper-washi-tape-dark.png")
        fillMode: Image.Stretch
        asynchronous: true
        cache: true
        smooth: true
    }

    Image {
        visible: root.showTape && (root.tapeCorner === "topLeft" || root.tapeCorner === "both")
        width: root.tapeWidth
        height: 14
        x: (root.tearLeft ? 6 : 0) - width * 0.15
        y: (root.tearTop ? 6 : 0) - 5
        rotation: -16
        source: Qt.resolvedUrl(Theme.isLightMode ? "assets/paper-washi-tape.png" : "assets/paper-washi-tape-dark.png")
        fillMode: Image.Stretch
        asynchronous: true
        cache: true
        smooth: true
    }

    Image {
        visible: root.showTape && root.tapeCorner === "topCenter"
        width: root.tapeWidth
        height: 14
        x: (root.width - width) * 0.5
        y: (root.tearTop ? 6 : 0) - 6
        rotation: -2.5
        source: Qt.resolvedUrl(Theme.isLightMode ? "assets/paper-washi-tape.png" : "assets/paper-washi-tape-dark.png")
        fillMode: Image.Stretch
        asynchronous: true
        cache: true
        smooth: true
    }
}
