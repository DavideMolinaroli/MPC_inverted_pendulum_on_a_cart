%% Disclaimer
% When carrying out the homework, I used three different matmpc folders,
% one for each task to efficiently collect data and generate plots. 
% For each folder I collected simulation data and modified the Draw.m 
% script accordingly to do comparisons by loading the simulation data. 
% This script right here only plots the results for a single simulation.

%% Save simulation data

% save('plots/IRK3_005.mat','tout','state_sim','controls_MPC','obj','kkt','cpt')

%% Load data
% clear all
% load('plots/IRK3_1.mat');
% state_sim_1 = state_sim;
% controls_MPC_1 = controls_MPC;
% cpt_1 = cpt;
% obj_1 = obj;
% 
% load('plots/IRK3_01.mat');
% state_sim_01 = state_sim;
% controls_MPC_01 = controls_MPC;
% cpt_01 = cpt;
% obj_01 = obj;
% 
% load('plots/IRK3_005.mat');
% state_sim_005 = state_sim;
% controls_MPC_005 = controls_MPC;
% cpt_005 = cpt;
% obj_005 = obj;
% 
% load('plots/IRK3_003.mat');
% state_sim_003 = state_sim;
% controls_MPC_003 = controls_MPC;
% cpt_003 = cpt;
% obj_003 = obj;
% 
% load('plots/IRK3_001.mat');
% state_sim_001 = state_sim;
% controls_MPC_001 = controls_MPC;
% cpt_001 = cpt;
% obj_001 = obj;

% load('plots/IRK3_0005.mat');
% state_sim_0005 = [state_sim; zeros(4000-350,5)];
% controls_MPC_0005 = [controls_MPC; zeros(4001-350,1)];
% cpt_0005 = [cpt; zeros(4001-350,1)];
% obj_0005 = [obj; zeros(4001-350,1)];
% state_sim_0005 = state_sim;
% controls_MPC_0005= controls_MPC;
% cpt_0005 = cpt;
% obj_0005 = obj;

% load('plots/IRK3_00055.mat');
% state_sim_00055 = state_sim;
% controls_MPC_00055= controls_MPC;
% cpt_00055 = cpt;
% obj_00055 = obj;

