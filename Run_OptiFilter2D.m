% =========================================================================
% OptiFilter 2-D Toolbox: Main Execution Script
% Description: Evaluates, optimizes, and outputs the final filter matrices
%              for a single 2-D discrete system (Roesser model).
% =========================================================================
clearvars; clc;
addpath(genpath(pwd)); % Ensure all toolbox functions are in the MATLAB path

disp('==================================================================');
disp('   2-D Digital Filter Noise Optimization Toolbox');
disp('==================================================================');

% --- 1. Define the 2-D System Matrices (User Input) ---
% Instructions: Replace these matrices with your own Roesser model parameters.
r1 = 2; % Horizontal dimension
r  = 4; % Total dimension (Horizontal + Vertical)

A = [1.88899 -0.91219 -1 0; 1 0 0 0; 0.02771 -0.0258 1.88899 1; -0.0258 0.02431 -0.91219 0];
B = [0.219089; 0; -0.028889; 0.091219];
C = [0.028889 -0.091219 -0.219089 0]; 
D = 0;

disp('System loaded successfully. Starting optimization...');

% --- 2. Initial Evaluation ---
[Gu_i, Gp_i, W, K] = compute2D_Gramians(A, B, C, D, r1);

% --- 3. Optimize Block-Diagonal Transformations ---
disp('Optimizing Block-Diagonal Transformations (Lie-Group Method)...');
T1 = optimize2D_Transform(K(1:r1, 1:r1), W(1:r1, 1:r1));
T2 = optimize2D_Transform(K(r1+1:r, r1+1:r), W(r1+1:r, r1+1:r));
T_opt = blkdiag(T1, T2);

% --- 4. Transform System ---
Abar = T_opt \ A * T_opt; 
Bbar = T_opt \ B; 
Cbar = C * T_opt;

% --- 5. Final Evaluation ---
[Gu_o, Gp_o, Wbar, Kbar] = compute2D_Gramians(Abar, Bbar, Cbar, D, r1);

% --- 6. Display Results ---
fprintf('\n======================================================\n');
fprintf('   OPTIMIZATION RESULTS\n');
fprintf('======================================================\n');
fprintf('%-30s %-15.4f\n', 'Initial Unit Noise (Gu):', Gu_i);
fprintf('%-30s %-15.4f\n', 'Optimized Unit Noise (Gu):', Gu_o);
fprintf('%-30s %-15.2f%%\n', 'Gu Reduction:', ((Gu_i - Gu_o)/Gu_i)*100);
fprintf('------------------------------------------------------\n');
fprintf('%-30s %-15.4f\n', 'Initial Power Noise (Gp):', Gp_i);
fprintf('%-30s %-15.4f\n', 'Optimized Power Noise (Gp):', Gp_o);
fprintf('%-30s %-15.2f%%\n', 'Gp Reduction:', ((Gp_i - Gp_o)/Gp_i)*100);
fprintf('======================================================\n\n');

disp('>>> OPTIMIZED SYSTEM MATRICES <<<');
disp('Abar = '); disp(Abar);
disp('Bbar = '); disp(Bbar);
disp('Cbar = '); disp(Cbar);
disp('Diagonal of Kbar (L2-Scaling constraint check):'); disp(diag(Kbar)');

disp('Optimization complete. Matrices Abar, Bbar, Cbar, Wbar, Kbar are ready in the workspace.');
