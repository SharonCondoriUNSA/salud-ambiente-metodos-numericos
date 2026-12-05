function [a,b,yEuler,rmse] = fitOdeEuler(x,y)
%FITODEEULER Ajusta y'=a+b*y a tasas observadas y aplica Euler explícito.
x = double(x(:)); y = double(y(:));
if numel(x) ~= numel(y) || numel(x) < 3 || any(diff(x) <= 0)
    error('La serie requiere tres puntos y años crecientes.');
end
dt = diff(x);
observedRate = diff(y)./dt;
midState = (y(1:end-1)+y(2:end))/2;
stateCenter = mean(midState);
stateScale = max(abs(midState-stateCenter));
if stateScale <= eps(max(1,abs(stateCenter)))
    % En una serie constante (o casi constante) los dos parámetros no son
    % identificables; se conserva la tasa media y se evita fallar la app.
    a = mean(observedRate); b = 0;
else
    % Centrar y escalar el estado evita que emisiones grandes condicionen
    % mal el sistema normal usado para ajustar la ecuación diferencial.
    scaledState = (midState-stateCenter)./stateScale;
    D = [ones(numel(dt),1),scaledState];
    normalMatrix = D'*D;
    if rcond(normalMatrix) < 1e-12
        a = mean(observedRate); b = 0;
    else
        params = gaussianSolve(normalMatrix,D'*observedRate);
        b = params(2)/stateScale;
        a = params(1)-b*stateCenter;
    end
end
yEuler = zeros(size(y)); yEuler(1) = y(1);
for k = 2:numel(y)
    h = x(k)-x(k-1);
    yEuler(k) = yEuler(k-1)+h*(a+b*yEuler(k-1));
end
rmse = sqrt(mean((y-yEuler).^2));
end
