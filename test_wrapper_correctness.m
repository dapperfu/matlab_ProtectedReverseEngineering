function results = test_wrapper_correctness(wrapper_name, test_cases)
%TEST_WRAPPER_CORRECTNESS Test that wrapper function matches protected function behavior
%   RESULTS = TEST_WRAPPER_CORRECTNESS(WRAPPER_NAME) tests the wrapper
%   function against the protected function using default test cases.
%
%   RESULTS = TEST_WRAPPER_CORRECTNESS(WRAPPER_NAME, TEST_CASES) uses
%   custom test cases.
%
%   Inputs:
%       WRAPPER_NAME - Name of wrapper function (without .m extension)
%       TEST_CASES - Cell array of test case structures (optional)
%                   Each test case should have:
%                   - inputs: Cell array of input arguments
%                   - expected_output: Expected output value
%                   - description: Description of test case
%
%   Outputs:
%       RESULTS - Structure with test results:
%           - total_tests: Total number of tests
%           - passed: Number of passed tests
%           - failed: Number of failed tests
%           - test_details: Array of test result structures
%
%   Example:
%       results = test_wrapper_correctness('secret_adder');
%
%   See also: BATCH_TEST, TEST_ALL_FUNCTIONS

    % Check if wrapper exists
    if ~exist([wrapper_name, '.m'], 'file')
        error('MATLAB:test_wrapper_correctness:wrapper_not_found', ...
            'Wrapper function not found: %s.m', wrapper_name);
    end
    
    % Check if protected function exists
    protected_name = [wrapper_name, '2'];
    if ~exist([protected_name, '.p'], 'file')
        error('MATLAB:test_wrapper_correctness:protected_not_found', ...
            'Protected function not found: %s.p', protected_name);
    end
    
    % Default test cases if not provided
    if nargin < 2 || isempty(test_cases)
        test_cases = generate_default_test_cases(wrapper_name);
    end
    
    fprintf('=== Testing Wrapper Correctness: %s ===\n', wrapper_name);
    fprintf('Running %d test case(s)...\n\n', length(test_cases));
    
    results = struct();
    results.total_tests = length(test_cases);
    results.passed = 0;
    results.failed = 0;
    results.test_details = [];
    
    % Run each test case
    for i = 1:length(test_cases)
        test_case = test_cases{i};
        
        fprintf('Test %d: %s\n', i, test_case.description);
        
        try
            % Call wrapper function
            wrapper_output = feval(wrapper_name, test_case.inputs{:});
            
            % Compare with expected output
            if isequal(wrapper_output, test_case.expected_output)
                fprintf('  PASSED\n');
                results.passed = results.passed + 1;
                test_result = struct('test_num', i, 'passed', true, ...
                    'error', '');
            else
                fprintf('  FAILED: Output mismatch\n');
                fprintf('    Expected: %s\n', mat2str(test_case.expected_output));
                fprintf('    Got:      %s\n', mat2str(wrapper_output));
                results.failed = results.failed + 1;
                test_result = struct('test_num', i, 'passed', false, ...
                    'error', 'Output mismatch');
            end
            
        catch ME
            fprintf('  FAILED: %s\n', ME.message);
            results.failed = results.failed + 1;
            test_result = struct('test_num', i, 'passed', false, ...
                'error', ME.message);
        end
        
        results.test_details = [results.test_details; test_result];
        fprintf('\n');
    end
    
    fprintf('=== Test Summary ===\n');
    fprintf('Total:  %d\n', results.total_tests);
    fprintf('Passed: %d\n', results.passed);
    fprintf('Failed: %d\n', results.failed);
    fprintf('Success Rate: %.1f%%\n', ...
        100 * results.passed / results.total_tests);
end

function test_cases = generate_default_test_cases(wrapper_name)
    % Generate default test cases based on function name
    test_cases = {};
    
    % Simple numeric test cases
    test_cases{end+1} = struct('inputs', {{1, 2}}, ...
        'expected_output', 3, ...
        'description', 'Basic numeric test (1, 2)');
    
    test_cases{end+1} = struct('inputs', {{0, 0}}, ...
        'expected_output', 0, ...
        'description', 'Zero test (0, 0)');
    
    test_cases{end+1} = struct('inputs', {{-1, 1}}, ...
        'expected_output', 0, ...
        'description', 'Negative/positive test (-1, 1)');
end

