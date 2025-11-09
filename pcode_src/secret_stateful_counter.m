function count = secret_stateful_counter(increment)
%SECRET_STATEFUL_COUNTER Persistent state management counter
%   COUNT = SECRET_STATEFUL_COUNTER(INCREMENT) maintains a persistent
%   counter that increments by INCREMENT each time the function is called.
%
%   Inputs:
%       INCREMENT - Amount to increment counter (default: 1)
%
%   Outputs:
%       COUNT - Current counter value
%
%   Example:
%       count1 = secret_stateful_counter(1);  % Returns 1
%       count2 = secret_stateful_counter(2);  % Returns 3
%       count3 = secret_stateful_counter(1);  % Returns 4
%
%   See also: PERSISTENT

    persistent counter;
    
    if isempty(counter)
        counter = 0;
    end
    
    if nargin < 1
        increment = 1;
    else
        increment = increment;
    end
    
    counter = counter + increment;
    count = counter;
end

