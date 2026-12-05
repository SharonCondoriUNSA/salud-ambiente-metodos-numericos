function dydx = finiteDifference(x,y)
%FINEDIFFERENCE Diferencias unilaterales en extremos y centradas al interior.
x = double(x(:)); y = double(y(:));
if numel(x) ~= numel(y) || numel(x) < 2 || any(diff(x) <= 0)
    error('x e y requieren al menos dos puntos con x creciente.');
end
n = numel(x); dydx = zeros(n,1);
dydx(1) = (y(2)-y(1))/(x(2)-x(1));
dydx(end) = (y(end)-y(end-1))/(x(end)-x(end-1));
for k = 2:n-1
    dydx(k) = (y(k+1)-y(k-1))/(x(k+1)-x(k-1));
end
end
