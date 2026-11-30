

\# VELTRIX — Intelligent Digital Cockpit



An independently developed automotive digital instrument cluster built with C++20, Qt 6 and QML.



VELTRIX aims to recreate the experience of a modern German automotive digital cockpit, combining real-time vehicle visualizations, interactive driving modes and an extensible instrument cluster interface.



\## Current Features



\- Three-zone digital instrument cluster layout

\- Live speedometer visualization

\- Engine RPM / tachometer visualization

\- Interactive Comfort, Sport and Eco driving modes

\- Simulated vehicle speed and RPM behaviour

\- Dynamic fuel consumption simulation

\- Fuel-based estimated driving range

\- Simulated coolant temperature

\- Simulated outside temperature

\- Live digital clock

\- Dynamic odometer accumulation

\- Low-fuel warning indication

\- Coolant warning logic

\- Road and vehicle visualization



\## Technology Stack



\- C++20

\- Qt 6

\- Qt Quick

\- QML

\- CMake

\- Microsoft Visual Studio Build Tools 2022

\- Git and GitHub



\## Project Structure



```text

VELTRIX/

├── assets/

│   ├── fonts/

│   ├── icons/

│   └── images/

├── docs/

├── qml/

│   ├── components/

│   │   ├── Gauge.qml

│   │   └── VehicleSimulation.qml

│   ├── screens/

│   ├── themes/

│   └── Main.qml

├── src/

│   ├── core/

│   ├── simulation/

│   ├── vehicle/

│   └── main.cpp

├── tests/

├── CMakeLists.txt

├── .gitignore

└── README.md

```



\## Build Requirements



\- Windows 10/11

\- Qt 6.12.1 (MSVC 2022 64-bit kit)

\- Visual Studio Build Tools 2022 with C++ workload

\- CMake 3.21 or newer

\- Git



\## Build Instructions



Open a Visual Studio 2022 Developer Command Prompt or CMD with the MSVC environment initialized.



```cmd

cd /d C:\\ROHAN\\VELTRIX



call "C:\\Program Files (x86)\\Microsoft Visual Studio\\2022\\BuildTools\\VC\\Auxiliary\\Build\\vcvars64.bat"



set QTDIR=C:\\Qt\\6.12.1\\msvc2022\_64

set PATH=%QTDIR%\\bin;%PATH%



cmake -S . -B build -G "Visual Studio 17 2022" -A x64 -DCMAKE\_PREFIX\_PATH="%QTDIR%"



cmake --build build --config Debug

```



Run the application:



```cmd

build\\Debug\\veltrix.exe

```



\## Development Roadmap



\- \[x] Project foundation and build configuration

\- \[x] Three-zone digital cockpit interface

\- \[x] Vehicle simulation

\- \[x] Interactive driving modes

\- \[x] Live vehicle readings and odometer

\- \[ ] Interactive gear selector and vehicle controls

\- \[ ] Turn indicators, headlights and hazard lights

\- \[ ] Animated road and navigation visualization

\- \[ ] ADAS visualization

\- \[ ] Petrol, diesel, hybrid and EV profiles

\- \[ ] Vehicle diagnostics and warning history

\- \[ ] Driver personalization and themes

\- \[ ] Automated testing and optimization

\- \[ ] VELTRIX v1.0.0 release



\## Important Notice



VELTRIX is currently a desktop-based automotive instrument cluster simulation and HMI prototype.



Vehicle readings, driving behaviour, road visualization and warnings are simulated. The application is not currently connected to a real vehicle ECU, CAN bus, GPS receiver or ADAS hardware.



It is not intended for use as a real vehicle safety system.



\## Project Philosophy



VELTRIX is being developed independently, with its own source code, architecture and interface design. Existing automotive digital cockpits are used only as general design inspiration.



\---



\*\*Project:\*\* VELTRIX — Intelligent Digital Cockpit  

\*\*Version:\*\* 1.0.0 (Development)  

\*\*Language:\*\* C++20 / QML



