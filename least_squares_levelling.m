clc;
clear;
clear all;


% least squares adejustment for levelling network

% observation equation AX = L + V

% design matrix(A)

A = [0 1; 0 1; 1 -1; 1 0; 1 0];

% observation vector (L)
L = [103.68; 103.66; 2.02; 105.68; 105.69];

% least square solution X = (A'*A)/A'*L
X = (A' * A) \ (A' * L);

% Calculate the residuals V = L - AX
V = A * X - L;

% calculate thge variance factor
varFactor = (V' * V) / (length(L) - length(X));

% calculate the covariance matrix
covMatrix = varFactor * inv(A' * A);


% Display results

disp('Least squares solution X:');
disp(X);

disp('residuals: ');
disp(V);

disp('Variance factor:');
disp(varFactor);

disp('Covariance matrix:');
disp(covMatrix);
