%% Disclaimer
% When carrying out the homework, I used three different matmpc folders,
% one for each task to efficiently collect data and generate plots. 
% For each folder I collected simulation data and modified the Draw.m 
% script accordingly to do comparisons by loading the simulation data. 
% This script right here only plots the results for a single simulation.

%% Save simulation data
% save('plots/default_100_100_001_001_0001.mat','state_sim','controls_MPC','KKT','OBJ','CPT')
%% Load for comparison

% load('plots/default_1000_1000_0001_0001_0001.mat');
% state_sim_r = state_sim;
% controls_MPC_r = controls_MPC;
% CPT_r = CPT;
% OBJ_r = OBJ;
% 
% load('plots/default_100_100_001_001_0001.mat');
% state_sim_s = state_sim;
% controls_MPC_s = controls_MPC;
% CPT_s = CPT;
% OBJ_s = OBJ;
% 
% load('plots/default_10_10_01_01_001.mat');

%% Plot results

% define colors
blue = [0 0 255] / 255;
red = [220 20 60] / 255;
orange = [255 165 0] / 255;
green = [0 205 102] / 255;

xtick_values = 0:1:time(end);

% Set default properties for LaTeX interpretation
set(groot, 'defaulttextinterpreter', 'latex');
set(groot, 'defaultAxesTickLabelInterpreter', 'latex');
set(groot, 'defaultLegendInterpreter', 'latex');
close all;

