function test_dataset_load_sensor_data()
  sensorType = 'imu';
  sensorFolderName = '/home/jungr/Downloads/machine_hall/03_med/mav0/imu0';

  sensor_t = dataset_load_sensor_data(sensorType, sensorFolderName);
  
  t_start = sensor_t.t(1000);
  t_stop = sensor_t.t(1050);
  
  sensor_i_trunc = dataset_load_sensor_data(sensorType, sensorFolderName, 't_start', t_start, 't_stop', t_stop);  

  
  sensorType = 'camera';
  sensorFolderName = '/home/jungr/Downloads/machine_hall/03_med/mav0/cam0';
  sensor_c_trunc = dataset_load_sensor_data(sensorType, sensorFolderName, 't_start', t_start, 't_stop', t_stop, 'load_images', true);  
  
   sensor_c_trunc = dataset_load_sensor_data(sensorType, sensorFolderName, 't_start', t_start, 't_stop', t_stop, 'load_images', true);  
   
  
end 
