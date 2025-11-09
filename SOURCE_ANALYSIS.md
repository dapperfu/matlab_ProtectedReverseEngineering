# Source Code Analysis

## Current Architecture

### Project Structure
- `pcode_src/` - Contains source MATLAB functions that get compiled to `.p` files
- Root directory - Contains wrapper functions and analysis tools
- Jupyter notebooks - Analysis and demonstration tools

### Existing Examples
1. **secret_adder.m** - Simple addition function (2 inputs, 1 output)
2. **secret_multiplier.m** - Simple multiplication function (2 inputs, 1 output)
3. **secret_answerer.m** - Nested example that calls secret_adder and secret_multiplier (0 inputs, 1 output)

### Current Tools
- `pcode_gen.m` - Generates `.p` files from source (currently only processes first file due to `break`)
- `test_all_functions.m` - Basic testing framework
- `varargin_prediction_examples.m` - Advanced prediction techniques demonstration

### Wrapper Pattern
All wrappers follow this pattern:
```matlab
function varargout = function_name(varargin)
    varargout = {};
    wrapped_fcn = sprintf('%s2', mfilename);
    if nargout(wrapped_fcn) == 0
        feval(wrapped_fcn, varargin{:});
    else
        out = feval(wrapped_fcn, varargin{:});
        if ~isempty(out)
            if iscell(out)
                varargout = out;
            else
                varargout = {out};
            end
        end
    end
end
```

### Areas for Improvement
1. **pcode_gen.m** - Needs to process all files, handle errors, report progress
2. **Dependency Handling** - No automatic dependency resolution for nested functions
3. **Documentation** - Functions lack help documentation
4. **Testing** - Limited test coverage, no systematic test framework
5. **Analysis Tools** - Currently in Jupyter notebooks, need MATLAB-native versions
6. **I/O** - No structured way to save/load analysis results

### Patterns Identified
- All protected functions are renamed with `2` suffix (e.g., `secret_adder.p` → `secret_adder2.p`)
- Wrappers use `mfilename` to determine wrapped function name
- `feval` is used to call protected functions dynamically
- `nargout` is checked to determine if function returns values

