import QtQuick
import QtQuick.Shapes
import qs.DCommon.Common

// [local patch] PaperCutout — GPU CurveRenderer torn-paper button & tile chrome.
// Zero offscreen FBOs / zero MultiEffect passes so popouts (Control Center, etc.)
// open instantaneously at 144Hz while keeping exact fillColor, hover tint, and deckled rim.
Item {
    id: root

    property color fillColor: "transparent"
    property color stateColor: Style.surfaceText
    property real stateAlpha: 0
    property bool circular: false
    property bool outlined: false
    property real seed: 0
    property real bleed: 0

    readonly property bool isLight: Style.isLightMode
    readonly property bool validSize: width > 2 && height > 2
    readonly property bool hasFill: fillColor.a > 0.001 || stateAlpha > 0.001
    readonly property bool hasRim: fillColor.a > 0.001 || outlined

    readonly property color blendedFill: {
        if (!hasFill)
            return "transparent";
        const fc = fillColor;
        if (stateAlpha <= 0.001)
            return fc;
        const sc = stateColor;
        const sa = Math.max(0, Math.min(1, stateAlpha));
        const outA = sa + fc.a * (1 - sa);
        if (outA <= 0.0001)
            return "transparent";
        const r = (sc.r * sa + fc.r * fc.a * (1 - sa)) / outA;
        const g = (sc.g * sa + fc.g * fc.a * (1 - sa)) / outA;
        const b = (sc.b * sa + fc.b * fc.a * (1 - sa)) / outA;
        return Qt.rgba(r, g, b, outA);
    }

    readonly property color rimColor: {
        if (!hasRim)
            return "transparent";
        if (outlined && fillColor.a <= 0.001)
            return isLight ? Qt.rgba(0.51, 0.45, 0.35, 0.72) : Qt.rgba(0.55, 0.62, 0.71, 0.72);
        return isLight ? Qt.rgba(0.45, 0.39, 0.31, 0.30) : Qt.rgba(0.86, 0.91, 0.97, 0.26);
    }

    readonly property color shadowColor: {
        if (fillColor.a <= 0.001)
            return "transparent";
        return isLight ? Qt.rgba(0.16, 0.13, 0.09, 0.14) : Qt.rgba(0.03, 0.04, 0.06, 0.32);
    }

    function _tearNoise(t, s, ch) {
        return Math.sin(t * 0.13 + s * 1.7 + ch * 2.1) * 0.52
             + Math.sin(t * 0.31 + s * 3.1 + ch * 4.3) * 0.34
             + Math.sin(t * 0.67 + s * 5.3 + ch * 1.9) * 0.20
             + Math.sin(t * 1.29 + s * 7.9 + ch * 5.7) * 0.11;
    }

    function _buildCirclePath(w, h, s) {
        const cx = w * 0.5;
        const cy = h * 0.5;
        const baseR = Math.max(2, Math.min(w, h) * 0.5 - 0.6);
        const amp = Math.min(1.35, baseR * 0.075);
        const steps = 48;
        const p1 = s * 1.37;
        const p2 = s * 2.91;
        const p3 = s * 4.13;
        const parts = new Array(steps);
        for (let i = 0; i < steps; i++) {
            const a = (i / steps) * Math.PI * 2;
            const n = Math.sin(a * 3 + p1) * 0.42
                    + Math.sin(a * 5 - p2) * 0.30
                    + Math.sin(a * 9 + p3) * 0.22
                    + Math.sin(a * 15 - p1 * 1.7) * 0.14
                    + Math.sin(a * 23 + p2 * 0.9) * 0.08;
            const r = baseR + n * amp;
            const x = (cx + Math.cos(a) * r).toFixed(1);
            const y = (cy + Math.sin(a) * r).toFixed(1);
            parts[i] = (i === 0 ? "M " : "L ") + x + " " + y;
        }
        return parts.join(" ") + " Z";
    }

    function _buildRectPath(w, h, s) {
        const inset = 0.8;
        const x0 = inset;
        const y0 = inset;
        const x1 = w - inset;
        const y1 = h - inset;
        const rw = Math.max(2, x1 - x0);
        const rh = Math.max(2, y1 - y0);
        const cr = Math.min(11.5, rw * 0.24, rh * 0.24);
        const amp = Math.min(1.45, Math.min(rw, rh) * 0.045);
        const step = 4.5;
        const pts = [];

        function pushPt(px, py, nx, ny, t, ch) {
            const d = _tearNoise(t, s, ch) * amp;
            pts.push((pts.length === 0 ? "M " : "L ") + (px + nx * d).toFixed(1) + " " + (py + ny * d).toFixed(1));
        }

        function pushCorner(cx, cy, a0, a1, ch) {
            const cSteps = 4;
            for (let i = 0; i <= cSteps; i++) {
                const a = a0 + (a1 - a0) * (i / cSteps);
                const ca = Math.cos(a);
                const sa = Math.sin(a);
                pushPt(cx + ca * cr, cy + sa * cr, ca, sa, a * cr, ch);
            }
        }

        // Top edge (left -> right)
        const topLen = Math.max(0, rw - cr * 2);
        const topN = Math.max(1, Math.round(topLen / step));
        for (let i = 1; i < topN; i++) {
            const x = x0 + cr + (topLen * i) / topN;
            pushPt(x, y0, 0, -1, x, 1.0);
        }
        pushCorner(x1 - cr, y0 + cr, -Math.PI * 0.5, 0, 1.5);

        // Right edge (top -> bottom)
        const rightLen = Math.max(0, rh - cr * 2);
        const rightN = Math.max(1, Math.round(rightLen / step));
        for (let i = 1; i < rightN; i++) {
            const y = y0 + cr + (rightLen * i) / rightN;
            pushPt(x1, y, 1, 0, y, 2.0);
        }
        pushCorner(x1 - cr, y1 - cr, 0, Math.PI * 0.5, 2.5);

        // Bottom edge (right -> left)
        for (let i = 1; i < topN; i++) {
            const x = x1 - cr - (topLen * i) / topN;
            pushPt(x, y1, 0, 1, x, 3.0);
        }
        pushCorner(x0 + cr, y1 - cr, Math.PI * 0.5, Math.PI, 3.5);

        // Left edge (bottom -> top)
        for (let i = 1; i < rightN; i++) {
            const y = y1 - cr - (rightLen * i) / rightN;
            pushPt(x0, y, -1, 0, y, 4.0);
        }
        pushCorner(x0 + cr, y0 + cr, Math.PI, Math.PI * 1.5, 4.5);

        return pts.join(" ") + " Z";
    }

    readonly property string pathData: {
        if (!visible || !validSize || (!hasFill && !outlined))
            return "";
        return circular ? _buildCirclePath(width, height, seed) : _buildRectPath(width, height, seed);
    }

    Shape {
        anchors.fill: parent
        visible: root.validSize && (root.hasFill || root.outlined)
        preferredRendererType: Shape.CurveRenderer

        ShapePath {
            fillColor: "transparent"
            strokeColor: root.shadowColor
            strokeWidth: root.fillColor.a > 0.001 ? 2.6 : 0
            joinStyle: ShapePath.RoundJoin

            PathSvg {
                path: root.fillColor.a > 0.001 ? root.pathData : ""
            }
        }

        ShapePath {
            fillColor: root.blendedFill
            strokeColor: root.rimColor
            strokeWidth: root.hasRim ? 1.15 : 0
            joinStyle: ShapePath.RoundJoin

            PathSvg {
                path: root.pathData
            }
        }
    }
}
