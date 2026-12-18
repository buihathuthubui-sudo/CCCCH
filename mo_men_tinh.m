%% 4. MO-MEN TINH VA VAT TOI DA (tay duoi het tam, kg.cm)
m = cell2mat(M(:,1)).';  mv = m(end);  m0 = m(1:end-1);
L1 = P.a2/10;  L2 = P.a3/10;  L4 = P.a4/10;  l5 = 4.5;

% Giac chui xuong: P5, dau hut, vat nam duoi co tay
M2x = m(1)*L1 + sum(m(2:end))*(L1+L2);
M3x = sum(m(2:end))*L2;
% Giac duoi ngang
M2n = m(1)*L1 + m(2)*(L1+L2) + m(3)*(L1+L2+l5) + (m(4)+mv)*(L1+L2+L4);
M3n = m(2)*L2 + m(3)*(L2+l5) + (m(4)+mv)*(L2+L4);
M4n = m(3)*l5 + (m(4)+mv)*L4;

fprintf('\n4) Mo-men tinh (kg.cm)       chui xuong   ngang   %% ket 6 V   %% ket 5,5 V\n');
Mn = [M2n M3n M4n];  Mx = [M2x M3x 0];
for j = 1:3
    fprintf('   J%d                         %5.2f      %5.2f    %4.0f%%       %4.0f%%\n', ...
        j+1, Mx(j), Mn(j), 100*Mn(j)/Mst(j), 100*Mn(j)/Mst55(j));
end

% Vat toi da: J2, J3 khi giac chui xuong; J4 khi giac ngang
M0 = [m0(1)*L1 + sum(m0(2:end))*(L1+L2), sum(m0(2:end))*L2, m(3)*l5 + m(4)*L4];
arm = [L1+L2, L2, L4];
fprintf('   Vat toi da (g)     40%% ket    100%% ket\n');
for j = 1:3
    fprintf('   J%d                %6.0f     %6.0f\n', j+1, ...
        1000*(k_lv*Mst(j) - M0(j))/arm(j), 1000*(Mst(j) - M0(j))/arm(j));
end

% Mo-men dong J2 voi gia toc vai cua firmware
I2 = m(1)*(P.a2/1e3)^2 + sum(m(2:end))*((P.a2+P.a3)/1e3)^2;
td = I2*deg2rad(alpha_max(2));
fprintf('   J2: I = %.4f kg.m^2, tau_dong = %.3f N.m = %.2f kg.cm (%.0f%% tai tinh)\n', ...
    I2, td, td/0.0981, 100*td/0.0981/M2x);
