import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import Niri
import qs.Theme as Theme
import Quickshell.Services.UPower

PanelWindow {
    id: root

    color: "transparent"

    margins {
        right: 10
        bottom: 10
        left: 10
    }

    anchors {
        bottom: true
    }

    BackgroundEffect.blurRegion: Region {
        item: panel
        radius: panel.radius
    }

    implicitWidth: root.screen ? Math.round(root.screen.width * 0.60) : 0
    implicitHeight: root.screen ? Math.round(root.screen.height * 0.045) : 0

    property color surfaceColor: Qt.alpha(Theme.Matugen.md3.surface, 0.92)
    property color foregroundColor: Theme.Matugen.md3.on_surface
    property color primaryColor: Theme.Matugen.md3.primary

    property string fontFamily: "Iosevka Nerd Font"
    property int fontSize: 14

    Item {
        Niri {
            id: niri

            Component.onCompleted: connect()

            onConnected: {
                console.log("Niri IPC Loaded!");
                niri.workspaces.maxCount = 9;
            }

            onErrorOccurred: function (error) {
                console.error("Connection error:", error);
            }
        }
    }

    Rectangle {
        id: panel

        anchors.fill: parent

        color: root.surfaceColor
        radius: 15

        RowLayout {
            anchors.fill: parent
            anchors.margins: 8

            Repeater {
                model: niri.workspaces

                Rectangle {
                    id: workspacesbutton
                    property bool isActive: model.isActive

                    color: isActive ? root.primaryColor : "transparent"

                    Layout.fillHeight: true
                    Layout.preferredWidth: height

                    radius: panel.radius * (height / panel.height)

                    Text {
                        text: niri.workspaces.indexOfId(model.id) + 1
                        color: isActive ? "#000000" : root.foregroundColor
                        anchors.centerIn: parent
                        renderType: Text.NativeRendering

                        font {
                            family: root.fontFamily
                            pixelSize: root.fontSize
                            weight: root.fontWeight
                        }
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: niri.focusWorkspaceById(model.id)
                        cursorShape: Qt.PointingHandCursor
                    }
                }
            }

            Item {
                Layout.fillWidth: true
            }

            Rectangle {
                id: keyboardindicator
                property bool isHovered: kbMouse.containsMouse

                readonly property string activeLayoutName: niri.keyboardLayouts.names[niri.keyboardLayouts.currentIndex] ?? ""

                readonly property color invertedTextColor: {
                    const bg = Qt.color(root.primaryColor);
                    const luminance = 0.2126 * bg.r + 0.7152 * bg.g + 0.0722 * bg.b;
                    return luminance > 0.5 ? "#000000" : "#ffffff";
                }

                color: keyboardindicator.isHovered ? root.primaryColor : "transparent"

                Behavior on color {
                    ColorAnimation {
                        duration: 120
                    }
                }

                Layout.fillHeight: true
                Layout.rightMargin: 5
                Layout.preferredWidth: height

                radius: panel.radius * (height / panel.height)

                Text {
                    text: {
                        const name = keyboardindicator.activeLayoutName;
                        if (name === "")
                            return "--";
                        if (name.includes("English"))
                            return "EN";
                        if (name.includes("Thai"))
                            return "TH";
                        return name.slice(0, 2).toUpperCase();
                    }
                    color: keyboardindicator.isHovered ? keyboardindicator.invertedTextColor : root.foregroundColor
                    anchors.centerIn: parent
                    renderType: Text.NativeRendering

                    Behavior on color {
                        ColorAnimation {
                            duration: 120
                        }
                    }

                    font {
                        family: root.fontFamily
                        pixelSize: root.fontSize
                    }
                }

                MouseArea {
                    id: kbMouse
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onClicked: niri.switchKeyboardLayoutNext()
                }
            }

            Item {
                id: batteryIcon

                visible: UPower.displayDevice.ready && UPower.displayDevice.isPresent

                Layout.preferredWidth: 33
                Layout.preferredHeight: 16
                Layout.rightMargin: 10

                readonly property real batteryPercentage: UPower.displayDevice.percentage * 100

                readonly property bool isCharging: UPower.displayDevice.state === UPowerDeviceState.Charging

                Rectangle {
                    id: batteryIndicator

                    width: 28
                    height: 16

                    anchors.left: parent.left
                    anchors.verticalCenter: parent.verticalCenter

                    radius: panel.radius * (height / panel.height)
                    color: Qt.alpha("#ffffff", 0.50)
                    clip: true

                    Rectangle {
                        id: batteryFill

                        width: batteryIndicator.width * batteryIcon.batteryPercentage / 100
                        height: parent.height
                        radius: batteryIndicator.radius

                        color: Qt.alpha(batteryIcon.isCharging ? "#7CFC00" : batteryIcon.batteryPercentage <= 20 ? "#ff4444" : "#ffffff", 0.85)
                        Behavior on width {
                            NumberAnimation {
                                duration: 200
                            }
                        }

                        Behavior on color {
                            ColorAnimation {
                                duration: 150
                            }
                        }
                    }

                    Text {
                        anchors.fill: parent

                        horizontalAlignment: Text.AlignHCenter
                        verticalAlignment: Text.AlignVCenter

                        text: Math.round(batteryIcon.batteryPercentage)
                        color: "#000000"
                        renderType: Text.NativeRendering

                        font {
                            family: root.fontFamily
                            pixelSize: root.fontSize - 2
                        }
                    }
                }

                Rectangle {
                    id: batteryTerminal

                    width: 2
                    height: 8

                    anchors.left: batteryIndicator.right
                    anchors.leftMargin: 2
                    anchors.verticalCenter: batteryIndicator.verticalCenter

                    radius: panel.radius * (height / panel.height)
                    color: batteryIndicator.color
                }
            }

            Text {
                id: clock

                text: Qt.formatDateTime(new Date(), "dddd hh:mm AP")
                color: root.foregroundColor
                renderType: Text.NativeRendering

                Layout.rightMargin: 10
                Layout.leftMargin: 10

                font {
                    family: root.fontFamily
                    pixelSize: root.fontSize
                }

                Timer {
                    interval: 1000
                    running: true
                    repeat: true

                    onTriggered: {
                        clock.text = Qt.formatDateTime(new Date(), "dddd hh:mm AP");
                    }
                }
            }
        }
    }
}
