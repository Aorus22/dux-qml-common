pragma Singleton
pragma ComponentBehavior: Bound

import QtQuick
import Quickshell
import Quickshell.Widgets
import "IconUrl.js" as IconUrl

Singleton {
    id: root

    readonly property int budgetBytes: 4 * 1024 * 1024
    property var _idle: ({})
    property var _idleKeys: []
    property int _idleBytes: 0

    Item {
        id: shelf
    }

    function isDestroyable(item) {
        try {
            return !!item && typeof item.destroy === "function";
        } catch (error) {
            return false;
        }
    }

    function itemBytes(item) {
        try {
            return Math.max(0, Number(item?.poolBytes) || 0);
        } catch (error) {
            return 0;
        }
    }

    function removeIdleKey(key) {
        for (let i = _idleKeys.length - 1; i >= 0; i--) {
            if (_idleKeys[i] === key)
                _idleKeys.splice(i, 1);
        }
    }

    function destroyIfPossible(item) {
        if (!isDestroyable(item))
            return;
        try {
            item.destroy();
        } catch (error) {
            console.warn("IconImagePool: ignored an already-invalid icon during cleanup");
        }
    }

    Component {
        id: imageComponent

        IconImage {
            required property string poolKey
            required property int poolSize
            property int poolBytes: 0

            anchors.fill: parent
            backer.sourceSize: Qt.size(poolSize, poolSize)
            mipmap: true
            asynchronous: true
            visible: status === Image.Ready
        }
    }

    function acquire(slot, key, source, size) {
        let item = _idle[key];
        if (item && !isDestroyable(item)) {
            delete _idle[key];
            removeIdleKey(key);
            _idleBytes = Math.max(0, _idleBytes - itemBytes(item));
            item = null;
        }
        if (item) {
            delete _idle[key];
            removeIdleKey(key);
            _idleBytes = Math.max(0, _idleBytes - itemBytes(item));
        } else {
            item = imageComponent.createObject(shelf, {
                poolKey: key,
                poolSize: size,
                source: source
            });
        }
        if (!item)
            return null;
        item.parent = slot;
        return item;
    }

    function release(item) {
        if (!item)
            return;
        let key = "";
        try {
            key = item.poolKey || "";
        } catch (error) {
            destroyIfPossible(item);
            return;
        }
        if (!key) {
            destroyIfPossible(item);
            return;
        }
        if (_idle[key] === item)
            return;
        if (_idle[key] && !isDestroyable(_idle[key])) {
            _idleBytes = Math.max(0, _idleBytes - itemBytes(_idle[key]));
            delete _idle[key];
            removeIdleKey(key);
        }
        if (!isDestroyable(item))
            return;
        item.parent = shelf;
        if (_idle[item.poolKey]) {
            destroyIfPossible(item);
            return;
        }
        item.poolBytes = IconUrl.shelfBytes(String(item.source), item.poolSize, _appPixelRatio());
        _idle[item.poolKey] = item;
        _idleKeys.push(item.poolKey);
        _idleBytes += item.poolBytes;
        while (_idleBytes > budgetBytes && _idleKeys.length > 0) {
            const key = _idleKeys.shift();
            const old = _idle[key];
            delete _idle[key];
            _idleBytes = Math.max(0, _idleBytes - itemBytes(old));
            destroyIfPossible(old);
        }
    }

    function _appPixelRatio() {
        let ratio = 1;
        const screens = Quickshell.screens;
        for (let i = 0; i < screens.length; i++)
            ratio = Math.max(ratio, screens[i].devicePixelRatio);
        return ratio;
    }
}
