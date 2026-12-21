%% 2. GOC KHOP CAC TU THE QUAN TRONG
% Diem da day luu theo L4 cua app nen giai IK voi Papp.
xp = diem_day(day.pick);  xl = diem_day(day.place);
names = {'tren_gap','gap','tren_tha','tha'};
xyz   = [xp + [0 0 15]; xp; xl + [0 0 15]; xl];
Qk = nan(numel(names), 4);
fprintf('\n2) Goc khop (do). Bao cao: q1..q4 | app: a1 a2 a3\n');
for k = 1:numel(names)
    q = ik_arm(xyz(k,:), phi_tool, -1, Papp);
    if isempty(q), fprintf('   %-9s ngoai tam voi\n', names{k}); continue; end
    Qk(k,:) = q;
    ok  = all(q >= lim(:,1).'-1e-9) && all(q <= lim(:,2).'+1e-9);
    err = norm(fk_arm(q, Papp) - xyz(k,:));
    fprintf('   %-9s [%6.1f %6.1f %6.1f %6.1f] | [%6.1f %6.1f %6.1f]  trong gh: %d  sai FK %.1e mm\n', ...
        names{k}, rad2deg(q), goc_app(q), ok, err);
end

% Vi du thay so cho bao cao (diem gap)
r = day.pick(2);  zw = day.pick(3) + Papp.a4 - P.d1;
D = (r^2 + zw^2 - P.a2^2 - P.a3^2)/(2*P.a2*P.a3);
fprintf('   Diem gap: z_w = %.1f mm, D = %.3f\n', zw, D);

mn = inf(1,4); mx = -inf(1,4);
for r = 60:5:200
    for z = 0:10:100
        q = ik_arm([r 0 z], phi_tool, -1, P);
        if ~isempty(q), mn = min(mn,q); mx = max(mx,q); end
    end
end
fprintf('   Vung r 60..200, z 0..100: q2 [%.1f %.1f], q3 [%.1f %.1f], q4 [%.1f %.1f]\n', ...
    rad2deg([mn(2) mx(2) mn(3) mx(3) mn(4) mx(4)]));
fprintf('   Ca vung trong gioi han khop: %d\n', all(mn(2:4) >= lim(2:4,1).') && all(mx(2:4) <= lim(2:4,2).'));
