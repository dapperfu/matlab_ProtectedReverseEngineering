# Examples Guide

This document provides a comprehensive guide to all examples in the MATLAB Protected Reverse Engineering toolkit, organized by difficulty level.

## Difficulty Levels

### Simple
Basic arithmetic operations with no dependencies on other protected functions.
- 1-2 inputs
- Basic operations (add, subtract, multiply, divide, power)
- No state management
- No dependencies

### Intermediate
String/array operations, conditionals, loops. May call 1-2 other protected functions.
- Multiple inputs
- Conditional logic
- Array operations
- Some chaining possible

### Intermediate (Nested)
Functions that chain/call multiple protected functions (3+ dependencies).
- Complex workflows
- Multiple function calls
- Dependency chains

### Advanced
Stateful functions, recursive functions, complex validation, file I/O simulation.
- Persistent state
- Recursion
- Complex algorithms
- Validation logic

### Advanced (Nested)
Complex workflows with multiple protected function dependencies, conditional chaining, error handling.
- Multi-stage processing
- Conditional workflows
- Error handling across function calls
- Complex orchestration

## Simple Examples

### secret_adder
**Description:** Basic addition function  
**Signature:** 2 inputs, 1 output  
**Operation:** `c = a + b`  
**Dependencies:** None  
**Example:**
```matlab
result = secret_adder(5, 10);  % Returns 15
```

### secret_subtractor
**Description:** Basic subtraction function  
**Signature:** 2 inputs, 1 output  
**Operation:** `c = a - b`  
**Dependencies:** None  
**Example:**
```matlab
result = secret_subtractor(10, 3);  % Returns 7
```

### secret_multiplier
**Description:** Basic multiplication function  
**Signature:** 2 inputs, 1 output  
**Operation:** `c = a * b`  
**Dependencies:** None  
**Example:**
```matlab
result = secret_multiplier(3, 4);  % Returns 12
```

### secret_divider
**Description:** Basic division function  
**Signature:** 2 inputs, 1 output  
**Operation:** `c = a / b`  
**Dependencies:** None  
**Example:**
```matlab
result = secret_divider(10, 2);  % Returns 5
```

### secret_power
**Description:** Exponentiation function  
**Signature:** 2 inputs, 1 output  
**Operation:** `c = a ^ b`  
**Dependencies:** None  
**Example:**
```matlab
result = secret_power(2, 3);  % Returns 8
```

## Intermediate Examples

### secret_string_concat
**Description:** String concatenation  
**Signature:** 2 inputs, 1 output  
**Operation:** Concatenates two strings  
**Dependencies:** None  
**Example:**
```matlab
result = secret_string_concat('hello', 'world');  % Returns 'helloworld'
```

### secret_array_sum
**Description:** Array summation with validation  
**Signature:** 1 input, 1 output  
**Operation:** Sums all elements in an array  
**Dependencies:** None  
**Example:**
```matlab
result = secret_array_sum([1, 2, 3, 4]);  % Returns 10
```

### secret_conditional
**Description:** Conditional logic based on threshold  
**Signature:** 2 inputs, 1 output  
**Operation:** Returns 1 if x > threshold, 0 if equal, -1 if less  
**Dependencies:** None  
**Example:**
```matlab
result = secret_conditional(5, 3);  % Returns 1
```

### secret_loop_sum
**Description:** Loop-based summation  
**Signature:** 1 input, 1 output  
**Operation:** Sums integers from 1 to N using a loop  
**Dependencies:** None  
**Example:**
```matlab
result = secret_loop_sum(5);  % Returns 15
```

## Intermediate Nested Examples

### secret_calculator
**Description:** Chains add, subtract, multiply, divide operations  
**Signature:** 3 inputs, 1 output  
**Operation:** Performs specified operation using chained protected functions  
**Dependencies:**
- secret_adder2
- secret_subtractor2
- secret_multiplier2
- secret_divider2

**Example:**
```matlab
result = secret_calculator(10, 3, 'add');  % Returns 13
```

**Dependency Graph:**
```
secret_calculator
  ├── secret_adder (for 'add')
  ├── secret_subtractor (for 'subtract')
  ├── secret_multiplier (for 'multiply')
  └── secret_divider (for 'divide')
```

### secret_pipeline
**Description:** Multi-step processing pipeline  
**Signature:** 2 inputs, 1 output  
**Operation:** Applies series of operations in sequence  
**Dependencies:**
- secret_array_sum2
- secret_multiplier2
- secret_power2

**Example:**
```matlab
result = secret_pipeline([1, 2, 3], {'sum'});  % Returns 6
```

### secret_validator_chain
**Description:** Chain multiple validation functions  
**Signature:** 2 inputs, 1 output  
**Operation:** Applies chain of validations  
**Dependencies:**
- secret_conditional2

**Example:**
```matlab
is_valid = secret_validator_chain(5, {'positive', 'threshold'});
```

### secret_math_chain
**Description:** Complex mathematical chain (add → multiply → power)  
**Signature:** 3 inputs, 1 output  
**Operation:** `((A + B) * C)^2`  
**Dependencies:**
- secret_adder2
- secret_multiplier2
- secret_power2

