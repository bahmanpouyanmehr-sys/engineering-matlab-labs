# RLC Signal Acquisition and Computer Vision

This first software-only prototype simulates the natural response of an underdamped series RLC circuit, renders the waveform into a PNG image, and uses simple color-based image processing to recover the plotted curve.

## Model

For a series RLC circuit with an initially charged capacitor and zero initial inductor current:

- Damping factor: alpha = R / (2 L)
- Undamped natural angular frequency: omega_0 = 1 / sqrt(L C)
- Damped angular frequency: omega_d = sqrt(omega_0^2 - alpha^2)
- Capacitor voltage: Vc(t) = V0 exp(-alpha t) [cos(omega_d t) + (alpha / omega_d) sin(omega_d t)]

The selected values must produce an underdamped response (alpha < omega_0).

## Run

In MATLAB or GNU Octave, change to this directory and run:

```matlab
rlc_cv_demo
```

The script creates `rlc_signal_cv.png` in the current working directory and displays a comparison between the simulated signal and the curve recovered from the image.

## Computer-vision method

The prototype creates a calibrated raster chart with a red waveform. It then:

1. Reads the PNG image.
2. Segments red pixels using RGB thresholds.
3. Maps image pixel coordinates back to time and voltage using the known plot rectangle and axis limits.
4. Compares the recovered points with the original simulated samples.

This is a controlled proof of concept, not yet a general-purpose chart reader. It relies on a known chart layout and a distinctive red trace.

## Hardware extension

A later version can replace the simulated signal with ADC samples acquired by an ATmega32 and transferred to the PC over UART. For real hardware, use a properly scaled and protected analog front end, respect the ADC input range, and establish a suitable sampling rate before connecting the circuit.

## Limitations

- The image is generated from simulated data, not measured hardware output.
- Pixel-based recovery introduces quantization and rasterization error.
- The current detector assumes a red curve and a fixed plot geometry.
- This project does not claim camera-based measurement or general object recognition.
