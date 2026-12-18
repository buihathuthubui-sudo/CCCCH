%% A1. DONG HOC THUAN
A24 = simplify(combine(A2*A3*A4, 'sincos'));
T04 = simplify(A1*A24);
disp('T04 = '); pretty(T04)
p = T04(1:3,4);
disp('x ='); pretty(p(1)); disp('y ='); pretty(p(2)); disp('z ='); pretty(p(3));
% Mong doi: x = c1*r, y = s1*r, z = d1 + a2*s2 + a3*s23 + a4*s234, r = a2*c2 + a3*c23 + a4*c234
