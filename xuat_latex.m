%% A5. XUAT HAM SO VA LATEX
fk_fun = matlabFunction(T04, 'Vars', {[q1 q2 q3 q4], [d1 a2 a3 a4]});
J_fun  = matlabFunction(J,   'Vars', {[q1 q2 q3 q4], [d1 a2 a3 a4]});
% Vi du (diem gap): fk_fun(deg2rad([-51 54.6 -67.5 -77.1]), [103 115 120 114.5])
% LaTeX: latex(T04), latex(Jv), latex(detJ)
