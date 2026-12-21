pragma ComponentBehavior: Bound

import QtQuick
import qs.Common

// [patch lokal] Procedural top-edge organic snowdrift cap & icy corner frost overlay
// for DMS widgets (LKCard), Dock (DockBody), DankBar pills (BarPill), and popouts/menus.
// Uses a lazy Loader around Canvas so there is zero FBO/GPU/CPU overhead when disabled
// or hidden, renders once per size/setting change with no per-frame timer, and never
// intercepts pointer events.
//
// Snow cap renders ABOVE the surface top edge (y: -snowRise .. 0) so the snowdrift sits
// organically on top of the panel/window roof, while frost crystals stay clipped inside
// the surface rounded rectangle.
Item {
    id: root

    property real seed: 13.7
    property real cornerRadius: 20
    property bool compact: false
    property bool showCap: SettingsData.snowCapEnabled ?? true
    property real capHeight: SettingsData.snowCapHeight ?? 8.0
    property real frostStrength: SettingsData.snowFrostStrength ?? 0.65

    readonly property bool _isSmall: root.compact || root.height < 56
    readonly property real snowRise: (root.showCap && root.capHeight > 0.5)
        ? Math.ceil(_isSmall
            ? Math.max(3.5, Math.min(6.0, root.capHeight * 0.48))
            : Math.max(6.0, Math.min(18.0, root.capHeight * 1.15)))
        : 0

    // Never intercept pointer events; never clip upward snow protrusion
    enabled: false
    clip: false

    function _repaint() {
        if (canvasLoader.item)
            canvasLoader.item.requestPaint();
    }

    Loader {
        id: canvasLoader
        x: 0
        y: -root.snowRise
        width: root.width
        height: root.height + root.snowRise
        active: root.visible && root.width >= 16 && root.height >= 16

        sourceComponent: Canvas {
            id: canvas
            renderTarget: Canvas.FramebufferObject
            renderStrategy: Canvas.Cooperative

            function hash1(n) {
                const x = Math.sin(n * 127.1 + root.seed * 311.7) * 43758.5453123;
                return x - Math.floor(x);
            }

            function noise1D(x) {
                const i = Math.floor(x);
                const f = x - i;
                const u = f * f * (3.0 - 2.0 * f);
                return hash1(i) * (1.0 - u) + hash1(i + 1.0) * u;
            }

            function roundedRectPath(ctx, x, y, w, h, r) {
                const rad = Math.max(0, Math.min(r, w * 0.5, h * 0.5));
                ctx.beginPath();
                ctx.moveTo(x + rad, y);
                ctx.lineTo(x + w - rad, y);
                ctx.quadraticCurveTo(x + w, y, x + w, y + rad);
                ctx.lineTo(x + w, y + h - rad);
                ctx.quadraticCurveTo(x + w, y + h, x + w - rad, y + h);
                ctx.lineTo(x + rad, y + h);
                ctx.quadraticCurveTo(x, y + h, x, y + h - rad);
                ctx.lineTo(x, y + rad);
                ctx.quadraticCurveTo(x, y, x + rad, y);
                ctx.closePath();
            }

            // Y coordinate of the surface's rounded top edge at horizontal position x
            // (in canvas coordinates, where the flat top edge sits at y = rise).
            function surfaceTopY(x, w, r, rise) {
                if (r <= 0.5)
                    return rise;
                if (x < r) {
                    const dx = r - x;
                    return rise + r - Math.sqrt(Math.max(0, r * r - dx * dx));
                }
                if (x > w - r) {
                    const dx = x - (w - r);
                    return rise + r - Math.sqrt(Math.max(0, r * r - dx * dx));
                }
                return rise;
            }

            function traceSmoothCurve(ctx, pts, offsetY, moveToFirst) {
                if (pts.length === 0)
                    return;
                if (moveToFirst)
                    ctx.moveTo(pts[0][0], pts[0][1] + offsetY);
                else
                    ctx.lineTo(pts[0][0], pts[0][1] + offsetY);
                for (let i = 1; i < pts.length - 1; i++) {
                    const midX = (pts[i][0] + pts[i + 1][0]) * 0.5;
                    const midY = (pts[i][1] + pts[i + 1][1]) * 0.5 + offsetY;
                    ctx.quadraticCurveTo(pts[i][0], pts[i][1] + offsetY, midX, midY);
                }
                const last = pts[pts.length - 1];
                ctx.lineTo(last[0], last[1] + offsetY);
            }

            onPaint: {
                const ctx = getContext("2d");
                ctx.clearRect(0, 0, width, height);

                const w = root.width;
                const h = root.height;
                const rise = root.snowRise;
                if (w < 16 || h < 16)
                    return;

                const isSmall = root._isSmall;
                const r = Math.min(root.cornerRadius, w * 0.5, h * 0.5);
                const frost = Math.max(0, Math.min(1, root.frostStrength));

                // 1. Icy rime frost along corners & borders (strictly clipped inside surface rounded rect)
                if (frost > 0.01) {
                    ctx.save();
                    ctx.translate(0, rise);
                    roundedRectPath(ctx, 0, 0, w, h, r);
                    ctx.clip();

                    // Radial frost glow in each corner (scaled down for compact bar pills)
                    const reach = isSmall
                        ? Math.min(10 + frost * 16, Math.min(w, h) * 0.65)
                        : Math.min(26 + frost * 58, Math.min(w, h) * 0.55);
                    const coreAlpha = (isSmall ? 0.34 : 0.42) * frost;
                    const midAlpha = (isSmall ? 0.14 : 0.18) * frost;
                    const corners = [
                        [0, 0],
                        [w, 0],
                        [0, h],
                        [w, h]
                    ];
                    for (let c = 0; c < corners.length; c++) {
                        const cx = corners[c][0];
                        const cy = corners[c][1];
                        const grad = ctx.createRadialGradient(cx, cy, 1, cx, cy, reach);
                        grad.addColorStop(0.0, "rgba(225, 240, 255, " + coreAlpha.toFixed(3) + ")");
                        grad.addColorStop(0.45, "rgba(205, 228, 252, " + midAlpha.toFixed(3) + ")");
                        grad.addColorStop(1.0, "rgba(205, 228, 252, 0.0)");
                        ctx.fillStyle = grad;
                        ctx.fillRect(0, 0, w, h);
                    }

                    // Delicate crystalline ice streaks & frost sparkles near corners/edges
                    const streakCount = isSmall
                        ? Math.round(Math.min(22, Math.max(8, (w + h) * 0.09)) * (0.4 + 0.6 * frost))
                        : Math.round(28 + frost * 56);
                    const edgeSpanX = isSmall ? 6 * frost : 14 * frost;
                    const edgeSpanY = isSmall ? 5 * frost : 10 * frost;
                    ctx.lineWidth = isSmall ? 0.7 : 0.8;
                    for (let i = 0; i < streakCount; i++) {
                        const side = i % 4;
                        const t1 = hash1(i * 3.17 + 1.1);
                        const t2 = hash1(i * 7.31 + 2.7);
                        const t3 = hash1(i * 11.9 + 5.3);
                        // Concentrate toward corners
                        const cornerBias = (t1 < 0.5) ? (t1 * t1 * 1.1) : (1.0 - (1.0 - t1) * (1.0 - t1) * 1.1);
                        let sx = 0, sy = 0, ang = 0;
                        if (side === 0) {
                            sx = cornerBias * w;
                            sy = t2 * edgeSpanY;
                            ang = Math.PI * 0.25 + (t3 - 0.5) * 1.2;
                        } else if (side === 1) {
                            sx = w - t2 * edgeSpanX;
                            sy = cornerBias * h;
                            ang = Math.PI * 0.85 + (t3 - 0.5) * 1.1;
                        } else if (side === 2) {
                            sx = cornerBias * w;
                            sy = h - t2 * edgeSpanY;
                            ang = -Math.PI * 0.35 + (t3 - 0.5) * 1.2;
                        } else {
                            sx = t2 * edgeSpanX;
                            sy = cornerBias * h;
                            ang = (t3 - 0.5) * 1.1;
                        }
                        const len = isSmall
                            ? (3 + t3 * 7) * (0.45 + frost * 0.65)
                            : (5 + t3 * 16) * (0.45 + frost * 0.75);
                        ctx.strokeStyle = "rgba(235, 246, 255, " + ((0.14 + t2 * 0.28) * frost).toFixed(3) + ")";
                        ctx.beginPath();
                        ctx.moveTo(sx, sy);
                        ctx.lineTo(sx + Math.cos(ang) * len, sy + Math.sin(ang) * len);
                        ctx.stroke();
                    }

                    // Subtle icy rim highlight
                    roundedRectPath(ctx, 0.5, 0.5, w - 1, h - 1, Math.max(0, r - 0.5));
                    ctx.strokeStyle = "rgba(225, 242, 255, " + ((isSmall ? 0.38 : 0.34) * frost).toFixed(3) + ")";
                    ctx.lineWidth = isSmall ? 1.0 : 1.1;
                    ctx.stroke();
                    ctx.restore();
                }

                // 2. Organic snowdrift mound piled ON TOP of the surface edge (bulging upward into 0..rise)
                if (rise > 0.5) {
                    const inset = Math.min(r * 0.26, w * 0.14);
                    const xStart = inset;
                    const xEnd = w - inset;
                    const span = xEnd - xStart;
                    if (span > 6) {
                        const maxUp = Math.max(2.0, rise - 1.0);
                        const maxLip = isSmall ? 1.5 : 2.8;
                        const taperSpan = Math.max(isSmall ? 9 : 20, Math.min(span * 0.38, r * 1.15));
                        const step = isSmall ? 3 : 4;

                        const topPts = [];
                        const botPts = [];
                        let minCrestY = rise;
                        let maxLipY = rise;

                        const sampleAt = function(x) {
                            const tL = Math.min(1.0, (x - xStart) / taperSpan);
                            const tR = Math.min(1.0, (xEnd - x) / taperSpan);
                            const edgeT = Math.max(0.0, Math.min(tL, tR));
                            const taper = Math.pow(Math.sin(edgeT * Math.PI * 0.5), 0.78);

                            // Multi-octave organic drift hills + gentle micro-bumps
                            const n1 = noise1D(x * (isSmall ? 0.032 : 0.016) + 1.7);
                            const n2 = noise1D(x * (isSmall ? 0.085 : 0.048) + 9.3) * 0.45;
                            const n3 = noise1D(x * (isSmall ? 0.16 : 0.11) + 21.1) * 0.16;
                            const mound = Math.max(0.0, Math.min(1.0, (n1 + n2 + n3) / 1.48));

                            const baseY = surfaceTopY(x, w, r, rise);
                            const hUp = maxUp * (0.38 + 0.62 * mound) * taper;
                            const crestY = Math.max(0.75, baseY - hUp);

                            // Subtle organic overhang lip draping over the top surface rim
                            const lipNoise = noise1D(x * (isSmall ? 0.095 : 0.055) + 41.3);
                            const lipY = baseY + maxLip * (0.42 + 0.58 * lipNoise) * taper;

                            if (crestY < minCrestY)
                                minCrestY = crestY;
                            if (lipY > maxLipY)
                                maxLipY = lipY;
                            topPts.push([x, crestY]);
                            botPts.push([x, lipY]);
                        };

                        for (let x = xStart; x < xEnd; x += step)
                            sampleAt(x);
                        sampleAt(xEnd);

                        const botRev = botPts.slice().reverse();

                        // 2a. Cool underside contact shadow resting on the top glass rim (clipped to surface)
                        const shadowDrop = isSmall ? 1.4 : 2.6;
                        ctx.save();
                        roundedRectPath(ctx, 0, rise, w, h, r);
                        ctx.clip();
                        ctx.beginPath();
                        traceSmoothCurve(ctx, topPts, shadowDrop * 0.4, true);
                        traceSmoothCurve(ctx, botRev, shadowDrop, false);
                        ctx.closePath();
                        ctx.fillStyle = "rgba(10, 22, 42, 0.24)";
                        ctx.fill();
                        ctx.restore();

                        // 2b. Main pillowy snowdrift volume (unclipped at top so it sits above the surface)
                        ctx.save();
                        ctx.beginPath();
                        traceSmoothCurve(ctx, topPts, 0, true);
                        traceSmoothCurve(ctx, botRev, 0, false);
                        ctx.closePath();

                        const snowGrad = ctx.createLinearGradient(0, minCrestY, 0, maxLipY + 0.5);
                        snowGrad.addColorStop(0.0, "rgba(255, 255, 255, 0.99)");
                        snowGrad.addColorStop(0.50, "rgba(241, 248, 255, 0.97)");
                        snowGrad.addColorStop(0.82, "rgba(214, 230, 248, 0.94)");
                        snowGrad.addColorStop(1.0, "rgba(186, 210, 236, 0.90)");
                        ctx.fillStyle = snowGrad;
                        ctx.fill();

                        // 2c. Soft sunlit crest highlight along the snowdrift ridge
                        ctx.beginPath();
                        traceSmoothCurve(ctx, topPts, isSmall ? 0.55 : 0.8, true);
                        ctx.strokeStyle = "rgba(255, 255, 255, 0.92)";
                        ctx.lineWidth = isSmall ? 0.85 : 1.25;
                        ctx.lineCap = "round";
                        ctx.lineJoin = "round";
                        ctx.stroke();
                        ctx.restore();
                    }
                }
            }
        }
    }

    onWidthChanged: _repaint()
    onHeightChanged: _repaint()
    onShowCapChanged: _repaint()
    onCapHeightChanged: _repaint()
    onSnowRiseChanged: _repaint()
    onFrostStrengthChanged: _repaint()
    onCornerRadiusChanged: _repaint()
    onCompactChanged: _repaint()
    onSeedChanged: _repaint()
}
