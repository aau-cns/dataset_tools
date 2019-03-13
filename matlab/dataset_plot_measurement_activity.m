%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% created: Mar 2019
% version: 1.0.0
% authors:
%  * Roland Jung
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function dataset_plot_measurement_activity(body)
  NSensor = length(body.sensor);

  figure();
  hold on;
  h_axes = {};
  legend_desc = {};

  i = 1;
  % obtain trajectory from position or pose sensor
  for iSensor = 1:NSensor
    sensor = body.sensor{iSensor};
    t = double(body.sensor{iSensor}.data.t - body.sensor{iSensor}.data.t(1));

    h_axes(i) = {stem(t*1e-9, i*ones(1, length(t))', 'filled', 'LineStyle', 'none','MarkerSize',0.1)};
    legend_desc(i) = {sensor.sensor_type};
    i = i+1;
  end

  legend(legend_desc);
  hold off;
  title('activity');

end
