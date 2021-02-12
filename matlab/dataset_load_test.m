% ------------------------------------------------------------------------------
% Function : minimal load dataset test script
% Project  : IJRR MAV Datasets
% Author   : www.asl.ethz.ch
% Version  : V01  28AUG2015 Initial version.
% Comment  :
% Status   : under review
% ------------------------------------------------------------------------------
close all;


addpath('quaternion');

datasetPaths = { ...
   './datasets/machine_hall/01_easy/', ...
   './datasets/machine_hall/02_easy/', ...
   './datasets/machine_hall/03_med/', ...
   './datasets/machine_hall/04_hard/', ...
   './datasets/machine_hall/04_hard/', ...  
   './datasets/vicon_room/V1_01_easy/', ... 
   './datasets/vicon_room/V1_02_medium/', ... 
   './datasets/vicon_room/V1_03_difficult/', ... 
   './datasets/vicon_room/V2_01_easy/', ... 
   './datasets/vicon_room/V2_02_medium/', ... 
   './datasets/vicon_room/V2_03_difficult/'}; 
% set dataset folder
load_images = false;
for i = 1:length(datasetPaths)
  close all;
  tic
  datasetPath =  datasetPaths{i};

  disp(' ');
  disp([' > dataset_load_test [', datasetPath, ']']);

  assert(exist(datasetPath, 'dir') > 0, ...
    ' > Dataset folder does not exist, Please set datasetPath.');

  % load dataset
  %load_images = true;
  %t_start = 1403637135493318912;
  %t_stop = 1403637135743319040;
  t_start = 0;
  t_stop = 0;

  dataset = dataset_load(datasetPath, 't_start', t_start, 't_stop', t_stop, 'load_images', load_images);

  % plot dataset
  dataset_plot(dataset);
  toc
end