function geodetic_to_cartesian(inputCsv, outputCsv)

    % Prompt user to select input CSV if not provided
    if nargin < 1
        [file, path] = uigetfile('*.csv', 'Select geodetic coordinates CSV file');
        if isequal(file, 0)
            disp('No file selected. Function cancelled.');
            return;
        end
        inputCsv = fullfile(path, file);
    end

    % Prompt user to choose where to save output if not provided
    if nargin < 2
        [outFile, outPath] = uiputfile('*.csv', 'Save output as', 'output.csv');
        if isequal(outFile, 0)
            disp('No output location selected. Function cancelled.');
            return;
        end
        outputCsv = fullfile(outPath, outFile);
    end

    % WGS84 constants
    a = 6378137.0;
    f = 1/298.257223563;
    e2 = 2*f - f^2;

    % Read input file
    T = readtable(inputCsv);
    requiredCols = {'Latitude_deg','Longitude_deg','Height_m'};
    if ~all(ismember(requiredCols,T.Properties.VariableNames))
         error('Input CSV must contain headers: Latitude_deg, Longitude_deg, Height_m');
    end

    % Extract data
    lat = T.Latitude_deg(:);
    lon = T.Longitude_deg(:);
    h   = T.Height_m(:);

    % Convert degrees to radians
    phi = deg2rad(lat);
    lambda = deg2rad(lon);

    % Compute radius of curvature
    N = a ./ sqrt(1 - e2 .* (sin(phi)).^2);

    % Compute ECEF coordinates
    X = (N + h) .* cos(phi) .* cos(lambda);
    Y = (N + h) .* cos(phi) .* sin(lambda);
    Z = ((1 - e2) .* N + h) .* sin(phi);

    % Add results to table
    T.X = X;
    T.Y = Y;
    T.Z = Z;

    % Save to output CSV
    writetable(T, outputCsv);
  disp(table(lat,lon,h,X,Y,Z));
   disp('conversion completed! check output csv for result');
end
