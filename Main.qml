import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import QtQuick.Window

ApplicationWindow {
    id: window

    visible: true
    width: 1280
    height: 720
    visibility: Window.FullScreen
    title: "SCARA Control"
    color: theme.background

    Theme {
        id: theme
    }

    property bool gripperClosed: false

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 24
        spacing: 16

        // MAIN AREA
        RowLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 20

            // ROBOT VISUALIZATION

            ColumnLayout {
                Layout.fillWidth: true

                Rectangle {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 40

                    color: theme.button
                    radius: theme.radius
                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 16

                        text: "ROBOT"
                        color: theme.text
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    Layout.preferredWidth: 600

                    color: theme.panel
                    radius: theme.radius

                    Canvas {
                        id: robotCanvas
                        anchors.fill: parent
                        anchors.margins: 20

                        property real j1: axisJ1.position
                        property real j2: axisJ2.position

                        onJ1Changed: requestPaint()
                        onJ2Changed: requestPaint()
                        onWidthChanged: requestPaint()
                        onHeightChanged: requestPaint()

                        onPaint: {
                            let ctx = getContext("2d");
                            ctx.reset();

                            // Grid
                            ctx.strokeStyle = "#35373B";
                            ctx.lineWidth = 1;

                            for (let x = 0; x < width; x += 25) {
                                ctx.beginPath();
                                ctx.moveTo(x, 0);
                                ctx.lineTo(x, height);
                                ctx.stroke();
                            }

                            for (let y = 0; y < height; y += 25) {
                                ctx.beginPath();
                                ctx.moveTo(0, y);
                                ctx.lineTo(width, y);
                                ctx.stroke();
                            }

                            let x0 = width / 2;
                            let y0 = height / 2;

                            let scale = Math.min(width, height) / 600;
                            let L1 = 120 * scale;
                            let L2 = 150 * scale;

                            let a1 = j1 * Math.PI / 180;
                            let a2 = (j1 + j2) * Math.PI / 180;

                            let x1 = x0 + L1 * Math.cos(a1);
                            let y1 = y0 - L1 * Math.sin(a1);

                            let x2 = x1 + L2 * Math.cos(a2);
                            let y2 = y1 - L2 * Math.sin(a2);

                            // Arm 1
                            ctx.lineCap = "round";
                            ctx.lineWidth = 24;
                            ctx.strokeStyle = "#92989E";
                            ctx.beginPath();
                            ctx.moveTo(x0, y0);
                            ctx.lineTo(x1, y1);
                            ctx.stroke();

                            // Arm 2
                            ctx.lineWidth = 18;
                            ctx.strokeStyle = "#C6CACF";
                            ctx.beginPath();
                            ctx.moveTo(x1, y1);
                            ctx.lineTo(x2, y2);
                            ctx.stroke();

                            // Joints
                            function joint(x, y, r, color) {
                                ctx.beginPath();
                                ctx.arc(x, y, r, 0, 2 * Math.PI);
                                ctx.fillStyle = color;
                                ctx.fill();
                            }

                            joint(x0, y0, 22, "#646A70");
                            joint(x1, y1, 13, "#646A70");
                            joint(x2, y2, 10, "#6599C4");
                        }
                    }
                }
            }

            // JOINT CONTROL PANEL

            ColumnLayout {
                Rectangle {
                    Layout.preferredWidth: 460
                    Layout.preferredHeight: 40

                    color: theme.button
                    radius: theme.radius
                    Label {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 16

                        text: "JOINT POSITION"
                        color: theme.text
                        font.pixelSize: 18
                    }
                }

                Rectangle {
                    Layout.preferredWidth: 460
                    Layout.fillHeight: true

                    color: theme.panel
                    radius: theme.radius

                    ColumnLayout {
                        anchors.fill: parent
                        anchors.margins: 20
                        spacing: 16

                        JointControl {
                            id: axisJ1
                            axisName: "J1"
                            Layout.fillWidth: true
                        }

                        JointControl {
                            id: axisJ2
                            axisName: "J2"
                            minimum: -180
                            maximum: 180
                            Layout.fillWidth: true
                        }

                        JointControl {
                            id: axisZ
                            axisName: "Z"
                            unit: " mm"
                            minimum: 0
                            maximum: 50
                            Layout.fillWidth: true
                        }

                        JointControl {
                            id: axisR
                            axisName: "R"
                            minimum: -180
                            maximum: 180
                            Layout.fillWidth: true
                        }

                        Item {
                            Layout.fillHeight: true
                        }

                        Button {
                            text: window.gripperClosed ? "Open gripper" : "Close gripper"

                            Layout.fillWidth: true
                            Layout.preferredHeight: 56

                            palette.buttonText: theme.text

                            background: Rectangle {
                                color: theme.button
                                radius: theme.radius
                            }

                            onClicked: window.gripperClosed = !window.gripperClosed
                        }
                    }
                }
            }
        }

        // SPEED CONTROL
        RowLayout {
            Layout.fillWidth: true

            Label {
                text: "Speed override"
                color: theme.secondaryText
                font.pixelSize: 18
            }

            Slider {
                id: speedSlider
                from: 5
                to: 100
                value: 25
                stepSize: 5

                Layout.fillWidth: true
                palette.highlight: theme.accent
            }

            Label {
                text: Math.round(speedSlider.value) + "%"
                color: theme.text
                font.pixelSize: 22
                Layout.preferredWidth: 65
            }
        }
    }
}
