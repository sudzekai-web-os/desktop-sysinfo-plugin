import QtQuick
import linctrl_desktop

QtObject {
    id: root
    property var webClient: null

    property var snapshot: null
    property real latencyMs: -1
    readonly property bool busy: information.busy || ping.busy
    readonly property string error: information.error
    readonly property string pingError: ping.error

    property AppRequest informationRequest: AppRequest { webClient: root.webClient; id: information }
    property AppRequest pingRequest: AppRequest { webClient: root.webClient; id: ping }

    function refresh() {
        if (busy)
            return

        latencyMs = -1
        const started = Date.now()
        ping.send("GET", "/sysinfo/ping", null, () => root.latencyMs = Math.max(0, Date.now() - started))
        information.send("GET", "/sysinfo/info", null, data => root.snapshot = data)
    }
}