%load('plots/IRK3_000055.mat');
%state_sim_000055 = state_sim;
%controls_MPC_000055= controls_MPC;
%cpt_000055 = cpt;
%obj_000055 = obj;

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
%%
% Generate individual plots based on the model
switch settings.model
    case 'InvertedPendulumTask2'
        % Plot and save p
        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        plot(tout, state_sim(:, 1), 'Color', blue, 'LineWidth', 0.75);
        % plot(tout, state_sim_005(:, 1), 'Color', green, 'LineWidth', 0.75);        
        % plot(tout, state_sim_003(:, 1), 'b', 'LineWidth', 0.75);
        % plot(tout, state_sim_001(:, 1), 'Color', green, 'LineWidth', 0.75);
        % plot(tout, state_sim_00055(:, 1), 'Color', orange, 'LineWidth', 0.75);
        % plot(tout, state_sim_0005(:, 1), 'Color', "#7E2F8E", 'LineWidth', 0.75);        
        title('p', 'interpreter', 'latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylabel("[m]", 'interpreter','latex');
        ylim('padded'); %
        % l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$"}, 'Fontsize',8);          set(l,'position',[0.75 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure1_1_p.pdf', 'ContentType', 'vector');

        % Plot and save θ
        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        plot(tout, state_sim(:, 2)* 180 / pi, 'Color', blue, 'LineWidth', 0.75);
        %plot(tout, state_sim_005(:, 2)* 180 / pi, 'Color', green, 'LineWidth', 0.75);                
        % plot(tout, state_sim_003(:, 2)* 180 / pi, 'b', 'LineWidth', 0.75);
        % plot(tout, state_sim_001(:, 2)* 180 / pi, 'Color', green, 'LineWidth', 0.75);
        % plot(tout, state_sim_00055(:, 2)* 180 / pi, 'Color', orange, 'LineWidth', 0.75);
        % plot(tout, state_sim_0005(:, 2)* 180 / pi, 'Color', "#7E2F8E", 'LineWidth', 0.75);         
        title('$\theta$', 'interpreter', 'latex');
        ylabel("[Degrees]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        % l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$"}, 'Fontsize',8);          set(l,'position',[0.75 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure1_1_theta.pdf', 'ContentType', 'vector');

        % Plot and save v
        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        plot(tout, state_sim(:, 3), 'Color', blue, 'LineWidth', 0.75); hold on;
        % plot(tout, state_sim_005(:, 3), 'Color', green, 'LineWidth', 0.75);                
        % plot(tout, state_sim_003(:, 3), 'b', 'LineWidth', 0.75);
        % plot(tout, state_sim_001(:, 3), 'Color', green, 'LineWidth', 0.75);
        % plot(tout, state_sim_00055(:, 3), 'Color', orange, 'LineWidth', 0.75);
        % plot(tout, state_sim_0005(:, 3), 'Color', "#7E2F8E", 'LineWidth', 0.75);         
        title('v', 'interpreter', 'latex');
        ylabel("[m/s]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        %l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$"}, 'Fontsize',8);          set(l,'position',[0.75 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure2_1_v.pdf', 'ContentType', 'vector');

        % Plot and save ω
        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        plot(tout, state_sim(:, 4)* 180 / pi, 'Color', blue, 'LineWidth', 0.75); hold on;
        %plot(tout, state_sim_005(:, 4)* 180 / pi, 'Color', green, 'LineWidth', 0.75);                
        %plot(tout, state_sim_003(:, 4)* 180 / pi, 'b', 'LineWidth', 0.75);
        % plot(tout, state_sim_001(:, 4)* 180 / pi, 'Color', green, 'LineWidth', 0.75);
        % plot(tout, state_sim_00055(:, 4)* 180 / pi, 'Color', orange, 'LineWidth', 0.75);
        % plot(tout, state_sim_0005(:, 4)* 180 / pi, 'Color', "#7E2F8E", 'LineWidth', 0.75);         
        title('$\omega$', 'interpreter', 'latex');
        ylabel("[Degrees/s]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        % l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$"}, 'Fontsize',8);          set(l,'position',[0.75 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure2_1_omega.pdf', 'ContentType', 'vector');

        % Plot and save F
        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        plot(tout, state_sim(:, 5), 'Color', blue, 'LineWidth', 0.75); hold on;
        %plot(tout, state_sim_005(:, 5), 'Color', green, 'LineWidth', 0.75);                        
        %  plot(tout, state_sim_003(:, 5), 'b', 'LineWidth', 0.75);
        %  plot(tout, state_sim_001(:, 5), 'Color', green, 'LineWidth', 0.75);
        %  plot(tout, state_sim_00055(:, 5), 'Color', orange, 'LineWidth', 0.75);
        %  plot(tout, state_sim_0005(:, 5), 'Color', "#7E2F8E", 'LineWidth', 0.75);
        %plot(tout, state_sim_000055(:, 5), 'b', 'LineWidth', 0.75);         
        title('F', 'interpreter', 'latex');
        ylabel("[N]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        % l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$","$T_{act}=0.00055$"}, 'Fontsize',8);          set(l,'position',[0.8 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure3_1_F.pdf', 'ContentType', 'vector');

        % Plot and save u
        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        stairs(tout, controls_MPC(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        %stairs(tout, controls_MPC_005(:, 1), 'Color', green, 'LineWidth', 0.75);        
        %stairs(tout, controls_MPC_003(:, 1), 'b', 'LineWidth', 0.75);
         %stairs(tout, controls_MPC_001(:, 1), 'Color', green, 'LineWidth', 0.75);
         %stairs(tout, controls_MPC_00055(:, 1), 'Color', orange, 'LineWidth', 0.75);
         %stairs(tout, controls_MPC_0005(:, 1), 'Color', "#7E2F8E", 'LineWidth', 0.75);
        % stairs(tout, controls_MPC_000055(:, 1), 'b', 'LineWidth', 0.75);        
        title('u', 'interpreter', 'latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylabel("[N]", 'interpreter','latex');
        ylim('padded'); 
        % l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$","$T_{act}=0.00055$"}, 'Fontsize',8);          set(l,'position',[0.8 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure3_1_u.pdf', 'ContentType', 'vector');

        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        stairs(tout, kkt(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        title('KKT', 'interpreter', 'latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        %l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$"}, 'Fontsize',8);          set(l,'position',[0.75 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/kkt.pdf', 'ContentType', 'vector');

        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        stairs(tout, obj(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        % stairs(tout, obj_005(:, 1), 'Color', green, 'LineWidth', 0.75);        
        % stairs(tout, obj_003(:, 1), 'b', 'LineWidth', 0.75);
        %  stairs(tout, obj_001(:, 1), 'Color', green, 'LineWidth', 0.75);
        %  stairs(tout, obj_00055(:, 1), 'Color', orange, 'LineWidth', 0.75);
        %  stairs(tout, obj_0005(:, 1), 'Color', "#7E2F8E", 'LineWidth', 0.75);
        title('Objective cost', 'interpreter', 'latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        % l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$"}, 'Fontsize',8);          set(l,'position',[0.75 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/obj.pdf', 'ContentType', 'vector');

        figure; set(gcf, 'Position', [400, 400, 300, 100]);hold on;
        stairs(tout, cpt(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        %stairs(tout, cpt_005(:, 1), 'Color', green, 'LineWidth', 0.75);
        % stairs(tout, cpt_003(:, 1), 'b', 'LineWidth', 0.75);        
        %  stairs(tout, cpt_001(:, 1), 'Color', green, 'LineWidth', 0.75);
        %  stairs(tout, cpt_00055(:, 1), 'Color', orange, 'LineWidth', 0.75);
        %  stairs(tout, cpt_0005(:, 1), 'Color', "#7E2F8E", 'LineWidth', 0.75);        
        title('Computational time', 'interpreter', 'latex');
        ylabel("[ms]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        % l = legend({"$T_{act}=0.03$","$T_{act}=0.01$","$T_{act}=0.0055$","$T_{act}=0.005$"}, 'Fontsize',8);          set(l,'position',[0.75 0.6 0.07 0.07]); l.ItemTokenSize = [7,7];
        grid on; xlim([0,4])
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/cpt.pdf', 'ContentType', 'vector');         
end 
