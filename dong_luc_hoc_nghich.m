%% 5. DONG LUC HOC NGHICH MOT CHU TRINH GAP - THA
% tau_i = sum_k m_k (dp_k/dq_i)' (kappa a_k + [0;0;g]), khoi luong diem, a_k tu quy dao.
v_free = 60;  v_app = 40;  a_tcp = 500;  t_dwell = 0.8;   % mm/s, mm/s, mm/s^2, s (v_free 60: J3 <= 80 do/s)
zt = 125;                                                  % travel_z (settings.json)
W.home = [136 0 105];
W.tg = [xp(1:2) zt];  W.hg = xp + [0 0 15];  W.pg = xp;
W.tt = [xl(1:2) zt];  W.ht = xl + [0 0 15];  W.pt = xl;
% {tu, den, toc do, co vat, dung (s)}
S = { 'home','tg',v_free,0,0;  'tg','hg',v_free,0,0;  'hg','pg',v_app,0,0;  'pg','pg',0,0,t_dwell;
      'pg','hg',v_app,1,0;     'hg','tg',v_free,1,0;  'tg','tt',v_free,1,0; 'tt','ht',v_free,1,0;
      'ht','pt',v_app,1,0;     'pt','pt',0,1,t_dwell; 'pt','ht',v_app,0,0;  'ht','home',v_free,0,0 };
T = []; X = []; Fl = []; t0 = 0;
for s = 1:size(S,1)
    A = W.(S{s,1}); B = W.(S{s,2}); v = S{s,3}; pl = S{s,4}; td = S{s,5};
    if td > 0
        n = floor(td/dt);  sp = zeros(n,1);  L = 1;  A = B;
    else
        L = norm(B - A);  a = a_tcp;
        if L >= v^2/a, ta = v/a; tc = (L - v^2/a)/v;
        else,          v = sqrt(a*L); ta = v/a; tc = 0; end
        Ts = 2*ta + tc;  n = floor(Ts/dt) + 1;  tl = min((0:n-1)'*dt, Ts);
        sp = (tl < ta).*(0.5*a*tl.^2) + (tl >= ta & tl < ta+tc).*(0.5*a*ta^2 + v*(tl-ta)) ...
           + (tl >= ta+tc).*(L - 0.5*a*(Ts - tl).^2);
    end
    T = [T; t0 + (0:n-1)'*dt]; X = [X; A + (sp/L)*(B - A)]; Fl = [Fl; pl*ones(n,1)]; %#ok<AGROW>
    t0 = t0 + n*dt;
end

N = numel(T);  Q = zeros(N,4);
for i = 1:N, Q(i,:) = ik_arm(X(i,:), phi_tool, -1, Papp); end
qd = ddt(Q, dt);
tau = zeros(N,5);
for k = 1:size(M,1)
    pk = zeros(N,3);
    for i = 1:N, pk(i,:) = pos_k(Q(i,:), M{k,2}, M{k,3}, P); end
    acc = ddt(ddt(pk, dt), dt);
    for i = 1:N
        if strcmp(M{k,2},'payload') && Fl(i) == 0, continue; end
        Jk = dpos_k(Q(i,:), M{k,2}, M{k,3}, P);
        tau(i,1:4) = tau(i,1:4) + M{k,1} * (Jk.' * (kappa*acc(i,:).' + [0;0;g])).';
    end
end
tau(:,5) = (M{4,1} + M{5,1}*Fl) * g * 0.007;           % J5: tay don 7 mm

% Mo-men kha dung: J1 quy ve mam (0,086 N.m x 5 x 0,95), servo: mo-men ket
tau_max = [0.41, 0.0981*[Mst Mst(3)]];
KT = [NaN NaN 0.4315 0.228 0.228];  Rw = [NaN NaN 2.4 6.98 6.98];   % N.m/A, ohm (6 V)
fprintf('\n5) Dong luc hoc nghich: chu trinh %.2f s\n', T(end));
fprintf('   Khop | dinh |tau| | %% Mst (J1: %% kha dung) | RMS tau | I_rms  | P_Cu   | max |qd| / omega_max (do/s)\n');
qdmax = [max(abs(rad2deg(qd)),[],1) NaN];
om = [omega_max NaN];
for j = 1:5
    pk_ = max(abs(tau(:,j)));  rm = sqrt(mean(tau(:,j).^2));
    Irms = rm/KT(j);  Pcu = Irms^2*Rw(j);              % NaN: chua co KT, R (J1, J2)
    fprintf('   J%d   | %.3f      | %5.1f%%                | %.3f   | %4.2f A | %4.2f W | %3.0f / %3.0f\n', ...
        j, pk_, 100*pk_/tau_max(j), rm, Irms, Pcu, qdmax(j), om(j));
end

figure; plot(T, tau(:,1:3)); hold on; yline_(k_lv*tau_max(2), 'r--'); yline_(k_lv*tau_max(3), 'm--');
legend('J1','J2','J3','40% ket J2','40% ket J3'); xlabel('t (s)'); ylabel('\tau (N.m)');
title('Mo-men khop trong mot chu trinh gap - tha'); grid on;
figure; plot(T, rad2deg(qd)); legend('q1','q2','q3','q4'); xlabel('t (s)'); ylabel('do/s'); grid on;
title('Toc do khop');
