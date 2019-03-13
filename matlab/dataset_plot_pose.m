%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% created: Mar 2019
% version: 1.0.0
% authors:
%  * Roland Jung
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

function dataset_plot_pose(body)

  NSensor = length(body.sensor);

  q_RS_ = zeros(4, 0);
  p_RS_R_ = zeros(3, 0);

  % obtain trajectory from position or pose sensor
  for iSensor = 1:NSensor
    sensor = body.sensor{iSensor};
    if(strcmp(sensor.sensor_type, 'visual-inertial')) || (strcmp(sensor.sensor_type, 'pose'))
      q_RS_ = body.sensor{iSensor}.data.q_RS;
      p_RS_R_ = body.sensor{iSensor}.data.p_RS_R;
      t = double(body.sensor{iSensor}.data.t - body.sensor{iSensor}.data.t(1));
      break;
    end
  end

  figure();
  hold on;
  grid on;
  subplot(2, 1, 1);
  plot(t*1e-9, p_RS_R_');
  title(['position: ', body.name]);
  xlabel('t [s]');
  ylabel('p [m]');
  subplot(2, 1, 2);
  plot(t*1e-9, q_RS_);
  title(['orientation: ', body.name]);
  xlabel('t [s]');
  ylabel('q [quat]');
  ylim([-1.1, 1.1]);
  hold off;
  title('body pose');

end
