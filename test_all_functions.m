% Test all generated functions
fprintf('=== Testing All Generated Functions ===\n\n');

% Test secret_adder
fprintf('1. Testing secret_adder:\n');
try
    result = secret_adder(5, 10);
    fprintf('  secret_adder(5, 10) = %d\n', result);
catch ME
    fprintf('  Error: %s\n', ME.message);
end

% Test secret_multiplier
fprintf('\n2. Testing secret_multiplier:\n');
try
    result = secret_multiplier(3, 4);
    fprintf('  secret_multiplier(3, 4) = %d\n', result);
catch ME
    fprintf('  Error: %s\n', ME.message);
end

% Test secret_answerer
fprintf('\n3. Testing secret_answerer:\n');
try
    result = secret_answerer();
    fprintf('  secret_answerer() = %d\n', result);
catch ME
    fprintf('  Error: %s\n', ME.message);
end

% Test with different input types
fprintf('\n4. Testing input type variations:\n');
try
    result1 = secret_adder([1, 2], [3, 4]);
    fprintf('  secret_adder([1,2], [3,4]) = [%s]\n', num2str(result1));
catch ME
    fprintf('  secret_adder([1,2], [3,4]) Error: %s\n', ME.message);
end

try
    result2 = secret_adder('hello', 'world');
    fprintf('  secret_adder(''hello'', ''world'') = [%s]\n', num2str(result2));
catch ME
    fprintf('  secret_adder(''hello'', ''world'') Error: %s\n', ME.message);
end

fprintf('\n=== All Tests Completed ===\n');
