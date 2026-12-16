# Developing a Mass Spring Damper App using MVC Architecture and Simulink

[![View Mass Spring Damper MVC App on File Exchange](readme/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/184017-mass-spring-damper-mvc-app)
[![Open in MATLAB Online](readme/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=MATLAB-Graphics-and-App-Building/mass-spring-damper-mvc-app&project=matlab.toml&file=tbx/simmvc/apps/MassSpringDamperApp.mlapp&focus=true)
[![Mass Spring Damper App Actions](https://github.com/MATLAB-Graphics-and-App-Building/mass-spring-damper-mvc-app/actions/workflows/simmvc-ci.yml/badge.svg)](https://github.com/MATLAB-Graphics-and-App-Building/mass-spring-damper-mvc-app/actions/workflows/simmvc-ci.yml)

This repository contains the MATLAB® code for the article [Developing a Mass Spring Damper App using MVC Architecture and Simulink](). The article provides a short guide for developing a MATLAB app to control and simulate a Simulink® model. The app is built using the [model-view-controller](https://github.com/mathworks/matlab-model-view-controller) (MVC) architecture and can be deployed as a web app using [Simulink Compiler](https://www.mathworks.com/products/simulink-compiler.html)&trade;.

![](readme/App.png)

## Installation and Getting Started

The examples are provided as a [MATLAB toolbox](https://www.mathworks.com/help/matlab/matlab_prog/create-and-share-custom-matlab-toolboxes.html).

1. Download the latest toolbox file ([`Mass_Spring_Damper_MVC_App.mltbx`](https://github.com/MATLAB-Graphics-and-App-Building/mass-spring-damper-mvc-app/releases/latest/download/Mass_Spring_Damper_MVC_App.mltbx)), or an earlier version from the [Releases](https://github.com/MATLAB-Graphics-and-App-Building/mass-spring-damper-mvc-app/releases) section on GitHub.
2. Double-click on the toolbox installer (the `Mass_Spring_Damper_MVC_App.mltbx` file) to install the toolbox.
3. Verify the toolbox installation by entering `>> ver simmvc` at the MATLAB command line.
4. Launch the app by entering `>> MassSpringDamperApp` at the MATLAB command line.

### [MathWorks&reg;](https://www.mathworks.com) Product Requirements

The installed toolbox requires MATLAB R2026b or a later release.

- [MATLAB&reg;](https://www.mathworks.com/products/matlab.html)
- [Simulink&reg;](https://www.mathworks.com/products/simulink.html)

Deploying the app as a web app also requires:

- [MATLAB Compiler&trade;](https://www.mathworks.com/products/compiler.html)
- [Simulink Compiler&trade;](https://www.mathworks.com/products/simulink-compiler.html)

### Building from Source

Clone or download this repository and open `matlab.toml` in MATLAB
R2026b or later. The build also requires [MATLAB Test&trade;](https://www.mathworks.com/products/matlab-test.html)
for impacted-test execution.

Run these commands from the repository root:

```matlab
openProject( "matlab.toml" );
buildtool check
buildtool package
```

The package task runs checks and tests before creating
`releases/Mass_Spring_Damper_MVC_App.mltbx`. Test and coverage reports
are written to `.buildtool/test-results.xml` and `.buildtool/coverage.xml`.

## License
The license is available in the [license.txt](license.txt) file in this GitHub repository.

## Community Support
[MATLAB Central](https://www.mathworks.com/matlabcentral)

Copyright 2025-2026 The MathWorks, Inc.
