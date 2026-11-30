
cmake_minimum_required(VERSION 3.21)

project(VELTRIX
    VERSION 1.0.0
    DESCRIPTION "VELTRIX Intelligent Digital Cockpit"
    LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

set(CMAKE_AUTOMOC ON)

find_package(Qt6 6.12 REQUIRED COMPONENTS Quick)
qt_policy(SET QTP0001 NEW)
qt_policy(SET QTP0004 NEW)

qt_add_executable(veltrix
    src/main.cpp
)

qt_add_qml_module(veltrix
    URI Veltrix
    VERSION 1.0
    QML_FILES
        qml/Main.qml
        qml/components/Gauge.qml
        qml/components/VehicleSimulation.qml
        qml/components/LightingControls.qml
)

target_link_libraries(veltrix
    PRIVATE
        Qt6::Quick
)

set_target_properties(veltrix PROPERTIES
    WIN32_EXECUTABLE TRUE
)
