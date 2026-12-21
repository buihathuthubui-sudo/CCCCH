function Q = doan_thang(q0, p1, v, b1, carry, Papp, omega_max, alpha_max, dt)
% Mot doan cua autopick.py: dau hut di thang toi p1 = [r z] (profile cos, T = 1,5 d/v,
% keo dai den khi moi servo <= 0,7 toc do gioi han), de quay dong thoi toi b1 (rad).
    k = 1 - 0.1*carry;                                   % CARRY_ARM = 0,9
    p0 = fk_arm([0 q0(2:4)], Papp);
    d = hypot(p1(1) - p0(1), p1(2) - p0(3));
    T = max(0.3, 1.5*d/(v*k));
    for it = 1:6
        n = max(2, ceil(T/dt));  f = (1 - cos(pi*(1:n)'/n))/2;
        Qa = zeros(n,4);
        for i = 1:n
            Qa(i,:) = ik_arm([p0(1) + (p1(1)-p0(1))*f(i), 0, p0(3) + (p1(2)-p0(3))*f(i)], -pi/2, -1, Papp);
        end
        w = max(abs(diff([q0; Qa])), [], 1)/dt;
        worst = max(rad2deg(w(2:4)) ./ (0.7*k*omega_max(2:4)));
        if worst <= 1, break; end
        T = T*worst*1.05;
    end
    % De: hinh thang, khi dang hut toc do va gia toc x0,5 (CARRY_BASE)
    kb = 1 - 0.5*carry;  vb = deg2rad(omega_max(1))*kb;  ab = deg2rad(alpha_max(1))*kb;
    L = abs(b1 - q0(1));  s = sign(b1 - q0(1));
    if L >= vb^2/ab, Tb = L/vb + vb/ab; else, Tb = 2*sqrt(L/ab); vb = sqrt(L*ab); end
    nb = ceil(Tb/dt);  t = (1:nb)'*dt;  ta = vb/ab;
    sb = (t < ta).*(0.5*ab*t.^2) + (t >= ta & t < Tb-ta).*(vb*(t - ta/2)) ...
       + (t >= Tb-ta).*(L - 0.5*ab*max(Tb - t, 0).^2);
    N = max(n, nb);
    Q = [Qa; repmat(Qa(end,:), N-n, 1)];
    Q(:,1) = q0(1) + s*[sb; L*ones(N-nb,1)];
end
