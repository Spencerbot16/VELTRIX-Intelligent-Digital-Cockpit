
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
    property string gear: "D"
    property bool highPhase: false
    property bool running: true
   
    // Vehicle lighting states
    property string lightingMode: "OFF"

    readonly property var availableLightingModes: [
    "OFF",
    "PARKING",
    "LOW BEAM",
    "HIGH BEAM"
]
    
    // Turn indicator states
    property bool leftIndicatorActive: false
    property bool rightIndicatorActive: false
    property bool indicatorFlashOn: false
    property bool hazardLightsActive: false

    // Available transmission gears
    readonly property var availableGears: ["P", "R", "N", "D"]

    // Warning states
    readonly property bool lowFuel: fuel <= 15
    readonly property bool coolantWarning: coolant >= 105

    // Change transmission gear
    function setGear(selectedGear) {
        if (availableGears.indexOf(selectedGear) === -1) {
            return
        }

        gear = selectedGear

        if (gear === "P" || gear === "N") {
            targetSpeed = 0
            targetRpm = 850
        } else if (gear === "R") {
            targetSpeed = 15
            targetRpm = 1400
        } else if (gear === "D") {
            applyDrivingMode()
        }
    }

    // Cycle through vehicle lighting modes
function cycleHeadlights() {
    var currentIndex =
        availableLightingModes.indexOf(lightingMode)

    var nextIndex =
        (currentIndex + 1) % availableLightingModes.length

    lightingMode = availableLightingModes[nextIndex]
}

    // Control turn indicators
function setIndicator(side) {
    if (side !== "LEFT" && side !== "RIGHT") {
        return
    }

    // Selecting a direction cancels hazard mode
    if (hazardLightsActive) {
        hazardLightsActive = false
        leftIndicatorActive = (side === "LEFT")
        rightIndicatorActive = (side === "RIGHT")
        return
    }

    if (side === "LEFT") {
        leftIndicatorActive = !leftIndicatorActive
        rightIndicatorActive = false
    } else {
        rightIndicatorActive = !rightIndicatorActive
        leftIndicatorActive = false
    }

    if (!leftIndicatorActive && !rightIndicatorActive) {
        indicatorFlashOn = false
    }
}

// Toggle hazard lights
function setHazardLights() {
    hazardLightsActive = !hazardLightsActive

    leftIndicatorActive = hazardLightsActive
    rightIndicatorActive = hazardLightsActive

    if (!hazardLightsActive) {
        indicatorFlashOn = false
    }
}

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

        if (gear === "D") {
            applyDrivingMode()
        }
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
            if (simulation.gear === "D") {
                simulation.highPhase = !simulation.highPhase
                simulation.applyDrivingMode()

            } else if (simulation.gear === "R") {
                simulation.targetSpeed = 15
                simulation.targetRpm = 1400

            } else {
                simulation.targetSpeed = 0
                simulation.targetRpm = 850
            }

            simulation.targetOutsideTemperature =
                22 + Math.random() * 7

            simulation.targetCoolant =
                88 + Math.random() * 5
        }
    }

    // Turn indicator flashing
    Timer {
        interval: 500

        running: simulation.running &&
         (simulation.leftIndicatorActive ||
          simulation.rightIndicatorActive ||
          simulation.hazardLightsActive)
        
        repeat: true

        onTriggered: {
            simulation.indicatorFlashOn =
                !simulation.indicatorFlashOn
        }
    }
}
