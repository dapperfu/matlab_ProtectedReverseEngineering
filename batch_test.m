function results = batch_test(test_functions, verbose)
%BATCH_TEST Run tests on multiple functions systematically
%   RESULTS = BATCH_TEST() tests all wrapper functions in the current directory.
%
%   RESULTS = BATCH_TEST(TEST_FUNCTIONS) tests the specified functions.
%
%   RESULTS = BATCH_TEST(TEST_FUNCTIONS, VERBOSE) controls verbosity.
%
%   Inputs:
%       TEST_FUNCTIONS - Cell array of function names to test (optional)
%       VERBOSE - Logical flag for verbose output (default: true)
%
%   Outputs:
%       RESULTS - Structure array with test results for each function
%
%   Example:
%       results = batch_test();
%       results = batch_test({'secret_adder', 'secret_multiplier'});
%
%   See also: TEST_WRAPPER_CORRECTNESS, TEST_ALL_FUNCTIONS

    if nargin < 2
        verbose = true;
    end
    
    % Find all wrapper functions if not specified
    if nargin < 1 || isempty(test_functions)
        % Find all .m files that are wrappers (have corresponding .p2 files)
        m_files = dir('*.m');
        test_functions = {};
        
        for i = 1:length(m_files)
            [~, fcn_name, ~] = fileparts(m_files(i).name);
            p2_file = [fcn_name, '2.p'];
            
            % Skip if it's a test file or tool file
            if startsWith(fcn_name, 'test_') || ...
               startsWith(fcn_name, 'generate_') || ...
               strcmp(fcn_name, 'pcode_gen') || ...
               strcmp(fcn_name, 'batch_test')
                continue;
            end
            
            if exist(p2_file, 'file')
                test_functions{end+1} = fcn_name;
            end
        end
    end
    
    if isempty(test_functions)
        warning('MATLAB:batch_test:no_functions', ...
            'No test functions found');
        results = [];
        return;
    end
    
    if verbose
        fprintf('=== Batch Testing ===\n');
        fprintf('Testing %d function(s)\n\n', length(test_functions));
    end
    
    results = [];
    
    % Test each function
    for i = 1:length(test_functions)
        fcn_name = test_functions{i};
        
        if verbose
            fprintf('[%d/%d] Testing: %s\n', i, length(test_functions), fcn_name);
        end
        
        try
            test_result = test_wrapper_correctness(fcn_name);
            test_result.function_name = fcn_name;
            results = [results; test_result];
            
            if verbose
                fprintf('  Result: %d/%d passed\n\n', ...
                    test_result.passed, test_result.total_tests);
            end
            
        catch ME
            if verbose
                fprintf('  ERROR: %s\n\n', ME.message);
            end
            
            % Create error result
            error_result = struct();
            error_result.function_name = fcn_name;
            error_result.total_tests = 0;
            error_result.passed = 0;
            error_result.failed = 0;
            error_result.error = ME.message;
            results = [results; error_result];
        end
    end
    
    if verbose
        fprintf('=== Batch Test Summary ===\n');
        total_tests = sum([results.total_tests]);
        total_passed = sum([results.passed]);
        total_failed = sum([results.failed]);
        
        fprintf('Functions tested: %d\n', length(test_functions));
        fprintf('Total tests:      %d\n', total_tests);
        fprintf('Passed:           %d\n', total_passed);
        fprintf('Failed:            %d\n', total_failed);
        
        if total_tests > 0
            fprintf('Success Rate:      %.1f%%\n', ...
                100 * total_passed / total_tests);
        end
    end
end