% Plot and save p
figure; set(gcf, 'Position', [400, 400, 300, 100]);
plot(time, state_sim(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
%plot(time, state_sim_r(:, 1), 'Color', red, 'LineWidth', 0.75); hold on;
%plot(time, state_sim_s(:, 1), 'Color', green, 'LineWidth', 0.75);
title('p', 'interpreter', 'latex');
xlabel('t [s]', 'interpreter', 'latex');
ylabel("[m]", 'interpreter','latex');
ylim('padded'); 
%l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
%set(l,'position',[0.75 0.6 0.07 0.07]); 
%l.ItemTokenSize = [7,7];
grid on;
xticks(xtick_values);
exportgraphics(gcf, 'plots/figure1_1_p.pdf', 'ContentType', 'vector');

% Plot and save θ
figure; set(gcf, 'Position', [400, 400, 300, 100]);
plot(time, state_sim(:, 2) * 180 / pi, 'Color', blue, 'LineWidth', 0.75); hold on;
%plot(time, state_sim_r(:, 2) * 180 / pi, 'Color', '#FF0000', 'LineWidth', 0.75);hold on;
%plot(time, state_sim_s(:, 2) * 180 / pi, 'Color', green, 'LineWidth', 0.75);
title('$\theta$', 'interpreter', 'latex');
ylabel("[Degrees]", 'interpreter','latex');
xlabel('t [s]', 'interpreter', 'latex');
ylim('padded'); 
%l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
%set(l,'position',[0.75 0.6 0.07 0.07]); 
%l.ItemTokenSize = [7,7];
grid on;
xticks(xtick_values);
exportgraphics(gcf, 'plots/figure1_1_theta.pdf', 'ContentType', 'vector');

% Plot and save v
figure; set(gcf, 'Position', [400, 400, 300, 100]);
plot(time, state_sim(:, 3), 'Color', blue, 'LineWidth', 0.75); hold on;
%plot(time, state_sim_r(:, 3), 'Color', '#FF0000', 'LineWidth', 0.75);hold on;
%plot(time, state_sim_s(:, 3), 'Color', green, 'LineWidth', 0.75);
title('v', 'interpreter', 'latex');
ylabel("[m/s]", 'interpreter','latex');
xlabel('t [s]', 'interpreter', 'latex');
ylim('padded'); 
%l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
%set(l,'position',[0.75 0.6 0.07 0.07]); 
%l.ItemTokenSize = [7,7];
grid on;
xticks(xtick_values);
exportgraphics(gcf, 'plots/figure2_1_v.pdf', 'ContentType', 'vector');

% Plot and save ω
figure; set(gcf, 'Position', [400, 400, 300, 100]);
plot(time, state_sim(:, 4) * 180 / pi, 'Color', blue, 'LineWidth', 0.75); hold on;
%plot(time, state_sim_r(:, 4) * 180 / pi, 'Color', '#FF0000', 'LineWidth', 0.75);hold on;
%plot(time, state_sim_s(:, 4)* 180 / pi, 'Color', green, 'LineWidth', 0.75);
title('$\omega$', 'interpreter', 'latex');
ylabel("[Degrees/s]", 'interpreter','latex');
xlabel('t [s]', 'interpreter', 'latex');
ylim('padded'); 
%l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
%set(l,'position',[0.75 0.6 0.07 0.07]); 
%l.ItemTokenSize = [7,7];
grid on;
xticks(xtick_values);
exportgraphics(gcf, 'plots/figure2_1_omega.pdf', 'ContentType', 'vector');
%%
figure; set(gcf, 'Position', [400, 400, 300, 100]);
stairs(time(1:end-1), OBJ(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
%stairs(time(1:end-1), OBJ_r(:, 1), 'Color', red, 'LineWidth', 0.75); hold on;
%stairs(time(1:end-1), OBJ_s(:, 1), 'Color', green, 'LineWidth', 0.75);
title('Objective cost', 'interpreter', 'latex');
xlabel('t [s]', 'interpreter', 'latex');
ylim('padded'); 
%l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
%set(l,'position',[0.75 0.6 0.07 0.07]); 
%l.ItemTokenSize = [7,7];
grid on;
xticks(xtick_values);
exportgraphics(gcf, 'plots/obj.pdf', 'ContentType', 'vector');

figure; set(gcf, 'Position', [400, 400, 300, 100]);
stairs(time(1:end-1), CPT(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
%stairs(time(1:end-1), CPT_r(:, 1), 'Color', red, 'LineWidth', 0.75); hold on;
%stairs(time(1:end-1), CPT_s(:, 1), 'Color', green, 'LineWidth', 0.75); hold on;
title('Computational time', 'interpreter', 'latex');
ylabel("[ms]", 'interpreter','latex');
xlabel('t [s]', 'interpreter', 'latex');
ylim('padded'); 
%l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
%set(l,'position',[0.75 0.6 0.07 0.07]); 
%l.ItemTokenSize = [7,7];
grid on;
xticks(xtick_values);
exportgraphics(gcf, 'plots/cpt.pdf', 'ContentType', 'vector');  
%% 
% Plot and save F
% Generate individual plots based on the model
switch settings.model
    case 'InvertedPendulumTask1'
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        plot(time, state_sim(:, 5), 'Color', blue, 'LineWidth', 0.75);
        %plot(time, state_sim_r(:, 5), 'Color', '#FF0000', 'LineWidth', 0.75);hold on;
        %plot(time, state_sim_s(:, 5), 'Color', green, 'LineWidth', 0.75);
        title('F', 'interpreter', 'latex');
        ylabel("[N]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        %l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
        %set(l,'position',[0.75 0.6 0.07 0.07]); 
        %l.ItemTokenSize = [7,7];
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure3_1_F.pdf', 'ContentType', 'vector');

        % Plot and save u
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        stairs(time, controls_MPC(:, 1), 'Color', blue, 'LineWidth', 0.75);
        %stairs(time, controls_MPC_r(:, 1), 'Color', '#FF0000', 'LineWidth', 0.75);hold on;
        %stairs(time, controls_MPC_s(:, 1), 'Color', green, 'LineWidth', 0.75);
        title('u', 'interpreter', 'latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylabel("[N/s]", 'interpreter','latex');
        ylim('padded'); 
        %l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
        %set(l,'position',[0.75 0.6 0.07 0.07]); 
        %l.ItemTokenSize = [7,7];
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure3_1_u.pdf', 'ContentType', 'vector');

    case 'InvertedPendulum'
        % Plot and save u
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        stairs(time, controls_MPC(:, 1), 'Color', blue, 'LineWidth', 0.75); hold on;
        %stairs(time, controls_MPC_r(:, 1), 'Color', '#FF0000', 'LineWidth', 0.75);hold on;
        %stairs(time, controls_MPC_s(:, 1), 'Color', green, 'LineWidth', 0.75);
        title('u', 'interpreter', 'latex');
        ylabel("[N]", 'interpreter','latex');        
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        %l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
        %set(l,'position',[0.75 0.6 0.07 0.07]); 
        %l.ItemTokenSize = [7,7];
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure3_2_u.pdf', 'ContentType', 'vector');

        % Plot and save du/dt
        figure; set(gcf, 'Position', [400, 400, 300, 100]);
        stairs(time, gradient(controls_MPC(:, 1), time), 'Color', blue, 'LineWidth', 0.75); hold on;
        %stairs(time, gradient(controls_MPC_r(:, 1), time), 'Color', '#FF0000', 'LineWidth', 0.75); hold on;
        %stairs(time, gradient(controls_MPC_s(:, 1), time), 'Color', green, 'LineWidth', 0.75);
        title('$\dot{u}$', 'interpreter', 'latex');
        ylabel("[N/s]", 'interpreter','latex');
        xlabel('t [s]', 'interpreter', 'latex');
        ylim('padded'); 
        %l = legend({"Default", "Aggressive","Compromise"}, 'Fontsize',8);          
        %set(l,'position',[0.75 0.6 0.07 0.07]); 
        %l.ItemTokenSize = [7,7];
        grid on;
        xticks(xtick_values);
        exportgraphics(gcf, 'plots/figure3_2_u_dot.pdf', 'ContentType', 'vector');
end