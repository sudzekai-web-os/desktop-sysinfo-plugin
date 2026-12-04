import QtQuick
import QtQuick.Layouts
import linctrl_desktop

ColumnLayout {
    id: root

    required property string label
    property var value

    Layout.fillWidth: true
    spacing: 2

    AppText {
        text: root.label
        elementStyle: Styles.currentTheme.text.muted
    }
    AppText {
        Layout.fillWidth: true
        text: String(root.value ?? "—")
        textFormat: Text.PlainText
        wrapMode: Text.Wrap
    }
}
