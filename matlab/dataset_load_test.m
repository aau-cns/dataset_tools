% ------------------------------------------------------------------------------
% Function : minimal load dataset test script
% Project  : IJRR MAV Datasets
% Author   : www.asl.ethz.ch
% Version  : V01  28AUG2015 Initial version.
% Comment  :
% Status   : under review
% ------------------------------------------------------------------------------
close all;

tic
addpath('quaternion');

% set dataset folder
datasetPath = ...
  './datasets/machine_hall/01_easy/';

disp(' ');
disp([' > dataset_load_test [', datasetPath, ']']);

assert(exist(datasetPath, 'dir') > 0, ...
  ' > Dataset folder does not exist, Please set datasetPath.');

% load dataset
load_images = true;
t_start = 1403637135493318912;
t_stop = 1403637135743319040;
t_start = 0;
t_stop = 0;

dataset = dataset_load(datasetPath, 't_start', t_start, 't_stop', t_stop, 'load_images', true);

% plot dataset
dataset_plot(dataset);
toc
