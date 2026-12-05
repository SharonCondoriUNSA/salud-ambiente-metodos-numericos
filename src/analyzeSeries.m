function R = analyzeSeries(x,y,estimateYear,target,unit)
%ANALYZESERIES Aplica seis bloques del curso a una serie temporal.
% x: años crecientes; y: indicador en la unidad indicada por unit.

x = double(x(:)); y = double(y(:));
if numel(x) ~= numel(y) || numel(x) < 3 || ...
        any(~isfinite(x)) || any(~isfinite(y))
    error('La serie requiere al menos tres pares de datos finitos.');
end
if any(diff(x) <= 0)
    error('Los años deben estar ordenados y no repetirse.');
end
if ~isfinite(estimateYear) || estimateYear < x(1) || estimateYear > x(end)
    error('El año de interpolación debe estar dentro del periodo observado.');
end
if ~isfinite(target)
    error('El valor objetivo debe ser finito.');
end

% Ecuaciones algebraicas y mínimos cuadrados: se escala el año para estabilidad.
R.center = mean(x);
R.scale = max(abs(x-R.center));
if R.scale == 0, R.scale = 1; end
z = (x-R.center)./R.scale;
R.degree = min(2,numel(x)-1);
X = ones(numel(x),R.degree+1);
for p = 1:R.degree, X(:,p+1) = z.^p; end
R.coeff = gaussianSolve(X'*X,X'*y);
R.fitValues = X*R.coeff;
R.residuals = y-R.fitValues;
R.mae = mean(abs(R.residuals));
R.rmse = sqrt(mean(R.residuals.^2));
R.maxError = max(abs(R.residuals));
ssTotal = sum((y-mean(y)).^2);
if ssTotal > 0
    R.rSquared = 1-sum(R.residuals.^2)/ssTotal;
else
    R.rSquared = NaN;
end

% Interpolación polinómica local de Lagrange con hasta tres nodos observados.
[~,nearest] = sort(abs(x-estimateYear));
nodeIndices = sort(nearest(1:min(3,numel(x))));
R.lagrangeNodes = x(nodeIndices);
R.lagrangeValues = y(nodeIndices);
[R.interpolated,R.derivativeAtEstimate] = lagrangeValueDerivative( ...
    R.lagrangeNodes,R.lagrangeValues,estimateYear);
R.interpolationYear = estimateYear;
R.fitAtEstimate = polyval(flipud(R.coeff(:)), ...
    (estimateYear-R.center)/R.scale);

% Ecuaciones no lineales: primer cruce detectable mediante bisección.
f = @(year) polyval(flipud(R.coeff(:)), ...
    (year-R.center)/R.scale)-target;
[R.crossingYear,R.crossingBracket,R.crossingIterations] = ...
    bisectionRoot(f,x(1),x(end),1e-8,200);
R.target = target;

% Integración y derivación numérica.
[R.trapezoidArea,R.simpsonArea,R.integrationNote] = integrateSeries(x,y);
R.periodAverage = R.trapezoidArea/(x(end)-x(1));
R.derivative = finiteDifference(x,y);
R.lastSlope = R.derivative(end);

% Ecuación diferencial empírica y'=a+b*y, integrada con Euler explícito.
[R.odeA,R.odeB,R.eulerValues,R.eulerRmse] = fitOdeEuler(x,y);
R.x = x; R.y = y; R.unit = unit;

if isfinite(R.crossingYear)
    crossingText = sprintf('Primer cruce en %.2f (bisección, %d iteraciones).', ...
        R.crossingYear,R.crossingIterations);
else
    crossingText = 'No hay cruce del objetivo dentro del periodo observado.';
end
if isfinite(R.simpsonArea)
    integrationText = sprintf('Trapecio %.4g y Simpson %.4g %s·año.', ...
        R.trapezoidArea,R.simpsonArea,unit);
else
    integrationText = sprintf('Trapecio %.4g %s·año; Simpson no aplica: %s', ...
        R.trapezoidArea,unit,R.integrationNote);
end
integrationText = sprintf('%s Derivada Lagrange en %.2f: %.4g %s/año.', ...
    integrationText,estimateYear,R.derivativeAtEstimate,unit);
coefficientText = sprintf('c = [%.4g, %.4g, %.4g]', ...
    coefficientAt(R.coeff,1),coefficientAt(R.coeff,2),coefficientAt(R.coeff,3));
if isfinite(R.rSquared)
    fitSummary = sprintf('Lagrange %.4g %s; R²=%.3f', ...
        R.interpolated,unit,R.rSquared);
else
    fitSummary = sprintf('Lagrange %.4g %s; R² no definido',R.interpolated,unit);
end
odeText = sprintf('Euler explícito: RMSE %.4g %s; y''=%.4g %+.4g y.', ...
    R.eulerRmse,unit,R.odeA,R.odeB);
R.table = { ...
    '1. Teoría de errores',sprintf('MAE %.4g %s; RMSE %.4g %s; máx. %.4g %s', ...
        R.mae,unit,R.rmse,unit,R.maxError,unit), ...
        'Errores residuales del ajuste frente a observaciones; no son incertidumbre oficial.'; ...
    '2. Ecuaciones no lineales',crossingText, ...
        'Bisección resuelve ajuste(t) menos valor objetivo igual a cero.'; ...
    '3. Ecuaciones algebraicas',coefficientText, ...
        'Gauss con pivoteo parcial resuelve el sistema normal del ajuste escalado.'; ...
    '4. Ajuste e interpolación',fitSummary, ...
        sprintf('Mínimos cuadrados de grado %d y Lagrange local con hasta tres nodos.',R.degree); ...
    '5. Integración y derivación',integrationText, ...
        sprintf('Trapecio compuesto; Simpson cuando la malla lo permite. Diferencias finitas al final: %.4g %s/año.', ...
        R.lastSlope,unit); ...
    '6. Ecuaciones diferenciales',odeText, ...
        'Modelo empírico de primer orden integrado con Euler; no es pronóstico ni causalidad.'};
end

function value = coefficientAt(c,index)
if numel(c) >= index, value = c(index); else, value = 0; end
end
