
import QtQuick

Item {
    id: root

    property string label: "SPEED"
    property real value: 0
    property real maximum: 260
    property string unit: "km/h"
    property color accent: "#42A5FF"
    property string displayValue: Math.round(value).toString()

    implicitWidth: 300
    implicitHeight: 300

    Canvas {
        id: gaugeCanvas

        anchors.fill: parent

        onPaint: {
            var ctx = getContext("2d")
            var cx = width / 2
            var cy = height / 2
            var radius = Math.min(width, height) * 0.40

            var startAngle = Math.PI * 0.75
            var endAngle = Math.PI * 2.25
            var progress = Math.max(0, Math.min(1, root.value / root.maximum))

            ctx.clearRect(0, 0, width, height)

            // Background gauge track
            ctx.beginPath()
            ctx.arc(cx, cy, radius, startAngle, endAngle)
            ctx.lineWidth = 9
            ctx.strokeStyle = "#253449"
            ctx.lineCap = "round"
            ctx.stroke()

            // Active gauge arc
            ctx.beginPath()
            ctx.arc(
                cx,
                cy,
                radius,
                startAngle,
                startAngle + (endAngle - startAngle) * progress
            )
            ctx.lineWidth = 9
            ctx.strokeStyle = root.accent
            ctx.lineCap = "round"
            ctx.stroke()
        }
    }

    onValueChanged: gaugeCanvas.requestPaint()
    onMaximumChanged: gaugeCanvas.requestPaint()
    onAccentChanged: gaugeCanvas.requestPaint()

    Column {
        anchors.centerIn: parent
        spacing: 7

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.label
            color: "#91A5BD"
            font.pixelSize: 13
            font.letterSpacing: 3
            font.bold: true
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.displayValue
            color: "#F1F6FC"
            font.pixelSize: 58
            font.weight: Font.Light
        }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.unit
            color: root.accent
            font.pixelSize: 14
            font.letterSpacing: 2
        }
    }
}
