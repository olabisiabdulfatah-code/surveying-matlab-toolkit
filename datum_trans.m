clc;
clear;
close all;

% input data - prompt user to select CSV file from directory
[file, path] = uigetfile('*.csv', 'Select control data CSV file');
if isequal(file, 0)
    disp('No file selected. Script cancelled.');
    return;
end
data = readtable(fullfile(path, file));

% extract data from table
x = data.x_m;
y = data.y_m;
X = data.X_m;
Y = data.Y_m;

n = length(x);

% preallocation

A = zeros(2*n,4);
L = zeros(2*n,1);

for i = 1:n
    A(2*i-1, :) =[x(i) -y(i) 1  0];
    A(2*i, :) = [y(i) x(i) 0  1];
    L(2*i-1, :) = [X(i)];
    L(2*i, :) = [Y(i)];
end

N = A' * A;
U = A' * L;

vecPar = N\U;

a = vecPar(1);
b = vecPar(2);
Tx = vecPar(3);
Ty = vecPar(4);

S = sqrt(a^2 + b^2);

theta = atan(b\a);

% display result

disp('design matrix : ')
disp(A)

disp('observation vector: ')
disp(L)

disp('estimated parameters ')
disp(['a = ', num2str(a)])
disp(['b = ', num2str(b)])
disp(['Tx = ', num2str(Tx)])
disp(['Ty = ', num2str(Ty)])
disp(['S = ', num2str(S)])
disp(['theta = ', num2str(theta)])
