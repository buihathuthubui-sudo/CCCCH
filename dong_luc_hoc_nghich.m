%% 5. DONG LUC HOC NGHICH MOT CHU TRINH GAP - THA (theo autopick.py)
% tau_i = sum_k m_k (dp_k/dq_i)' (a_k + [0;0;g]), khoi luong diem, a_k tu quy dao.
V_TRAVEL = 60;  V_UD = 40;  v_slow = 10;  a_off = 15;  zt = 125;   % autopick.py, settings.json
t_hold = 0.8;  t_rel = 0.8;
b = deg2rad([day.pick(1) day.place(1)]);
rp = day.pick(2:3);  rl = day.place(2:3);
% {r z dich, toc do, goc de dich, dang hut, co vat}
S = { [rp(1) zt],        V_TRAVEL, b(1), 0, 0;
      rp + [0 a_off],    V_UD,     b(1), 0, 0;
      rp,                v_slow,   b(1), 0, 0;
      t_hold,            0,        0,    1, 0;
      rp + [0 a_off],    v_slow,   b(1), 1, 1;
      [rp(1) zt],        V_UD,     b(1), 1, 1;
      [rl(1) zt],        V_TRAVEL, b(2), 1, 1;
      rl + [0 a_off],    V_UD,     b(2), 1, 1;
      rl,                v_slow,   b(2), 1, 1;
      t_rel,             0,        0,    0, 0;
      rl + [0 a_off],    v_slow,   b(2), 0, 0;
      [rl(1) zt],        V_UD,     b(2), 0, 0 };
q = ik_arm(diem_day([day.place(1) rl(1) zt]), phi_tool, -1, Papp);
Q = []; Fl = [];
for s = 1:size(S,1)
    if S{s,2} == 0
        n = round(S{s,1}/dt);  Qs = repmat(q, n, 1);
    else
        Qs = doan_thang(q, S{s,1}, S{s,2}, S{s,3}, S{s,4}, Papp, omega_max, alpha_max, dt);
    end
    Q = [Q; Qs]; Fl = [Fl; S{s,5}*ones(size(Qs,1),1)];   %#ok<AGROW>
    q = Qs(end,:);
end
N = size(Q,1);  T = (0:N-1)'*dt;
qd = ddt(Q, dt);
tau = zeros(N,4);
for k = 1:size(M,1)
    pk = zeros(N,3);
    for i = 1:N, pk(i,:) = pos_k(Q(i,:), M{k,2}, M{k,3}, P); end
    acc = ddt(ddt(pk, dt), dt);
    for i = 1:N
        if strcmp(M{k,2},'payload') && Fl(i) == 0, continue; end
        Jk = dpos_k(Q(i,:), M{k,2}, M{k,3}, P);
        tau(i,:) = tau(i,:) + M{k,1} * (Jk.' * (acc(i,:).' + [0;0;g])).';
    end
end

% J1: so voi mo-men giu 0,28 N.m quy ve mam (x 5 x 0,95); servo: mo-men ket
tau_max = [0.28*5*0.95, 0.0981*Mst];
fprintf('\n5) Dong luc hoc nghich: chu trinh %.2f s\n', T(end));
fprintf('   Khop | dinh |tau| (N.m) | %% Mst (J1: %% mo-men giu) | RMS tau | max |qd| / omega_max (do/s)\n');
qdmax = max(abs(rad2deg(qd)), [], 1);
for j = 1:4
    fprintf('   J%d   | %.3f            | %5.1f%%                | %.3f   | %3.0f / %3.0f\n', j, ...
        max(abs(tau(:,j))), 100*max(abs(tau(:,j)))/tau_max(j), sqrt(mean(tau(:,j).^2)), qdmax(j), omega_max(j));
end
fprintf('   J1 can o truc dong co: %.4f N.m\n', max(abs(tau(:,1)))/(5*0.95));

figure; plot(T, tau(:,1:3)); hold on; yline_(k_lv*tau_max(2), 'r--'); yline_(k_lv*tau_max(3), 'm--');
legend('J1','J2','J3','40% ket J2','40% ket J3'); xlabel('t (s)'); ylabel('\tau (N.m)');
title('Mo-men khop trong mot chu trinh gap - tha'); grid on;
figure; plot(T, rad2deg(qd)); legend('q1','q2','q3','q4'); xlabel('t (s)'); ylabel('do/s'); grid on;
title('Toc do khop');
