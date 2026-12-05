function [root,bracket,iterations] = bisectionRoot(fun,xMin,xMax,tol,maxIterations)
%BISECTIONROOT Busca el primer cruce de fun en el intervalo mediante bisección.
if nargin < 4 || isempty(tol), tol = 1e-8; end
if nargin < 5 || isempty(maxIterations), maxIterations = 200; end
root = NaN; bracket = [NaN NaN]; iterations = 0;
if ~(xMin < xMax), return; end
scan = linspace(xMin,xMax,500);
values = arrayfun(fun,scan);
for k = 1:numel(scan)-1
    fa = values(k); fb = values(k+1);
    if ~isfinite(fa) || ~isfinite(fb), continue; end
    if fa == 0
        root = scan(k); bracket = [scan(k),scan(k)]; return
    end
    if sign(fa) == sign(fb), continue; end
    a = scan(k); b = scan(k+1); bracket = [a,b];
    for iterations = 1:maxIterations
        mid = a+(b-a)/2; fm = fun(mid);
        if abs(fm) <= tol || abs(b-a) <= tol*(1+abs(mid))
            root = mid; return
        end
        if sign(fa) ~= sign(fm)
            b = mid;
        else
            a = mid; fa = fm;
        end
    end
    root = a+(b-a)/2; return
end
if values(end) == 0
    root = scan(end); bracket = [scan(end),scan(end)];
end
end
