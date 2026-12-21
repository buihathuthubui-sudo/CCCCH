%% A4. MO-MEN TINH DANG KY HIEU: tau = Jv' * F
syms m g real
tau = simplify(Jv.' * [0; 0; -m*g]);
disp('tau = Jv'' * F ='); pretty(tau)
