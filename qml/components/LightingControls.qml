
import QtQuick

Item {
    id: root

    property string lightingMode: "OFF"
    signal cycleRequested()

    implicitWidth: 230
    implicitHeight: 55

    Row {
        anchors.centerIn: parent
        spacing: 12

        // PARKING LIGHT SYMBOL
        Item {
            width: 38
            height: 38

            Canvas {
                id: parkingCanvas
                anchors.fill: parent

                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)

                    ctx.strokeStyle =
                        root.lightingMode === "PARKING"
                        ? "#55D6A1" : "#52677F"

                    ctx.lineWidth = 2.4
                    ctx.lineCap = "round"

                    // Left lamp
                    ctx.beginPath()
                    ctx.moveTo(9, 11)
                    ctx.quadraticCurveTo(20, 11, 20, 19)
                    ctx.quadraticCurveTo(20, 27, 9, 27)
                    ctx.stroke()

                    // Right lamp
                    ctx.beginPath()
                    ctx.moveTo(29, 11)
                    ctx.quadraticCurveTo(18, 11, 18, 19)
                    ctx.quadraticCurveTo(18, 27, 29, 27)
                    ctx.stroke()

                    // Outer light rays
                    ctx.beginPath()
                    ctx.moveTo(5, 10)
                    ctx.lineTo(2, 7)
                    ctx.moveTo(5, 28)
                    ctx.lineTo(2, 31)
                    ctx.moveTo(33, 10)
                    ctx.lineTo(36, 7)
                    ctx.moveTo(33, 28)
                    ctx.lineTo(36, 31)
                    ctx.stroke()
                }
            }
        }

        // LOW BEAM SYMBOL
        Item {
            width: 38
            height: 38

            Canvas {
                id: lowBeamCanvas
                anchors.fill: parent

                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)

                    ctx.strokeStyle =
                        root.lightingMode === "LOW BEAM"
                        ? "#55D6A1" : "#52677F"

                    ctx.lineWidth = 2.4
                    ctx.lineCap = "round"

                    // Headlamp
                    ctx.beginPath()
                    ctx.moveTo(7, 10)
                    ctx.quadraticCurveTo(19, 10, 19, 19)
                    ctx.quadraticCurveTo(19, 28, 7, 28)
                    ctx.stroke()

                    // Downward light rays
                    ctx.beginPath()
                    ctx.moveTo(24, 11)
                    ctx.lineTo(35, 16)

                    ctx.moveTo(24, 18)
                    ctx.lineTo(35, 23)

                    ctx.moveTo(24, 25)
                    ctx.lineTo(35, 30)

                    ctx.stroke()
                }
            }
        }

        // HIGH BEAM SYMBOL
        Item {
            width: 38
            height: 38

            Canvas {
                id: highBeamCanvas
                anchors.fill: parent

                onPaint: {
                    var ctx = getContext("2d")
                    ctx.clearRect(0, 0, width, height)

                    ctx.strokeStyle =
                        root.lightingMode === "HIGH BEAM"
                        ? "#42A5FF" : "#52677F"

                    ctx.lineWidth = 2.4
                    ctx.lineCap = "round"

                    // Headlamp
                    ctx.beginPath()
                    ctx.moveTo(7, 10)
                    ctx.quadraticCurveTo(19, 10, 19, 19)
                    ctx.quadraticCurveTo(19, 28, 7, 28)
                    ctx.stroke()

                    // Horizontal light rays
                    ctx.beginPath()
                    ctx.moveTo(24, 11)
                    ctx.lineTo(36, 11)

                    ctx.moveTo(24, 19)
                    ctx.lineTo(36, 19)

                    ctx.moveTo(24, 27)
                    ctx.lineTo(36, 27)

                    ctx.stroke()
                }
            }
        }

        // LIGHTING MODE CONTROL
        Rectangle {
            width: 88
            height: 36
            radius: 6

            color: "#101A27"

            border.color:
                root.lightingMode === "HIGH BEAM"
                ? "#42A5FF"
                : root.lightingMode === "OFF"
                  ? "#26374A" : "#286B4D"

            Text {
                anchors.centerIn: parent

                text: root.lightingMode

                color:
                    root.lightingMode === "HIGH BEAM"
                    ? "#42A5FF"
                    : root.lightingMode === "OFF"
                      ? "#8297B0" : "#55D6A1"

                font.pixelSize: 8
                font.bold: true
                font.letterSpacing: 0.5
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor

                onClicked: root.cycleRequested()
            }
        }
    }

    // Refresh symbols whenever lighting mode changes
    onLightingModeChanged: {
        parkingCanvas.requestPaint()
        lowBeamCanvas.requestPaint()
        highBeamCanvas.requestPaint()
    }

    Component.onCompleted: {
        parkingCanvas.requestPaint()
        lowBeamCanvas.requestPaint()
        highBeamCanvas.requestPaint()
    }
}
