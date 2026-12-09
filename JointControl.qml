
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

RowLayout {
    id: root

    property string axisName: "J1"
    property string unit: "°"
    property real position: 0
    property real minimum: -75
    property real maximum: 75
    property real step: 5

    Theme { id: theme }

    spacing: 12

    Label {
        text: root.axisName
        color: theme.text
        font.pixelSize: 22
        Layout.preferredWidth: 40
    }

    Item {
        Layout.fillWidth: true
    }

    Button {
        text: "−"
        Layout.preferredWidth: 72
        Layout.preferredHeight: 56
        font.pixelSize: 26

        background: Rectangle {
            color: parent.down ? theme.accent : theme.button
            radius: theme.radius
            border.color: theme.border
        }

        palette.buttonText: theme.text

        onClicked: root.position = Math.max(
            root.minimum, root.position - root.step
        )
    }

    Label {
        text: root.position.toFixed(1) + root.unit
        color: theme.text
        font.pixelSize: 22
        horizontalAlignment: Text.AlignHCenter
        Layout.preferredWidth: 100
    }

    Button {
        text: "+"
        Layout.preferredWidth: 72
        Layout.preferredHeight: 56
        font.pixelSize: 26

        background: Rectangle {
            color: parent.down ? theme.accent : theme.button
            radius: theme.radius
            border.color: theme.border
        }

        palette.buttonText: theme.text

        onClicked: root.position = Math.min(
            root.maximum, root.position + root.step
        )
    }
}
