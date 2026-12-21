%% A2. JACOBI
Jv   = simplify(jacobian(p, [q1 q2 q3 q4]));
J    = [Jv; 0 1 1 1];                  % them hang phi = q2+q3+q4
detJ = simplify(det(J));
disp('Jv ='); pretty(Jv)
disp('det(J) ='); pretty(detJ)         % = -r*a2*a3*sin(q3): ky di khi r = 0 hoac sin(q3) = 0

T02 = simplify(A1*A2); T03 = simplify(T02*A3);
Jw  = simplify([[0;0;1], A1(1:3,3), T02(1:3,3), T03(1:3,3)]);
Jfull = [Jv; Jw];                      % Jacobi hinh hoc 6x4
