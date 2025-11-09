function results = test_dependency_chain(function_name)
%TEST_DEPENDENCY_CHAIN Test that nested functions correctly resolve dependencies
%   RESULTS = TEST_DEPENDENCY_CHAIN(FUNCTION_NAME) tests that a function
%   with dependencies can correctly call its dependent functions.
%
%   Inputs:
%       FUNCTION_NAME - Name of function to test (wrapper or protected)
%
%   Outputs:
%       RESULTS - Structure with test results
%
%   Example:
%       results = test_dependency_chain('secret_answerer');
%
%   See also: ANALYZE_DEPENDENCIES, BATCH_TEST

    fprintf('=== Testing Dependency Chain: %s ===\n', function_name);
    
    results = struct();
    results.function_name = function_name;
    results.dependencies_found = {};
    results.dependencies_tested = {};
    results.all_passed = false;
    
    % Analyze dependencies
    protected_name = [function_name, '2'];
    if exist([protected_name, '.p'], 'file')
        try
            deps = analyze_dependencies(protected_name);
            if isfield(deps, 'direct_dependencies')
                results.dependencies_found = deps.direct_dependencies;
            end
        catch ME
            warning('Dependency analysis failed: %s', ME.message);
        end
    end
    
    fprintf('Found %d potential dependencies\n\n', length(results.dependencies_found));
    
    % Test that dependencies are available
    all_deps_available = true;
    for i = 1:length(results.dependencies_found)
        dep_name = results.dependencies_found{i};
        dep_wrapper = [dep_name, '.m'];
        dep_protected = [dep_name, '2.p'];
        
        fprintf('Checking dependency: %s...', dep_name);
        
        if exist(dep_wrapper, 'file') || exist(dep_protected, 'file')
            fprintf(' OK\n');
            results.dependencies_tested{end+1} = dep_name;
        else
            fprintf(' MISSING\n');
            all_deps_available = false;
        end
    end
    
    % Test the function itself
    fprintf('\nTesting function: %s...', function_name);
    try
        % Try a simple test call
        % This is function-specific, so we use a generic approach
        if exist([function_name, '.m'], 'file')
            % Try calling with minimal inputs
            sig = analyze_function_signature([function_name, '2']);
            if sig.inputs == 0
                result = feval(function_name);
            elseif sig.inputs == 1
                result = feval(function_name, 1);
            elseif sig.inputs == 2
                result = feval(function_name, 1, 2);
            else
                inputs = num2cell(ones(1, sig.inputs));
                result = feval(function_name, inputs{:});
            end
            fprintf(' OK\n');
            results.function_test_passed = true;
        else
            fprintf(' Wrapper not found\n');
            results.function_test_passed = false;
        end
    catch ME
        fprintf(' FAILED: %s\n', ME.message);
        results.function_test_passed = false;
        results.error = ME.message;
    end
    
    results.all_passed = all_deps_available && results.function_test_passed;
    
    fprintf('\n=== Dependency Chain Test Complete ===\n');
    fprintf('All dependencies available: %s\n', mat2str(all_deps_available));
    fprintf('Function test passed: %s\n', mat2str(results.function_test_passed));
    fprintf('Overall: %s\n', mat2str(results.all_passed));
end

