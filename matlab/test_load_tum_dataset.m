%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% created: Mar 2019
% version: 1.0.0
% authors:
%  * Roland Jung
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function test_load_tum_dataset()
  close all;
  datasetPath = '/home/jungr/Downloads/visual-inertial-dataset/dataset-room6_512_16';

  tic
  dataset = tum_dataset_load(datasetPath);
  
  t_start = dataset.body{1,1}.sensor{1,3}.data.t(1000);
  t_stop = dataset.body{1,1}.sensor{1,3}.data.t(5000);
  
  dataset = tum_dataset_load(datasetPath, 't_start', t_start, 't_stop', t_stop);
  
  dataset_plot(dataset);
  toc
end
