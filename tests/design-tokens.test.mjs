import assert from "node:assert/strict";
import { readFileSync } from "node:fs";
import test from "node:test";
import vm from "node:vm";

const source = readFileSync(new URL("../DCommon/Common/DesignTokens.js", import.meta.url), "utf8").replace(/^\.pragma library\s*/, "");
const context = vm.createContext({});
vm.runInContext(source, context);

test("explicit designStyle overrides legacy flags and normalizes case/whitespace", () => {
    assert.equal(context.normalizeStyle("  Adwaita ", true, true), "adwaita");
    assert.equal(context.normalizeStyle("MATERIAL", true, true), "material");
    assert.equal(context.normalizeStyle("Tahoe", true, false), "tahoe");
    assert.equal(context.normalizeStyle("Paper", false, true), "paper");
});

test("unset or invalid designStyle falls back to legacy flags, then material", () => {
    assert.equal(context.normalizeStyle("", true, true), "paper");
    assert.equal(context.normalizeStyle(undefined, false, true), "tahoe");
    assert.equal(context.normalizeStyle("unknown", false, false), "material");
    assert.equal(context.isKnownStyle("adwaita"), true);
    assert.equal(context.isKnownStyle("gnome"), false);
    assert.equal(context.isKnownStyle(null), false);
});

test("all four styles expose distinct radii, chrome, motion, and control tokens", () => {
    const adwaita = context.metrics("adwaita");
    const material = context.metrics("material");
    const tahoe = context.metrics("tahoe");
    const paper = context.metrics("paper");

    assert.equal(adwaita.sidebarFloating, false);
    assert.equal(tahoe.sidebarFloating, true);
    assert.equal(tahoe.windowControlsSide, "right");
    assert.equal(adwaita.windowControlsSide, "right");

    assert.equal(material.enableRipples, true);
    assert.equal(material.shapeMorph, true);
    assert.equal(adwaita.enableRipples, false);
    assert.equal(tahoe.enableRipples, false);
    assert.equal(paper.enableRipples, false);

    assert.equal(tahoe.glassEnabled, true);
    assert.equal(paper.sketchEnabled, true);
    assert.equal(adwaita.glassEnabled, false);
    assert.equal(adwaita.sketchEnabled, false);

    assert.ok(tahoe.windowRadius > adwaita.windowRadius);
    assert.ok(adwaita.windowRadius > paper.windowRadius);
    assert.ok(paper.borderWidth > adwaita.borderWidth);
    assert.ok(paper.shadowOffsetX > 0 && paper.shadowOffsetY > 0);
});

test("control radius respects pill flag and clamps to half height", () => {
    assert.equal(context.radiusForControl("tahoe", 32, false), 16);
    assert.equal(context.radiusForControl("material", 40, false), 20);
    assert.equal(context.radiusForControl("adwaita", 34, false), 9);
    assert.equal(context.radiusForControl("paper", 10, false), 5);
    assert.equal(context.radiusForControl("adwaita", 34, true), 17);
});

test("motion curves return valid cubic/spline arrays for all styles", () => {
    for (const style of ["adwaita", "material", "tahoe", "paper"]) {
        const std = context.standardCurve(style);
        const emp = context.emphasizedCurve(style);
        assert.ok(Array.isArray(std) && std.length >= 6 && std.length % 6 === 0);
        assert.ok(Array.isArray(emp) && emp.length >= 6 && emp.length % 6 === 0);
    }
});
