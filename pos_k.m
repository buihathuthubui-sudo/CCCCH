function p = pos_k(q, kind, s, P)   % vi tri khoi luong (m)
    q2 = q(2); q23 = q2 + q(3); ph = q23 + q(4);
    j3 = [P.a2*cos(q2), P.d1 + P.a2*sin(q2)];
    j4 = j3 + P.a3*[cos(q23), sin(q23)];
    switch kind
        case 'l1',              rz = [0 P.d1] + s*[cos(q2) sin(q2)];
        case 'l2',              rz = j3 + s*[cos(q23) sin(q23)];
        case {'tool','payload'}, rz = j4 + s*[cos(ph) sin(ph)];
    end
    p = [rz(1)*cos(q(1)) rz(1)*sin(q(1)) rz(2)] * 1e-3;
end
