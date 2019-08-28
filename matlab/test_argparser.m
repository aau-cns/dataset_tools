function test_argparser()
  vargs = {}
  [only_timestamps, load_images, t_start, t_stop] = parse_agrs(vargs)
end


function [only_timestamps, load_images, t_start, t_stop] = parse_agrs(vargs)  
  p = inputParser;
  addParameter(p,'only_timestamps',false, @(x) islogical(x))
  addParameter(p,'load_images',false, @(x) islogical(x))
  addParameter(p,'t_start',0,@(x) isnumeric(x))
  addParameter(p,'t_stop',0,@(x) isnumeric(x))
  
  parse(p,vargs{:})
  
  only_timestamps = p.Results.only_timestamps;
  load_images = p.Results.load_images;
  t_start = p.Results.t_start;
  t_stop = p.Results.t_stop;
  assert((only_timestamps || load_images) == 0);
end
