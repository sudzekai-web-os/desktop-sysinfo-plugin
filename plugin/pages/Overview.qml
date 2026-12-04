import QtQuick
import QtQuick.Controls.Basic
import QtQuick.Layouts
import linctrl_desktop
import "../api"
import "../components"
import "../SystemPresentation.js" as Display

ColumnLayout {
    id: root
    property var webClient: null

    spacing: 10
    readonly property var snapshot: client.snapshot

    SysinfoClient { id: client; webClient: root.webClient }

    Component.onCompleted: client.refresh()

    RowLayout {
        Layout.fillWidth: true
        AppButton {
            text: "Обновить"
            elementStyle: Styles.currentTheme.button.secondary
            enabled: !client.busy
            onClicked: client.refresh()
        }
        AppText {
            Layout.fillWidth: true
            text: "Задержка HTTP: " + Display.latency(client.latencyMs, client.pingError)
            elementStyle: Styles.currentTheme.text.muted
            wrapMode: Text.Wrap
        }
    }
    AppText {
        Layout.fillWidth: true
        visible: client.pingError.length > 0
        text: client.pingError
        textFormat: Text.PlainText
        wrapMode: Text.Wrap
    }

    AppText {
        Layout.fillWidth: true
        visible: text !== ""
        text: client.error || (!root.snapshot && client.busy ? "Получение сведений…" : "")
        textFormat: Text.PlainText
        wrapMode: Text.Wrap
    }

    ScrollView {
        id: scroll
        Layout.fillWidth: true
        Layout.fillHeight: true
        visible: root.snapshot !== null
        contentWidth: availableWidth
        clip: true

        ColumnLayout {
            width: scroll.availableWidth
            spacing: 10

            GridLayout {
                Layout.fillWidth: true
                columns: width >= 620 ? 2 : 1
                columnSpacing: 10
                rowSpacing: 10

                InfoCard {
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    Layout.alignment: Qt.AlignTop
                    title: "Сервер"
                    glyph: "\uF52C"

                    InfoField { label: "Название"; value: root.snapshot?.hostName }
                    InfoField { label: "Операционная система"; value: root.snapshot?.operatingSystem }
                    InfoField { label: "Архитектура"; value: root.snapshot?.architecture }
                    InfoField { label: "Время работы"; value: Display.uptime(root.snapshot?.uptimeSeconds) }
                }

                InfoCard {
                    Layout.fillWidth: true
                    Layout.preferredWidth: 1
                    Layout.alignment: Qt.AlignTop
                    title: "Процессор и графика"
                    glyph: "\uF2D6"

                    InfoField { label: "Процессор"; value: root.snapshot?.processor?.name }
                    InfoField { label: "Логических процессоров"; value: root.snapshot?.processor?.logicalProcessors }
                    InfoField {
                        visible: !!root.snapshot?.graphicsAdapters?.length
                        label: "Видеопроцессоры"
                        value: Array.from(root.snapshot?.graphicsAdapters || []).join("\n")
                    }
                }
            }

            InfoCard {
                Layout.fillWidth: true
                title: "Оперативная память"
                glyph: "\uF6E3"

                CapacityBar {
                    visible: root.snapshot?.memory != null
                    capacity: root.snapshot?.memory
                }
                AppText {
                    visible: root.snapshot?.memory == null
                    text: "Нет сведений об оперативной памяти."
                    elementStyle: Styles.currentTheme.text.muted
                }
            }

            InfoCard {
                Layout.fillWidth: true
                title: "Локальные диски"
                glyph: "\uF6F9"

                Repeater {
                    model: root.snapshot?.storage || []
                    delegate: CapacityBar {
                        required property var modelData

                        label: modelData.name
                        capacity: modelData.capacity
                    }
                }
                AppText {
                    visible: !root.snapshot?.storage?.length
                    text: "Локальные диски не обнаружены."
                    elementStyle: Styles.currentTheme.text.muted
                }
            }
        }
    }
}
