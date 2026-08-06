
clear
% disp = 0.87;
syms r1 r2 h1 h2 gamma beta alpha disp positive

eqns = [...
    beta == r1/r2,
    gamma == h1/h2,
    alpha == r1/(h1+h2)
    disp == pi * r1^2*h1 + 1/3*pi*h2*(r1^2 + r1*r2 + r2^2)
    ];

s = solve(eqns);

s