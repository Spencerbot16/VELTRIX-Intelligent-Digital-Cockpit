
import QtQuick
import "components"

Window {
    id: mainWindow

    visible: true
    width: 1920
    height: 720
    minimumWidth: 1280
    minimumHeight: 480

    title: "VELTRIX - Intelligent Digital Cockpit"
    color: "#080B12"

    VehicleSimulation {
        id: vehicleSimulation
    }

    Rectangle {
        anchors.fill: parent
        color: "#080B12"

        // HEADER
        Row {
            id: header

            anchors.top: parent.top
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 32

            height: 65
            spacing: 20

            Column {
                spacing: 5

                Text {
                    text: "VELTRIX"
                    color: "#EAF3FF"
                    font.pixelSize: 25
                    font.bold: true
                    font.letterSpacing: 5
                }

                Text {
                    text: "INTELLIGENT DIGITAL COCKPIT"
                    color: "#71869F"
                    font.pixelSize: 9
                    font.letterSpacing: 3
                }
            }

            Item {
                width: Math.max(10, parent.width - 760)
                height: 1
            }

            // HEADLIGHT CONTROLS
            LightingControls {
                lightingMode: vehicleSimulation.lightingMode

                onCycleRequested: {
                    vehicleSimulation.cycleHeadlights()
                }
            }

            // LIVE CLOCK
            Text {
                id: liveClock

                function updateTime() {
                    text = Qt.formatTime(new Date(), "hh:mm")
                }

                Component.onCompleted: updateTime()

                Timer {
                    interval: 1000
                    running: true
                    repeat: true
                    onTriggered: liveClock.updateTime()
                }

                color: "#EAF3FF"
                font.pixelSize: 20
                font.bold: true
            }


            // OUTSIDE TEMPERATURE
            Text {
                text: vehicleSimulation.outsideTemperature.toFixed(1) + "°C"
                color: "#91A5BD"
                font.pixelSize: 16
            }

            // SYSTEM STATUS
            Rectangle {
                width: 95
                height: 32
                radius: 16
                color: "#102A25"
                border.color: "#245B49"

                Text {
                    anchors.centerIn: parent
                    text: "SYSTEM ON"
                    color: "#55D6A1"
                    font.pixelSize: 10
                    font.bold: true
                }
            }
        }

        // THREE-ZONE COCKPIT
        Row {
            id: cockpit

            anchors.top: header.bottom
            anchors.bottom: footer.top
            anchors.left: parent.left
            anchors.right: parent.right

            anchors.leftMargin: 30
            anchors.rightMargin: 30
            anchors.topMargin: 12
            anchors.bottomMargin: 15

            spacing: 14

            // LEFT ZONE - SPEEDOMETER AND FUEL
            Rectangle {
                width: parent.width * 0.30
                height: parent.height

                radius: 18
                color: "#0D1521"
                border.color: "#1B2B3E"

                Column {
                    anchors.centerIn: parent
                    spacing: 12

                    Gauge {
                        width: Math.min(parent.parent.width * 0.85, 330)
                        height: width

                        label: "VEHICLE SPEED"
                        value: vehicleSimulation.speed
                        maximum: 260
                        unit: "km/h"
                        accent: "#42A5FF"
                    }

                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 30

                        // FUEL
                        Column {
                            spacing: 6

                            Text {
                                text: "FUEL LEVEL"
                                color: "#758BA4"
                                font.pixelSize: 10
                                font.letterSpacing: 2
                            }

                            Text {
                                text: vehicleSimulation.fuel.toFixed(1) + "%"

                                color: vehicleSimulation.lowFuel
                                       ? "#FF5C5C" : "#EAF3FF"

                                font.pixelSize: 21
                                font.bold: true
                            }

                            Text {
                                visible: vehicleSimulation.lowFuel
                                text: "LOW FUEL"
                                color: "#FF5C5C"
                                font.pixelSize: 10
                                font.bold: true
                                font.letterSpacing: 1
                            }
                        }

                        // RANGE
                        Column {
                            spacing: 6

                            Text {
                                text: "RANGE"
                                color: "#758BA4"
                                font.pixelSize: 10
                                font.letterSpacing: 2
                            }

                            Text {
                                text: Math.round(
                                    vehicleSimulation.fuel * 7.5
                                ) + " km"

                                color: "#EAF3FF"
                                font.pixelSize: 21
                                font.bold: true
                            }
                        }
                    }
                }
            }

            // CENTER ZONE - ROAD VISUALIZATION
            Rectangle {
                width: parent.width * 0.38
                height: parent.height

                radius: 18
                color: "#0D1521"
                border.color: "#1B2B3E"

                Column {
                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.top: parent.top
                    anchors.topMargin: 25
                    spacing: 8

                    Text {
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: "DRIVING ASSISTANCE"
                        color: "#8297B0"
                        font.pixelSize: 11
                        font.letterSpacing: 3
                    }

                    
                    // TURN INDICATORS AND HAZARD LIGHTS
                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 22

                        // LEFT INDICATOR
                        Rectangle {
                            width: 48
                            height: 36
                            radius: 7

                            color: vehicleSimulation.leftIndicatorActive
                                   && vehicleSimulation.indicatorFlashOn
                                   ? "#173D2E" : "#101A27"

                            border.color:
                                vehicleSimulation.leftIndicatorActive
                                ? "#286B4D" : "#26374A"

                            Text {
                                anchors.centerIn: parent
                                text: "◀"

                                color:
                                    vehicleSimulation.leftIndicatorActive
                                    && vehicleSimulation.indicatorFlashOn
                                    ? "#55F0A5" : "#52677F"

                                font.pixelSize: 23
                                font.bold: true
                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor

                                onClicked: {
                                    vehicleSimulation.setIndicator("LEFT")
                                }
                            }
                        }

                        
                        // HAZARD LIGHT BUTTON
                        Rectangle {
                            width: 75
                            height: 36
                            radius: 7

                            color: vehicleSimulation.hazardLightsActive
                                   && vehicleSimulation.indicatorFlashOn
                                   ? "#70252D" : "#25151B"

                            border.color:
                                vehicleSimulation.hazardLightsActive
                                ? "#FF5C5C" : "#65313A"

                            Canvas {
                                anchors.centerIn: parent
                                width: 25
                                height: 23

                                
                            onPaint: {
                            var ctx = getContext("2d")
                            ctx.clearRect(0, 0, width, height)

                        // White-filled triangle with red outline
                        ctx.beginPath()
                        ctx.moveTo(width / 2, 1)
                        ctx.lineTo(width - 1, height - 2)
                        ctx.lineTo(1, height - 2)
                        ctx.closePath()

                        ctx.fillStyle = "#FFFFFF"
                        ctx.fill()

                        ctx.lineWidth = 2.5
                        ctx.strokeStyle = "#E53945"
                        ctx.stroke()
                    }

                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor

                                onClicked: {
                                    vehicleSimulation.setHazardLights()
                                }
                            }
                        }


                        // RIGHT INDICATOR
                        Rectangle {
                            width: 48
                            height: 36
                            radius: 7

                            color: vehicleSimulation.rightIndicatorActive
                                   && vehicleSimulation.indicatorFlashOn
                                   ? "#173D2E" : "#101A27"

                            border.color:
                                vehicleSimulation.rightIndicatorActive
                                ? "#286B4D" : "#26374A"

                            Text {
                                anchors.centerIn: parent
                                text: "▶"

                                color:
                                    vehicleSimulation.rightIndicatorActive
                                    && vehicleSimulation.indicatorFlashOn
                                    ? "#55F0A5" : "#52677F"

                                font.pixelSize: 23
                                font.bold: true
                            }

                            MouseArea {
                                anchors.fill: parent
                                cursorShape: Qt.PointingHandCursor

                                onClicked: {
                                    vehicleSimulation.setIndicator("RIGHT")
                                }
                            }
                        }
                    }

                    


                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 22

                        Text {
                            text: "LANE ASSIST"
                            color: "#55D6A1"
                            font.pixelSize: 10
                        }

                        Text {
                            text: "● ADAPTIVE CRUISE"
                            color: "#55D6A1"
                            font.pixelSize: 10
                        }
                    }
                }

                // ROAD
                Rectangle {
                    id: road

                    anchors.horizontalCenter: parent.horizontalCenter
                    anchors.verticalCenter: parent.verticalCenter

                    width: parent.width * 0.72
                    height: parent.height * 0.58

                    color: "#172333"
                    radius: 12
                    clip: true

                    // LEFT LANE BOUNDARY
                    Rectangle {
                        anchors.left: parent.left
                        anchors.leftMargin: parent.width * 0.33

                        height: parent.height
                        width: 3

                        color: "#D5DFEA"
                        opacity: 0.65
                    }

                    // RIGHT LANE BOUNDARY
                    Rectangle {
                        anchors.right: parent.right
                        anchors.rightMargin: parent.width * 0.33

                        height: parent.height
                        width: 3

                        color: "#D5DFEA"
                        opacity: 0.65
                    }

                    // DASHED ROAD DIVIDER
                    Column {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.top: parent.top
                        anchors.bottom: parent.bottom
                        spacing: 13

                        Repeater {
                            model: 6

                            Rectangle {
                                width: 3
                                height: 24
                                color: "#91A5BD"
                                opacity: 0.7
                            }
                        }
                    }

                    // VEHICLE AHEAD
                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        y: parent.height * 0.20

                        width: 35
                        height: 55
                        radius: 8

                        color: "#42A5FF"
                        border.color: "#A7D4FF"
                        border.width: 1

                        Rectangle {
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: 5
                            anchors.horizontalCenter: parent.horizontalCenter

                            width: 20
                            height: 4
                            radius: 2

                            color: "#D9EEFF"
                        }
                    }

                    // OWN VEHICLE
                    Rectangle {
                        anchors.horizontalCenter: parent.horizontalCenter
                        anchors.bottom: parent.bottom
                        anchors.bottomMargin: 18

                        width: 48
                        height: 78
                        radius: 12

                        color: "#DCEBFA"
                        border.color: "#42A5FF"
                        border.width: 2

                        Rectangle {
                            anchors.top: parent.top
                            anchors.topMargin: 10
                            anchors.horizontalCenter: parent.horizontalCenter

                            width: 30
                            height: 24
                            radius: 5

                            color: "#263E58"
                        }

                        Rectangle {
                            anchors.bottom: parent.bottom
                            anchors.bottomMargin: 9
                            anchors.horizontalCenter: parent.horizontalCenter

                            width: 30
                            height: 17
                            radius: 4

                            color: "#263E58"
                        }
                    }
                }

                // GEAR AND SPEED LIMIT
                Row {
                    anchors.bottom: parent.bottom
                    anchors.bottomMargin: 12
                    anchors.horizontalCenter: parent.horizontalCenter

                    spacing: 65

                    Column {
                        spacing: 5

                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "GEAR"
                            color: "#758BA4"
                            font.pixelSize: 10
                            font.letterSpacing: 2
                        }

                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: vehicleSimulation.gear
                            color: "#FFFFFF"
                            font.pixelSize: 35
                            font.bold: true
                        }

                        // INTERACTIVE GEAR SELECTOR
                        Row {
                            anchors.horizontalCenter: parent.horizontalCenter
                            spacing: 6

                            Repeater {
                                model: vehicleSimulation.availableGears

                                delegate: Rectangle {
                                    id: gearButton

                                    required property string modelData

                                    width: 30
                                    height: 27
                                    radius: 5

                                    color: vehicleSimulation.gear === modelData
                                           ? "#173F62" : "#101A27"

                                    border.color:
                                        vehicleSimulation.gear === modelData
                                        ? "#42A5FF" : "#26374A"

                                    Text {
                                        anchors.centerIn: parent

                                        text: gearButton.modelData

                                        color:
                                            vehicleSimulation.gear
                                            === gearButton.modelData
                                            ? "#66B8FF" : "#8297B0"

                                        font.pixelSize: 12
                                        font.bold: true
                                    }

                                    MouseArea {
                                        anchors.fill: parent
                                        cursorShape: Qt.PointingHandCursor

                                        onClicked: {
                                            vehicleSimulation.setGear(
                                                gearButton.modelData
                                            )
                                        }
                                    }
                                }
                            }
                        }
                    }

                    Column {
                        spacing: 5

                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "SPEED LIMIT"
                            color: "#758BA4"
                            font.pixelSize: 10
                            font.letterSpacing: 2
                        }

                        Text {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: "100"
                            color: "#55D6A1"
                            font.pixelSize: 35
                            font.bold: true
                        }
                    }
                }
            }

            // RIGHT ZONE - TACHOMETER AND COOLANT
            Rectangle {
                width: parent.width * 0.30
                height: parent.height

                radius: 18
                color: "#0D1521"
                border.color: "#1B2B3E"

                Column {
                    anchors.centerIn: parent
                    spacing: 12

                    Gauge {
                        width: Math.min(parent.parent.width * 0.85, 330)
                        height: width

                        label: "ENGINE RPM"
                        value: vehicleSimulation.rpm
                        maximum: 8000
                        unit: "RPM x 1000"

                        displayValue:
                            (vehicleSimulation.rpm / 1000).toFixed(1)

                        accent: "#42A5FF"
                    }

                    Row {
                        anchors.horizontalCenter: parent.horizontalCenter
                        spacing: 30

                        // COOLANT
                        Column {
                            spacing: 6

                            Text {
                                text: "COOLANT"
                                color: "#758BA4"
                                font.pixelSize: 10
                                font.letterSpacing: 2
                            }

                            Text {
                                text: vehicleSimulation.coolant.toFixed(0) + "°C"

                                color: vehicleSimulation.coolantWarning
                                       ? "#FF5C5C" : "#EAF3FF"

                                font.pixelSize: 21
                                font.bold: true
                            }
                        }

                        // ENGINE STATUS
                        Column {
                            spacing: 6

                            Text {
                                text: "ENGINE"
                                color: "#758BA4"
                                font.pixelSize: 10
                                font.letterSpacing: 2
                            }

                            Text {
                                text: vehicleSimulation.coolantWarning
                                      ? "CHECK" : "NORMAL"

                                color: vehicleSimulation.coolantWarning
                                       ? "#FF5C5C" : "#55D6A1"

                                font.pixelSize: 18
                                font.bold: true
                            }
                        }
                    }
                }
            }
        }

        // FOOTER
        Row {
            id: footer

            anchors.bottom: parent.bottom
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.margins: 25

            height: 32

            Text {
                text: "VELTRIX  |  DEVELOPMENT BUILD"
                color: "#596D84"
                font.pixelSize: 10
                font.letterSpacing: 2
            }

            Item {
                width: Math.max(0, parent.width - 650)
                height: 1
            }

            // DRIVING MODE SELECTOR
            Row {
                spacing: 8

                Repeater {
                    model: ["COMFORT", "SPORT", "ECO"]

                    delegate: Rectangle {
                        id: modeButton

                        required property string modelData

                        width: 88
                        height: 27
                        radius: 6

                        color: vehicleSimulation.drivingMode === modelData
                               ? "#173451" : "#101A27"

                        border.color:
                            vehicleSimulation.drivingMode === modelData
                            ? "#42A5FF" : "#26374A"

                        Text {
                            anchors.centerIn: parent

                            text: modeButton.modelData

                            color:
                                vehicleSimulation.drivingMode
                                === modeButton.modelData
                                ? "#66B8FF" : "#8297B0"

                            font.pixelSize: 9
                            font.bold: true
                            font.letterSpacing: 1
                        }

                        MouseArea {
                            anchors.fill: parent
                            cursorShape: Qt.PointingHandCursor

                            onClicked: {
                                vehicleSimulation.setDrivingMode(
                                    modeButton.modelData
                                )
                            }
                        }
                    }
                }
            }

            Text {
                text: "ODO  " + vehicleSimulation.odometer.toFixed(1) + " km"
                color: "#596D84"
                font.pixelSize: 10
                font.letterSpacing: 2
            }
        }
    }
}
