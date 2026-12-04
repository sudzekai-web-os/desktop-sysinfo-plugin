import QtQuick
import QtQuick.Layouts
import linctrl_desktop

AppCard {
    id: root
    required property string title
    required property string glyph
    default property alias content: body.data

    contentItem: ColumnLayout {
        spacing: 12
        RowLayout {
            Layout.fillWidth: true
            spacing: 8
            AppIconText {
                text: root.glyph
                elementStyle: Styles.currentTheme.iconText.primary
            }
            AppSubHeading {
                Layout.fillWidth: true
                text: root.title
                textFormat: Text.PlainText
                wrapMode: Text.Wrap
            }
        }
        ColumnLayout {
            id: body
            Layout.fillWidth: true
            spacing: 9
        }
    }
}
