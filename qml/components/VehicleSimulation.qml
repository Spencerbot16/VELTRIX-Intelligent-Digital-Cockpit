
import QtQuick

Item {
    id: simulation

    visible: false
    width: 0
    height: 0

    // Vehicle readings
    property real speed: 86
    property real rpm: 2400
    property real fuel: 72
    // Odometer
    property real odometer: 24850.0
    property real coolant: 90
    property real outsideTemperature: 24

    // Simulation targets
    property real targetSpeed: 86
    property real targetRpm: 2400
    property real targetCoolant: 90
    property real targetOutsideTemperature: 24

    // Vehicle state
    property string drivingMode: "COMFORT"
    property bool highPhase: false
    property bool running: true

    // Warning states
    readonly property bool lowFuel: fuel <= 15
    readonly property bool coolantWarning: coolant >= 105

    // Set driving behaviour
    function applyDrivingMode() {
        if (drivingMode === "SPORT") {
            targetSpeed = highPhase ? 140 : 90
            targetRpm = highPhase ? 4200 : 2600
        } else if (drivingMode === "ECO") {
            targetSpeed = highPhase ? 95 : 55
            targetRpm = highPhase ? 2300 : 1500
        } else {
            targetSpeed = highPhase ? 110 : 65
            targetRpm = highPhase ? 3100 : 1900
        }
    }

    // Change driving mode safely
    function setDrivingMode(mode) {
        if (mode !== "COMFORT"
                && mode !== "SPORT"
                && mode !== "ECO") {
            return
        }

        drivingMode = mode
        applyDrivingMode()
    }

    // Smooth simulation updates
    Timer {
        interval: 50
        running: simulation.running
        repeat: true

        onTriggered: {
            simulation.speed +=
                (simulation.targetSpeed - simulation.speed) * 0.035

            simulation.rpm +=
                (simulation.targetRpm - simulation.rpm) * 0.045

            simulation.outsideTemperature +=
                (simulation.targetOutsideTemperature
                 - simulation.outsideTemperature) * 0.02

            simulation.coolant +=
                (simulation.targetCoolant
                 - simulation.coolant) * 0.02

            // Accumulate travelled distance
            simulation.odometer +=
                simulation.speed * 0.05 / 3600     

            // Simulated fuel consumption while moving
            if (simulation.speed > 1 && simulation.fuel > 0) {
                simulation.fuel = Math.max(
                    0,
                    simulation.fuel - 0.0005
                )
            }
        }
    }

    // Simulated driving and environmental cycle
    Timer {
        interval: 5000
        running: simulation.running
        repeat: true

        onTriggered: {
            simulation.highPhase = !simulation.highPhase
            simulation.applyDrivingMode()

            simulation.targetOutsideTemperature =
                22 + Math.random() * 7

            simulation.targetCoolant =
                88 + Math.random() * 5
        }
    }
}
