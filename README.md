# Engineering MATLAB Labs

Practical engineering exercises and projects using MATLAB and GNU Octave.

## Learning areas

- Programming fundamentals and numerical calculations
- Matrix operations
- Signal processing and system analysis
- Control systems
- Engineering simulations and applications

## Tools

- MATLAB and GNU Octave
- Visual Studio Code
- Git and GitHub

## Repository layout

The repository is organized incrementally by topic. The current RLC computer-vision project is under:

```text
projects/
└── rlc-computer-vision/
    ├── README.md
    └── rlc_cv_demo.m
```

## Lab expectations

Each lab should state its assumptions and units, provide reproducible run instructions, and include tests or numerical checks where practical. Simulated values must be clearly distinguished from measurements acquired from physical hardware.

## Current project

The RLC computer-vision demonstration models the underdamped natural response of a series RLC circuit, renders a calibrated PNG waveform, and recovers the red trace using RGB thresholding. It is a controlled image-processing proof of concept, not a general chart reader or a hardware acquisition.

See [RLC Computer Vision](projects/rlc-computer-vision/README.md) for the model, run instructions, limitations, and possible ATmega32 ADC/UART extension.