**Example:**
```matlab
result = secret_math_chain(1, 2, 3);  % Returns 81
```

**Dependency Graph:**
```
secret_math_chain
  ├── secret_adder (A + B)
  ├── secret_multiplier (result * C)
  └── secret_power (result^2)
```

## Advanced Examples

### secret_license_checker
**Description:** Simulated license validation logic  
**Signature:** 1 input, 1 output  
**Operation:** Validates license key using simulated rules  
**Dependencies:** None  
**Example:**
```matlab
is_valid = secret_license_checker('12345');  % Returns true
```

### secret_stateful_counter
**Description:** Persistent state management counter  
**Signature:** 1 input (optional), 1 output  
**Operation:** Maintains persistent counter across calls  
**Dependencies:** None  
**Example:**
```matlab
count1 = secret_stateful_counter(1);  % Returns 1
count2 = secret_stateful_counter(2);  % Returns 3
```

### secret_recursive_factorial
**Description:** Recursive factorial calculation  
**Signature:** 1 input, 1 output  
**Operation:** Calculates N! using recursion  
**Dependencies:** None (self-recursive)  
**Example:**
```matlab
result = secret_recursive_factorial(5);  % Returns 120
```

### secret_matrix_operations
**Description:** Complex matrix manipulations  
**Signature:** 3 inputs, 1 output  
**Operation:** Various matrix operations  
**Dependencies:** None  
**Example:**
```matlab
A = [1, 2; 3, 4];
B = [5, 6; 7, 8];
result = secret_matrix_operations(A, B, 'add');
```

### secret_file_validator
**Description:** Simulated file existence/validation logic  
**Signature:** 2 inputs, 1 output  
**Operation:** Validates file names using simulated checks  
**Dependencies:** None  
**Example:**
```matlab
is_valid = secret_file_validator('test.m', 'extension');  % Returns true
```

## Advanced Nested Examples

### secret_orchestrator
**Description:** Complex orchestration calling multiple protected functions  
**Signature:** 2 inputs, 1 output  
**Operation:** Orchestrates sequence of operations  
**Dependencies:**
- secret_array_sum2
- secret_multiplier2
- secret_adder2
- secret_power2

**Example:**
```matlab
result = secret_orchestrator([1, 2, 3], {'sum', 'multiply:2', 'power:2'});
```

### secret_workflow_engine
**Description:** Workflow with conditional logic chaining multiple operations  
**Signature:** 2 inputs, 1 output  
**Operation:** Executes workflow with conditionals  
**Dependencies:**
- secret_conditional2
- secret_adder2
- secret_multiplier2
- secret_array_sum2

**Example:**
```matlab
steps(1).type = 'conditional';
steps(1).threshold = 5;
steps(1).if_true = 'add:10';
steps(1).if_false = 'multiply:2';
result = secret_workflow_engine(3, steps);
```

### secret_license_validator_chain
**Description:** License validation calling multiple protected validation functions  
**Signature:** 2 inputs, 1 output  
**Operation:** Chains multiple validation functions  
**Dependencies:**
- secret_license_checker2
- secret_validator_chain2
- secret_file_validator2

**Example:**
```matlab
is_valid = secret_license_validator_chain('12345', {'license', 'positive'});
```

### secret_processing_pipeline
**Description:** Multi-stage processing with error handling  
**Signature:** 2 inputs, 1 output  
**Operation:** Processes data through multiple stages with error handling  
**Dependencies:**
- secret_array_sum2
- secret_multiplier2
- secret_adder2
- secret_conditional2

**Example:**
```matlab
config.stages = {'sum', 'multiply:2', 'conditional:10'};
result = secret_processing_pipeline([1, 2, 3], config);
```

## Reverse Engineering Hints

### For Simple Functions
- Test with basic numeric inputs
- Try identity values (0, 1)
- Test with negative numbers
- Check output type and size

### For Intermediate Functions
- Test with different input types (scalars, vectors, strings)
- Test edge cases (empty arrays, special values)
- Analyze conditional logic paths
- Check loop behavior

### For Nested Functions
- Identify dependency chain first
- Test each dependency independently
- Understand call order
- Check error propagation

### For Advanced Functions
- Test stateful behavior across multiple calls
- Understand recursive base cases
- Analyze validation logic
- Test with various input formats

## Testing

Use the provided test suites:
- `test_simple_examples()` - Test all simple examples
- `test_intermediate_examples()` - Test intermediate examples
- `test_intermediate_nested()` - Test nested intermediate examples
- `test_advanced_examples()` - Test advanced examples
- `test_advanced_nested()` - Test nested advanced examples
- `test_all_examples()` - Run all tests

## Dependency Resolution

When reverse engineering nested functions:
1. Identify all dependencies first
2. Ensure all dependency wrappers exist
3. Test dependencies independently
4. Test the nested function with all dependencies available
5. Use `test_dependency_chain()` to verify dependency resolution

