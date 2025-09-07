function varargout = secret_multiplier(varargin)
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
