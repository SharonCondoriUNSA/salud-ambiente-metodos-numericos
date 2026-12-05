function [trapArea,simpsonArea,note] = integrateSeries(x,y)
%INTEGRATESERIES Compara trapecio compuesto y Simpson 1/3 si procede.
x = double(x(:)); y = double(y(:));
if numel(x) ~= numel(y) || numel(x) < 2 || any(diff(x) <= 0)
    error('x e y requieren al menos dos puntos con x creciente.');
end
dx = diff(x);
trapArea = sum(dx.*(y(1:end-1)+y(2:end))/2);
simpsonArea = NaN;
if numel(x) < 3
    note = 'Simpson requiere al menos tres puntos.'; return
end
h = mean(dx);
if max(abs(dx-h)) > 1e-8*max(1,abs(h))
    note = 'Malla no uniforme: se informa solo trapecio.'; return
end
% Simpson 1/3 requiere un número par de intervalos.
lastSimpson = numel(x);
needsLastTrap = mod(numel(x)-1,2) == 1;
if needsLastTrap, lastSimpson = numel(x)-1; end
if lastSimpson < 3
    note = 'No hay suficientes intervalos uniformes para Simpson.'; return
end
ys = y(1:lastSimpson);
simpsonArea = h/3*(ys(1)+ys(end) + ...
    4*sum(ys(2:2:end-1)) + 2*sum(ys(3:2:end-2)));
if needsLastTrap
    simpsonArea = simpsonArea + dx(end)*(y(end-1)+y(end))/2;
    note = 'Simpson 1/3 más trapecio en el intervalo final.';
else
    note = 'Simpson 1/3 en la malla uniforme.';
end
end
