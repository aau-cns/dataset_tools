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
  h_arr = [];
  text_cell = {};

  i = 1;
  % obtain trajectory from position or pose sensor
  for iSensor = 1:NSensor
    sensor = body.sensor{iSensor};
    if ~isempty(body.sensor{iSensor}.data)
      t = double(body.sensor{iSensor}.data.t - body.sensor{iSensor}.data.t(1));

      h = stem(t*1e-9, i*ones(1, length(t))', 'filled', 'LineStyle', 'none','MarkerSize',1);
      
      h_arr = [h_arr, h];
      text_cell{end+1} = sensor.sensor_type;
    end
    i = i+1;
  end

  legend(h_arr, text_cell);
  xlabel('t [s]');
  ylabel('type');
  hold off;
  title('activity');

end
