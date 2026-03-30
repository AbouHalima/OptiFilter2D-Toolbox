function q = noninteger(A)
% =========================================================================
% NONINTEGER
% Counts the number of non-integer coefficients in each row of matrix A.
% Used for computing Power Noise Gain (Gp).
% =========================================================================

    [n, m] = size(A); 
    q = zeros(n, 1); 
    
    for i = 1:n
        count = 0;
        for j = 1:m
            if rem(A(i,j), 1) ~= 0
                count = count + 1; 
            end
        end
        q(i) = count;
    end
end