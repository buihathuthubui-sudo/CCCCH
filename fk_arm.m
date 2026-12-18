function p = fk_arm(q, P)    % vi tri mieng giac (mm)
    r = P.a2*cos(q(2)) + P.a3*cos(q(2)+q(3)) + P.a4*cos(q(2)+q(3)+q(4));
    z = P.d1 + P.a2*sin(q(2)) + P.a3*sin(q(2)+q(3)) + P.a4*sin(q(2)+q(3)+q(4));
    p = [r*cos(q(1)) r*sin(q(1)) z];
end
