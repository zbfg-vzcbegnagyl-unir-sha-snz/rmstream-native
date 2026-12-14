pragma Singleton

import QtQuick
import net.asivery.AppLoad 1.0
import net.asivery.XoviMessageBroker 2.0

QtObject {
    id: controller

    property string state: "idle"
    readonly property bool running: state === "running"
    readonly property bool busy: state === "starting"
        || state === "stopping"

    property bool watching: false
    property bool releasing: false
    property var addresses: []
    readonly property string addressText: addresses.join("\n")	

    property AppLoadCoordinator coordinator: AppLoadCoordinator {
        onUnloading: {
            if (!controller.releasing)
                Qt.callLater(controller.verifyStatus);
        }
    }

    property XoviMessageBroker broker: XoviMessageBroker {
        listeningFor: []
    }

    property AppLoad endpoint: AppLoad {
        applicationID: "rmstream"

        onMessageReceived: (type, contents) => {
            switch (type) {
            case 0: {
                const fields = contents.split(",");
                const ready = fields[0];

                controller.addresses = [...new Set(
                    fields.slice(1)
                        .map(address => address.trim().replace(/^https?:\/\//, ""))
                        .filter(address => address.length > 0)
                )];

                if (ready === "true" || ready === "1") {
                    if (controller.state !== "stopping")
                        controller.markReady();
                }
                break;
            }
            case 1:
                if (controller.state !== "stopping")
                    controller.markReady();
                break;

            case 2:
                console.warn("[RMStreamNative]", contents);
                break;

            case 3:
                if (controller.state === "starting")
                    controller.sendInit();
                break;
            }
        }
    }

    // Retry only during native startup.
    property Timer retryTimer: Timer {
        interval: 500
        repeat: true
        running: controller.state === "starting"

        onTriggered: controller.sendInit()
    }

    // Bound the startup retry period.
    property Timer startupTimeout: Timer {
        interval: 10000
        repeat: false
        running: controller.state === "starting"

        onTriggered: {
            console.warn("[RMStreamNative] Startup timed out");
            controller.stop();
        }
    }

    // One-shot timeout following an unloading event.
    property Timer statusTimeout: Timer {
        interval: 1500
        repeat: false

        onTriggered: {
            console.log("[RMStreamNative] Backend unavailable");
            controller.state = "idle";
        }
    }

    function sendInit() {
        endpoint.sendMessage(
            100,
            broker.sendSimpleSignal(
                "framebuffer-spy$getConfigString", ""
            )
        );
    }

    function verifyStatus() {
        if (state !== "running" && state !== "stopping")
            return;

        statusTimeout.restart();
        sendInit();
    }

    function attachObserver() {
        if (!running)
            return;

        if (!watching) {
            coordinator.loadApplication("rmstream");
            watching = coordinator.loaded;
        }

        // Release the frontend without stopping the backend.
        if (coordinator.loaded) {
            releasing = true;

            try {
                coordinator.close();
            } finally {
                releasing = false;
            }
        }
    }

    function markReady() {
        statusTimeout.stop();
        state = "running";

        Qt.callLater(controller.attachObserver);
    }

    function start() {
        if (state !== "idle")
            return;

        statusTimeout.stop();
        state = "starting";

        coordinator.loadApplication("rmstream");
        watching = coordinator.loaded;

        if (!coordinator.loaded) {
            state = "idle";
            return;
        }

        sendInit();
    }

    function stop() {
        if (state === "idle" || state === "stopping")
            return;

        state = "stopping";
        endpoint.terminate();

        Qt.callLater(controller.verifyStatus);
    }

    function toggle() {
        if (busy || statusTimeout.running)
            return;

        if (running)
            stop();
        else
            start();
    }

    // One-time discovery of a pre-existing streaming session.
    function bootstrap() {
        const xhr = new XMLHttpRequest();

        xhr.onreadystatechange = function() {
            if (xhr.readyState === XMLHttpRequest.DONE
                && controller.state === "idle"
                && xhr.status === 200
                && xhr.responseText.includes(
                    "<title>RMStream</title>")) {
                controller.sendInit();
            }
        };

        xhr.open("GET", "http://127.0.0.1:3000/", true);
        xhr.send();
    }

    Component.onCompleted: bootstrap()

    onStateChanged: {
        if (state === "idle")
            addresses = [];

        console.log("[RMStreamNative] State:", state);
    }
}
