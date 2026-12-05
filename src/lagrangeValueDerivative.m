function [value,derivative,coefficients] = lagrangeValueDerivative(xNodes,yNodes,xq)
%LAGRANGEVALUEDERIVATIVE Evalúa el polinomio de Lagrange y su derivada.
xNodes = double(xNodes(:)); yNodes = double(yNodes(:));
if numel(xNodes) ~= numel(yNodes) || numel(xNodes) < 2
    error('Se requieren al menos dos nodos compatibles.');
end
if numel(unique(xNodes)) ~= numel(xNodes)
    error('Los nodos de interpolación deben ser distintos.');
end
% Centrar los nodos en xq mejora la estabilidad numérica del polinomio.
u = xNodes-xq;
n = numel(u);
coefficients = zeros(1,n);
for i = 1:n
    basis = 1; denominator = 1;
    for j = 1:n
        if j ~= i
            basis = conv(basis,[1,-u(j)]);
            denominator = denominator*(u(i)-u(j));
        end
    end
    coefficients = coefficients + (yNodes(i)/denominator)*basis;
end
value = polyval(coefficients,0);
derivative = polyval(polyder(coefficients),0);
end
