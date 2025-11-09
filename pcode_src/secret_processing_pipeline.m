function result = secret_processing_pipeline(data, pipeline_config)
%SECRET_PROCESSING_PIPELINE Multi-stage processing with error handling across protected function calls
%   RESULT = SECRET_PROCESSING_PIPELINE(DATA, PIPELINE_CONFIG) processes
%   data through multiple stages, each calling protected functions, with
%   error handling.
%
%   Inputs:
%       DATA - Input data
%       PIPELINE_CONFIG - Structure with pipeline configuration
%
%   Outputs:
%       RESULT - Processed result
%
%   Dependencies:
%       - secret_array_sum2
%       - secret_multiplier2
%       - secret_adder2
%       - secret_conditional2
%
%   Example:
%       config.stages = {'sum', 'multiply:2', 'conditional:10'};
%       result = secret_processing_pipeline([1, 2, 3], config);
%
%   See also: SECRET_PIPELINE, SECRET_ORCHESTRATOR

    result = data;
    
    if ~isfield(pipeline_config, 'stages')
        error('Pipeline config must have ''stages'' field');
    end
    
    for i = 1:length(pipeline_config.stages)
        stage = pipeline_config.stages{i};
        
        try
            % Parse stage specification
            parts = strsplit(stage, ':');
            op = parts{1};
            param = [];
            if length(parts) > 1
                param = str2double(parts{2});
            end
            
            % Execute stage
            switch lower(op)
                case 'sum'
                    if isnumeric(result) && numel(result) > 1
                        result = secret_array_sum(result);
                    end
                case 'multiply'
                    if isnumeric(result) && isscalar(result) && ~isempty(param)
                        result = secret_multiplier(result, param);
                    end
                case 'add'
                    if isnumeric(result) && isscalar(result) && ~isempty(param)
                        result = secret_adder(result, param);
                    end
                case 'conditional'
                    if isnumeric(result) && isscalar(result) && ~isempty(param)
                        check = secret_conditional(result, param);
                        if check ~= 1
                            warning('Conditional check failed at stage %d', i);
                        end
                    end
                otherwise
                    warning('Unknown stage operation: %s', op);
            end
            
        catch ME
            % Error handling: log and continue or stop based on config
            if isfield(pipeline_config, 'stop_on_error') && ...
               pipeline_config.stop_on_error
                error('Pipeline failed at stage %d: %s', i, ME.message);
            else
                warning('Pipeline stage %d failed: %s', i, ME.message);
            end
        end
    end
end

