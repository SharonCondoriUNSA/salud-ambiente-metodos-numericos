function x = gaussianSolve(A,b)
%GAUSSIANSOLVE Resuelve A*x=b mediante Gauss con pivoteo parcial.
A = double(A); b = double(b(:));
[n,m] = size(A);
if n ~= m || numel(b) ~= n
    error('A debe ser cuadrada y compatible con b.');
end
scale = max(abs(A(:)));
if isempty(scale) || scale == 0, error('La matriz es singular.'); end
tol = eps(scale)*max(1,norm(A,inf));
for k = 1:n
    [pivot,rel] = max(abs(A(k:n,k)));
    row = k+rel-1;
    if pivot <= tol, error('El sistema es singular o está mal condicionado.'); end
    if row ~= k
        A([k row],:) = A([row k],:);
        b([k row]) = b([row k]);
    end
    for i = k+1:n
        factor = A(i,k)/A(k,k);
        A(i,k:n) = A(i,k:n)-factor*A(k,k:n);
        b(i) = b(i)-factor*b(k);
    end
end
x = zeros(n,1);
for i = n:-1:1
    x(i) = (b(i)-A(i,i+1:n)*x(i+1:n))/A(i,i);
end
end
