%% Disclaimer
% When carrying out the homework, I used three different matmpc folders,
% one for each task to efficiently collect data and generate plots. 
% For each folder I collected simulation data and modified the Draw.m 
% script accordingly to do comparisons by loading the simulation data. 
% This script right here only plots the results for a single simulation.

%% Save simulation data
%save('plots/NL_N225_100_10_01_01_001.mat','tout','state_sim','controls_MPC','obj','kkt','cpt','ref')
%% Load for comparison

% load('plots/2_L_N225_100_10_01_01_001.mat');
% state_sim_L = state_sim;
% controls_MPC_L = controls_MPC;
% obj_L = obj;
% kkt_L = kkt;
% cpt_L = cpt;
% state_sim_L = [state_sim; zeros(10000-5500,4)];
% controls_MPC_L = [controls_MPC; zeros(10001-5500,1)];
% obj_L = [obj; zeros(10001-5500,1)];
% kkt_L = [kkt; zeros(10001-5500,1)];
% cpt_L = [cpt; zeros(10001-5500,1)];

% load('plots/NL_N225_100_10_01_01_001.mat');

if(opt.ref_type==2)   
    ref = zeros(10/0.001+1,1);
    ref(1:2.5/0.001-1) = 0;
    ref(2.5/0.001:5/0.001-1) = 1;
    ref(5/0.001:7.5/0.001-1) = -1;
end    

%% Plot results

% define colors
blue = [0 0 255] / 255;
red = [220 20 60] / 255;
orange = [255 165 0] / 255;
green = [0 205 102] / 255;

xtick_values = 0:1:tout(end);

% Set default properties for LaTeX interpretation
set(groot, 'defaulttextinterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');
close all;

% Generate individual plots based on the model
switch settings.model
    case {'InvertedPendulum','InvertedPendulumTask3'}
        % Plot and save p
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        plot(tout, state_sim(:, 1), 'Color', blue, 'LineWidth', 0.75);hold on;
        %plot(tout, state_sim_L(:, 1), 'Color', '#77AC30', 'LineWidth', 0.75);hold on;
        plot(tout, ref(:, 1), 'r--', 'LineWidth', 0.75);
        title('p', 'interpreter', 'latex');
        %l = legend({"NMPC","LMPC","$p_{ref}$"}, 'Fontsize',5);
        %set(l,'position',[0.8 0.8 0.07 0.07]);
        xlabel('t [s]', 'interpreter', 'latex');
        ylabel("[m]", 'interpreter','latex');
        ylim('padded');
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/p.pdf', 'ContentType', 'vector');

        % Plot and save θ
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        plot(tout, state_sim(:, 2) * 180 / pi, 'Color', blue, 'LineWidth', 0.75); hold on;
        %plot(tout, state_sim_L(:, 2)* 180 / pi, 'Color', '#77AC30', 'LineWidth', 0.75);        
        title('$\theta$', 'interpreter', 'latex');
        %l = legend({"NMPC","LMPC"}, 'Fontsize',5);         set(l,'position',[0.8 0.8 0.07 0.07]);
        ylabel("[Degrees]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded');
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/theta.pdf', 'ContentType', 'vector');

        % Plot and save v
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        plot(tout, state_sim(:, 3), 'Color', blue, 'LineWidth', 0.75); hold on;
        %plot(tout, state_sim_L(:, 3), 'Color', '#77AC30', 'LineWidth', 0.75);                
        title('v', 'interpreter', 'latex');
        %l = legend({"NMPC","LMPC"}, 'Fontsize',5);         set(l,'position',[0.8 0.8 0.07 0.07]);
        ylabel("[m/s]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded');
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/v.pdf', 'ContentType', 'vector');

        % Plot and save ω
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        plot(tout, state_sim(:, 4) * 180 / pi, 'Color', blue, 'LineWidth', 0.75); hold on;
        %plot(tout, state_sim_L(:, 4) * 180 / pi, 'Color', '#77AC30', 'LineWidth', 0.75);        
        title('$\omega$', 'interpreter', 'latex');
        % l = legend({"NMPC","LMPC"}, 'Fontsize',5);         set(l,'position',[0.8 0.8 0.07 0.07]);
        ylabel("[Degrees/s]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded');
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/omega.pdf', 'ContentType', 'vector');

        % Plot and save u
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        stairs(tout, controls_MPC(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        %stairs(tout, controls_MPC_L(:, 1), 'Color', '#77AC30', 'LineWidth', 0.75);        
        title('u', 'interpreter', 'latex');
        % l = legend({"NMPC","LMPC"}, 'Fontsize',5);         set(l,'position',[0.8 0.8 0.07 0.07]);
        xlabel('t [s]', 'interpreter', 'latex');
        ylabel("[N]", 'interpreter','latex');
        ylim('padded');
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/u.pdf', 'ContentType', 'vector');

        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        stairs(tout, kkt(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        % stairs(tout, kkt_L(:, 1), 'Color', '#77AC30', 'LineWidth', 0.75);                
        title('KKT', 'interpreter', 'latex');
        % l = legend({"NMPC","LMPC"}, 'Fontsize',5);         set(l,'position',[0.8 0.8 0.07 0.07]);
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded');
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/kkt.pdf', 'ContentType', 'vector');

        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        stairs(tout, obj(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        % stairs(tout, obj_L(:, 1), 'Color', '#77AC30', 'LineWidth', 0.75);                        
        title('Objective cost', 'interpreter', 'latex');
        % l = legend({"NMPC","LMPC"}, 'Fontsize',5);         set(l,'position',[0.8 0.8 0.07 0.07]);
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded');
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/obj.pdf', 'ContentType', 'vector');

        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        stairs(tout, cpt(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        % stairs(tout, cpt_L(:, 1), 'Color', '#77AC30', 'LineWidth', 0.75);                                
        title('Computational time', 'interpreter', 'latex');
        % l = legend({"NMPC","LMPC"}, 'Fontsize',5);         set(l,'position',[0.8 0.8 0.07 0.07]);
        ylabel("[ms]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded');
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/cpt.pdf', 'ContentType', 'vector');         
end    