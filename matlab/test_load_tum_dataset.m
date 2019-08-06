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
  dataset = tum_dataset_load(datasetPath, 1);
  dataset_plot(dataset);
  toc
end
