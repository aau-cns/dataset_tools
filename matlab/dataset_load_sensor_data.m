% ------------------------------------------------------------------------------
% Function : load sensor data
% Project  : IJRR MAV Datasets
% Author   : www.asl.ethz.ch
% Version  : V01  28AUG2015 Initial version.
% Comment  :
% Status   : under review
% ------------------------------------------------------------------------------


function data = dataset_load_sensor_data(sensorType, sensorFolderName, varargin)
[load_images, t_start, t_stop, white_list, black_list] = parse_agrs(varargin{:});
format long g;
csvFilename = [sensorFolderName, '/data.csv'];   % TODO

pathparts = strsplit(sensorFolderName,'/');
sensor_name = pathparts(end);
if ~isempty(white_list)
  if ~any_str_contained(white_list, sensor_name{1,1})
    data = [];
    return;
  end
end
if ~isempty(black_list)
  if any_str_contained(black_list, sensor_name{1,1})
    data = [];
    return;
  end
end

switch(sensorType)
  
  case 'imu'
    fileID = fopen(csvFilename);
    csvRawData = textscan(fileID, '%u64,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f', 'headerLines', 1);
    data.t = csvRawData{1}';
    data.omega = [csvRawData{2}, csvRawData{3}, csvRawData{4}]';
    data.a = [csvRawData{5}, csvRawData{6}, csvRawData{7}]';
    
    if size(data.t, 2) ~= size(data.omega, 2)
      warning(['parsing: ' csvFilename, ' at high precission failed!'])
      csvRawData = textscan(fileID, '%u64,%f,%f,%f,%f,%f,%f', 'headerLines', 1);
      data.t = csvRawData{1}';
      data.omega = [csvRawData{2}, csvRawData{3}, csvRawData{4}]';
      data.a = [csvRawData{5}, csvRawData{6}, csvRawData{7}]';
    end
      
    assert(size(data.t, 2) == size(data.omega, 2))
    assert(size(data.t, 2) == size(data.a, 2))
    
    [idx_start, idx_stop, truncate] = start_stop_idx(data.t, t_start, t_stop);
    if truncate
      data.t = truncate_arr(data.t, idx_start, idx_stop);
      data.omega = truncate_arr(data.omega, idx_start, idx_stop);
      data.a = truncate_arr(data.a, idx_start, idx_stop);
    end      
    fclose(fileID);
    
  case 'camera'
    fileID = fopen(csvFilename);
    csvRawData = textscan(fileID, '%u64,%s', 'headerLines', 1);
    data.t = csvRawData{1}';
    data.filenames = [csvRawData{2}]';
    
    [idx_start, idx_stop, truncate] = start_stop_idx(data.t, t_start, t_stop);    
    if truncate
      data.t = truncate_arr(data.t, idx_start, idx_stop);
      data.filenames = truncate_arr(data.filenames, idx_start, idx_stop);
    end

    data.images = {};
    if load_images
      tic
      idx = 1;
      for name = data.filenames      
        filename = [sensorFolderName, '/data/', name{1,1}];
        img = imread(filename);
        data.images(idx).data = img;
        idx = idx + 1;
      end
      toc
      fprintf('* %d images loaded from %s\n', idx, sensorFolderName);    
    end
    fclose(fileID);
    
  case 'position'
    fileID = fopen(csvFilename);
    csvRawData = textscan(fileID, '%u64,%.20f,%.20f,%.20f', 'headerLines', 1);
    data.t = csvRawData{1}'; 
    data.p_RS_R = [csvRawData{2}, csvRawData{3}, csvRawData{4}]';
    
    assert(size(data.t, 2) == size(data.p_RS_R, 2))
    
    [idx_start, idx_stop, truncate] = start_stop_idx(data.t, t_start, t_stop); 
    if truncate
      data.t = truncate_arr(data.t, idx_start, idx_stop);
      data.p_RS_R = truncate_arr(data.p_RS_R, idx_start, idx_stop);
    end
    fclose(fileID);
    
  case 'pose'
    fileID = fopen(csvFilename);
    csvRawData = ...
      textscan(fileID, '%u64,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f', 'headerLines', 1);
    data.t = csvRawData{1}';
    data.p_RS_R = [csvRawData{2}, csvRawData{3}, csvRawData{4}]';
    data.q_RS = ...
        q_min([csvRawData{5}, csvRawData{6}, csvRawData{7}, csvRawData{8}]');
    
    assert(size(data.t, 2) == size(data.p_RS_R, 2))
    assert(size(data.t, 2) == size(data.q_RS, 2))
      
    [idx_start, idx_stop, truncate] = start_stop_idx(data.t, t_start, t_stop);  
    if truncate
      data.t = truncate_arr(data.t, idx_start, idx_stop);
      data.p_RS_R = truncate_arr(data.p_RS_R, idx_start, idx_stop);
      data.q_RS = truncate_arr(data.q_RS, idx_start, idx_stop);      
    end

    fclose(fileID);
    
  case 'visual-inertial'
    fileID = fopen(csvFilename);
    csvRawData = ...
      textscan(fileID, ....
      '%u64,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f,%.20f', ...
      'headerLines', 1);
  
    data.t = csvRawData{1}';
    data.p_RS_R = [csvRawData{2}, csvRawData{3}, csvRawData{4}]';
    data.q_RS = ...
      q_min([csvRawData{5}, csvRawData{6}, csvRawData{7}, csvRawData{8}]');
    data.v_RS_R = [csvRawData{9}, csvRawData{10}, csvRawData{11}]';
    data.bw_S = [csvRawData{12}, csvRawData{13}, csvRawData{14}]';
    data.ba_S = [csvRawData{15}, csvRawData{16}, csvRawData{17}]';    
    
    
    assert(size(data.t, 2) == size(data.p_RS_R, 2))
    assert(size(data.t, 2) == size(data.q_RS, 2))
    assert(size(data.t, 2) == size(data.v_RS_R, 2))
    assert(size(data.t, 2) == size(data.bw_S, 2))
    assert(size(data.t, 2) == size(data.ba_S, 2))

    
    [idx_start, idx_stop, truncate] = start_stop_idx(data.t, t_start, t_stop);  
    if truncate
      data.t = truncate_arr(data.t, idx_start, idx_stop);
      data.p_RS_R = truncate_arr(data.p_RS_R, idx_start, idx_stop);
      data.q_RS = truncate_arr(data.q_RS, idx_start, idx_stop); 
      data.v_RS_R = truncate_arr(data.v_RS_R, idx_start, idx_stop);
      data.bw_S = truncate_arr(data.bw_S, idx_start, idx_stop); 
      data.ba_S = truncate_arr(data.ba_S, idx_start, idx_stop);         
    end

    fclose(fileID);
    
  case 'camera_target'
    
    % target points
    csvFilenameTarget = [sensorFolderName, '/data_target.csv'];
    fileIDTarget = fopen(csvFilenameTarget);
    csvRawDataTarget = textscan(fileIDTarget, '%f,');
    NTargetPoints = length(csvRawDataTarget{1}) / 3;
    data.targetPoints_ = reshape(csvRawDataTarget{1}, NTargetPoints, 3)';
    fclose(fileIDTarget);
    
    % undistorted measurements
    csvFilenameUndistorted = [sensorFolderName, '/data_undistorted.csv'];
    fileIDUndistorted = fopen(csvFilenameUndistorted);
    csvRawDataUndistorted = ...
      textscan(fileIDUndistorted, ...
      ['%u64', repmat(',%f', 1, NTargetPoints * 3), '\n'], ...
      'headerLines', 0);
    X = [csvRawDataUndistorted{2:end}];
    NFrames = length(csvRawDataUndistorted{1});
    data.undistortedMeasurements_ = {};
    for nf = 1:NFrames
      data.undistortedMeasurements_{nf} = reshape(X(nf, :), 3, NTargetPoints);
    end
    data.t_m_ = [csvRawDataUndistorted{1}]';
    
    [idx_start, idx_stop, truncate] = start_stop_idx(data.t_m_, t_start, t_stop); 
    if truncate
      data.t_m_ = truncate_arr(data.t_m_, idx_start, idx_stop);
      data.undistortedMeasurements_ = truncate_arr(data.undistortedMeasurements_, idx_start, idx_stop);
    end    
    
    fclose(fileIDUndistorted);
    
    % pose estimates T_t_c (camera to target)
    csvFilenamePoseEstimates = [sensorFolderName, '/data_pose_estimates.csv'];
    fileIDPoseEstimates = fopen(csvFilenamePoseEstimates);
    csvRawDataPoseEstimates = ...
      textscan(fileIDPoseEstimates, ...
      ['%u64', repmat(',%f', 1, 4*4), '\n'], ...
      'headerLines', 0);
    X = [csvRawDataPoseEstimates{2:end}];
    data.t = [csvRawDataPoseEstimates{1}]';    
    NFrames = length(csvRawDataUndistorted{1});
    for nf = 1:NFrames
      data.T_TC_{nf} = reshape(X(nf, :), 4, 4)';
      data.q_TC_(:, nf) = q_C2q(data.T_TC_{nf}(1:3, 1:3));
      data.p_TC_T_(:, nf) = data.T_TC_{nf}(1:3, 4);
    end
    
    [idx_start, idx_stop, truncate] = start_stop_idx(data.t, t_start, t_stop); 
    if truncate
      data.t = truncate_arr(data.t, idx_start, idx_stop);
      data.data.T_TC_ = truncate_arr(data.data.T_TC_, idx_start, idx_stop); 
      data.q_TC_ = truncate_arr(data.q_TC_, idx_start, idx_stop);    
      data.p_TC_T_ = truncate_arr(data.p_TC_T_, idx_start, idx_stop);      
    end
    fclose(fileIDPoseEstimates);
    
  case 'pointcloud'
    data = [];
    
  otherwise
    assert(false, 'unknown sensor type');
    
end

end

function data_arr = truncate_arr(data_arr, idx_start, idx_stop)
  data_arr = data_arr(:, idx_start:idx_stop);
end

function [idx_start, idx_stop, truncate] = start_stop_idx(t_arr, t_start, t_stop)
  idx_start = 1;
  idx_stop = length(t_arr);
  truncate = false;
  if t_start > 0.0
    idx_start = time2idx(t_arr, t_start, 1);
    truncate = true;
  end
  if t_stop ~= inf && t_stop > 0.0
    idx_stop = time2idx(t_arr, t_stop, 1);
    truncate = true;
  end
end


function [load_images, t_start, t_stop, white_list, black_list] = parse_agrs(varargin)  
  p = inputParser;
  p.KeepUnmatched = true; 
  addParameter(p,'load_images',false, @(x) islogical(x));
  addParameter(p,'t_start',0,@(x) isnumeric(x));
  addParameter(p,'t_stop',0,@(x) isnumeric(x));
  addParameter(p,'white_list',{},@(x) iscell(x));
  addParameter(p,'black_list',{},@(x) iscell(x));
  parse(p,varargin{:});
  
  load_images = p.Results.load_images;
  t_start = p.Results.t_start;
  t_stop = p.Results.t_stop;
  white_list = p.Results.white_list;
  black_list = p.Results.black_list;
end


function idx = time2idx(t_arr, t_sec, epsilon)
  if nargin < 3
    epsilon = 1e-9;   
  end
% t_arr needs to be sorted!
  if isempty(t_arr)
    idx = [];
    return;
  end
  
  idx = find(t_arr >= t_sec, 1);
  
  if isempty(idx)
    idx = find(t_arr >= (t_sec-epsilon), 1);
    if isempty(idx)
      warning('index not found!');
      idx = 1;
      return;
    end
  end
  
  t_ref = t_arr(idx);

  if idx > 1 
    t_ref2 = t_arr(idx-1);
    if abs(t_sec - t_ref) > abs(t_sec - t_ref2)
      idx = idx-1;
    end
  end

end


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% created: Feb 2021
% version: 1.0.0
% authors:
% * Roland Jung (roland.jung@aau.at)
% (C) Alpen-Adria-Universität Klagenfurt: IST-CNS, KPK
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% example:
% >> state_ids =  {'q_gi', 'p_gi', 'v_gi', 'b_a', 'b_w'}
% >> pattern = 'v_gi-IMU';
% >> assert(any_str_contained(state_ids, pattern) == 1)
%
function val = any_str_contained(str_carr, pattern)
  assert(ischar(pattern));
  if ~iscell(str_carr) 
    assert(ischar(str_carr), 'expected cell array of strings!'); 
    str_carr = {str_carr};
  end

  val = false;
  for key = str_carr
    if strncmp(key{1}, pattern, length(key{1}))
      val = true;
      return;
    end
  end
end
 

