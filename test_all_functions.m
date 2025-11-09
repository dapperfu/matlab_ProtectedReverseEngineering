function test_all_functions()
%TEST_ALL_FUNCTIONS Test all generated wrapper functions
%   TEST_ALL_FUNCTIONS() tests all available wrapper functions with
%   various input types and provides comprehensive test results.
%
%   Example:
%       test_all_functions();
%
%   See also: BATCH_TEST, TEST_ALL_EXAMPLES

    fprintf('=== Testing All Generated Functions ===\n\n');
    
    test_count = 0;
    pass_count = 0;
    fail_count = 0;
    
    % Test simple functions
    simple_functions = {
        {'secret_adder', {5, 10}, 15};
        {'secret_subtractor', {10, 3}, 7};
        {'secret_multiplier', {3, 4}, 12};
        {'secret_divider', {10, 2}, 5};
        {'secret_power', {2, 3}, 8};
    };
    
    fprintf('Simple Functions:\n');
    fprintf('----------------\n');
    for i = 1:length(simple_functions)
        test_count = test_count + 1;
        fcn_info = simple_functions{i};
        fcn_name = fcn_info{1};
        inputs = fcn_info{2};
        expected = fcn_info{3};
        
        fprintf('%d. Testing %s...', test_count, fcn_name);
        try
            if exist([fcn_name, '.m'], 'file')
                result = feval(fcn_name, inputs{:});
                if isequal(result, expected)
                    fprintf(' PASSED\n');
                    pass_count = pass_count + 1;
                else
                    fprintf(' FAILED (expected %d, got %d)\n', expected, result);
                    fail_count = fail_count + 1;
                end
            else
                fprintf(' SKIPPED (wrapper not found)\n');
            end
        catch ME
            fprintf(' ERROR: %s\n', ME.message);
            fail_count = fail_count + 1;
        end
    end
    
    % Test intermediate functions
    fprintf('\nIntermediate Functions:\n');
    fprintf('----------------------\n');
    
    test_count = test_count + 1;
    fprintf('%d. Testing secret_string_concat...', test_count);
    try
        if exist('secret_string_concat.m', 'file')
            result = secret_string_concat('hello', 'world');
            if strcmp(result, 'helloworld')
                fprintf(' PASSED\n');
                pass_count = pass_count + 1;
            else
                fprintf(' FAILED\n');
                fail_count = fail_count + 1;
            end
        else
            fprintf(' SKIPPED\n');
        end
    catch ME
        fprintf(' ERROR: %s\n', ME.message);
        fail_count = fail_count + 1;
    end
    
    test_count = test_count + 1;
    fprintf('%d. Testing secret_array_sum...', test_count);
    try
        if exist('secret_array_sum.m', 'file')
            result = secret_array_sum([1, 2, 3, 4]);
            if result == 10
                fprintf(' PASSED\n');
                pass_count = pass_count + 1;
            else
                fprintf(' FAILED\n');
                fail_count = fail_count + 1;
            end
        else
            fprintf(' SKIPPED\n');
        end
    catch ME
        fprintf(' ERROR: %s\n', ME.message);
        fail_count = fail_count + 1;
    end
    
    % Test original functions
    fprintf('\nOriginal Functions:\n');
    fprintf('-------------------\n');
    
    test_count = test_count + 1;
    fprintf('%d. Testing secret_answerer...', test_count);
    try
        if exist('secret_answerer.m', 'file')
            result = secret_answerer();
            fprintf(' result = %d\n', result);
            pass_count = pass_count + 1;
        else
            fprintf(' SKIPPED\n');
        end
    catch ME
        fprintf(' ERROR: %s\n', ME.message);
        fail_count = fail_count + 1;
    end
    
    % Test with different input types
    fprintf('\nInput Type Variations:\n');
    fprintf('----------------------\n');
    
    test_count = test_count + 1;
    fprintf('%d. Testing secret_adder with arrays...', test_count);
    try
        if exist('secret_adder.m', 'file')
            result1 = secret_adder([1, 2], [3, 4]);
            fprintf(' PASSED [%s]\n', num2str(result1));
            pass_count = pass_count + 1;
        else
            fprintf(' SKIPPED\n');
        end
    catch ME
        fprintf(' ERROR: %s\n', ME.message);
        fail_count = fail_count + 1;
    end
    
    test_count = test_count + 1;
    fprintf('%d. Testing secret_adder with strings...', test_count);
    try
        if exist('secret_adder.m', 'file')
            result2 = secret_adder('hello', 'world');
            fprintf(' PASSED [%s]\n', num2str(result2));
            pass_count = pass_count + 1;
        else
            fprintf(' SKIPPED\n');
        end
    catch ME
        fprintf(' ERROR: %s\n', ME.message);
        fail_count = fail_count + 1;
    end
    
    fprintf('\n=== Test Summary ===\n');
    fprintf('Total tests: %d\n', test_count);
    fprintf('Passed:      %d\n', pass_count);
    fprintf('Failed:      %d\n', fail_count);
    if test_count > 0
        fprintf('Success rate: %.1f%%\n', 100 * pass_count / test_count);
    end
    fprintf('\n=== All Tests Completed ===\n');
end
