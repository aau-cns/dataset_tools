%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% created: Mar 2019
% version: 1.0.0
% authors:
%  * Roland Jung
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function dataset = tum_dataset_load(datasetPath, load_images)


  if nargin < 2
    load_images = false;
  end

  dataset = [];
  dataset.body = {};
  disp('');
  disp(' >> scanning dataset...');

  datasetFolderContent = dir(datasetPath);
  NFolderBody = length(datasetFolderContent);
  for iFolderBody = 1:NFolderBody
    if((datasetFolderContent(iFolderBody).isdir) && ...
        (datasetFolderContent(iFolderBody).name(1) ~= '.') && ...
        (datasetFolderContent(iFolderBody).name(1) == 'm'))  % just mav* folders
      bodyName = datasetFolderContent(iFolderBody).name;
      bodyFolderName = [datasetPath, '/', bodyName];

      disp(['    body detected [', bodyName, ']']);
      dataset.body{end+1}.name = bodyName;
      dataset.body{end}.sensor = {};

      % scan for sensors
      bodyFolderContent = dir(bodyFolderName);
      NFolderSensor = length(bodyFolderContent);

      % for each sensor of the body
      for iFolderSensor = 1:NFolderSensor
        if((bodyFolderContent(iFolderSensor).isdir) && ...
            (bodyFolderContent(iFolderSensor).name(1) ~= '.'))
          sensorName = bodyFolderContent(iFolderSensor).name;
          sensorFolderName = [bodyFolderName, '/', sensorName];

            dataset.body{end}.sensor{end+1} = get_sensor_specification(sensorName);
            dataset.body{end}.sensor{end}.name = sensorName;
            sensorType = dataset.body{end}.sensor{end}.sensor_type;
            dataset.body{end}.sensor{end}.data = ...
            dataset_load_sensor_data(sensorType, sensorFolderName, load_images);
            disp(['     sensor detected [', sensorName, '], [' sensorType ']']);
        end
      end

    end
  end

  assert(~isempty(dataset.body));

end


function sensor = get_sensor_specification(sensorName)

  switch(sensorName)
    % TODO: parse /dso/camchain.yaml
    % camera calibration from /dso/camchain.yaml taken!
    case 'cam0'
      sensor.sensor_type = 'camera';
      sensor.comment = 'uEye UI-3241LE-M-GL + Lensagon BF2M2020S23';
      sensor.T_BS = [-0.9995250378696743, 0.029615343885863205, -0.008522328211654736, 0.04727988224914392; ...
        0.0075019185074052044, -0.03439736061393144, -0.9993800792498829, -0.047443232143367084; ...
        -0.02989013031643309, -0.998969345370175, 0.03415885127385616, -0.0681999605066297; ...
        0.0, 0.0, 0.0, 1.0];
      sensor.rate_Hz = 20;
      sensor.resolution = [512, 512];
      sensor.camera_model = 'pinhole';
      sensor.intrinsics = [190.97847715128717, 190.9733070521226, 254.93170605935475, 256.8974428996504]; %#fu, fv, cu, cv
      sensor.distortion_model =  'radial-tangential';
      sensor.distortion_coefficients = [0.0034823894022493434, 0.0007150348452162257, -0.0020532361418706202, 0.00020293673591811182];
    case 'cam1'
      sensor.sensor_type = 'camera';
      sensor.comment = 'uEye UI-3241LE-M-GL + Lensagon BF2M2020S23';
      sensor.T_BS = [-0.9995110484978581, 0.030299116376600627, -0.0077218830287333565, -0.053697434688869734; ...
        0.008104079263822521, 0.012511643720192351, -0.9998888851620987, -0.046131737923635924; ...
        -0.030199136245891378, -0.9994625667418545, -0.012751072573940885, -0.07149261284195751; ...
        0.0, 0.0, 0.0, 1.0];
      sensor.rate_Hz = 20;
      sensor.resolution = [512, 512];
      sensor.camera_model = 'pinhole';
      sensor.intrinsics = [190.44236969414825, 190.4344384721956, 252.59949716835982, 254.91723064636983]; %#fu, fv, cu, cv
      sensor.distortion_model =  'radial-tangential';
      sensor.distortion_coefficients = [0.0034003170790442797, 0.001766278153469831, -0.00266312569781606, 0.0003299517423931039];

    % TODO: parse /dso/imu_config.yaml
    % imu calibration from /dso/imu_config.yaml taken!
    case 'imu0'
      sensor.sensor_type = 'imu';
      sensor.comment = 'Bosch BMI160 IMU';
      sensor.T_BS = eye(4);
      sensor.rate_Hz = 200;
      sensor.gyroscope_noise_density = 0.00016; %      # [ rad / s / sqrt(Hz) ]   ( gyro "white noise" )
      sensor.gyroscope_random_walk = 0.000022; %       # [ rad / s^2 / sqrt(Hz) ] ( gyro bias diffusion )
      sensor.accelerometer_noise_density =  0.0028;  % # [ m / s^2 / sqrt(Hz) ]   ( accel "white noise" )
      sensor.accelerometer_random_walk = 0.00086; %    # [ m / s^3 / sqrt(Hz) ]   ( accel bias diffusion )

    case 'mocap0'
      sensor.sensor_type = 'pose';
      sensor.comment = 'OptiTrack motion capture system';
      sensor.T_BS = eye(4);
      sensor.rate_Hz = 120;

    otherwise
      warning(['unknown sensorname:', sensorName]);
  end
end
