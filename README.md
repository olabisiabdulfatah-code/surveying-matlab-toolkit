# Surveying MATLAB Toolkit

A collection of MATLAB functions and scripts for common surveying and geodetic computations, built while studying Surveying & Geoinformatics. Developed for processing and validating field survey data independently of commercial software.

## Contents

### `datum_trans.m`
2D conformal (Helmert) coordinate transformation using least squares. Takes a set of control points with both local (x, y) and reference (X, Y) coordinates, computes the transformation parameters (scale, rotation, translation), and reports the design matrix, observation vector, and estimated parameters.

**Input:** CSV file with columns `x_m`, `y_m`, `X_m`, `Y_m` (prompts a file picker on run).

### `geodetic_to_cartesian.m`
Converts geodetic coordinates (latitude, longitude, height) to ECEF Cartesian coordinates (X, Y, Z) using the WGS84 ellipsoid.

**Usage:**
```matlab
geodetic_to_cartesian()  % prompts file picker for input and output
geodetic_to_cartesian('input.csv', 'output.csv')  % or pass paths directly
```

**Input:** CSV file with columns `Latitude_deg`, `Longitude_deg`, `Height_m`.
**Output:** CSV file with the original columns plus computed `X`, `Y`, `Z`.

### `least_squares_levelling.m`
Least squares adjustment for a levelling network. Sets up the observation equations (AX = L + V), solves for the adjusted heights, and computes residuals, the variance factor, and the covariance matrix.

## Author
Abdulfatah Mustapha Olabisi — Surveying & Geoinformatics student, Federal University of Technology, Minna (FUTMINNA)

More functions to be added as they're developed.
