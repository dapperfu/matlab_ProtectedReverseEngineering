function result = secret_workflow_engine(input_data, workflow_steps)
%SECRET_WORKFLOW_ENGINE Workflow that chains multiple protected operations with conditionals
%   RESULT = SECRET_WORKFLOW_ENGINE(INPUT_DATA, WORKFLOW_STEPS) executes
%   a workflow with conditional logic, chaining multiple protected functions.
%
%   Inputs:
%       INPUT_DATA - Input data (numeric)
%       WORKFLOW_STEPS - Structure array with workflow steps
%
%   Outputs:
%       RESULT - Final workflow result
%
%   Dependencies:
%       - secret_conditional2
%       - secret_adder2
%       - secret_multiplier2
%       - secret_array_sum2
%
%   Example:
%       steps(1).type = 'conditional';
%       steps(1).threshold = 5;
%       steps(1).if_true = 'add:10';
%       steps(1).if_false = 'multiply:2';
%       result = secret_workflow_engine(3, steps);
%
%   See also: SECRET_CONDITIONAL, SECRET_ORCHESTRATOR

    result = input_data;
    
    for i = 1:length(workflow_steps)
        step = workflow_steps(i);
        
        switch lower(step.type)
            case 'conditional'
                % Check condition
                check = secret_conditional(result, step.threshold);
                
                if check == 1  % result > threshold
                    % Execute if_true operation
                    if isfield(step, 'if_true') && ~isempty(step.if_true)
                        result = execute_operation(result, step.if_true);
                    end
                else  % result <= threshold
                    % Execute if_false operation
                    if isfield(step, 'if_false') && ~isempty(step.if_false)
                        result = execute_operation(result, step.if_false);
                    end
                end
                
            case 'operation'
                % Direct operation
                if isfield(step, 'operation')
                    result = execute_operation(result, step.operation);
                end
                
            otherwise
                warning('Unknown workflow step type: %s', step.type);
        end
    end
end

function result = execute_operation(data, op_spec)
    % Helper function to execute operations
    parts = strsplit(op_spec, ':');
    op = parts{1};
    param = [];
    if length(parts) > 1
        param = str2double(parts{2});
    end
    
    switch lower(op)
        case 'add'
            result = secret_adder(data, param);
        case 'multiply'
            result = secret_multiplier(data, param);
        case 'sum'
            if numel(data) > 1
                result = secret_array_sum(data);
            else
                result = data;
            end
        otherwise
            result = data;
    end
end

