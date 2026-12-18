function J = jac4(q, P)    % d[x y z phi]/d[q1..q4]
    s2 = sin(q(2)); s23 = sin(q(2)+q(3)); s234 = sin(q(2)+q(3)+q(4));
    c2 = cos(q(2)); c23 = cos(q(2)+q(3)); c234 = cos(q(2)+q(3)+q(4));
    r  = P.a2*c2 + P.a3*c23 + P.a4*c234;
    dr = [-(P.a2*s2+P.a3*s23+P.a4*s234), -(P.a3*s23+P.a4*s234), -P.a4*s234];
    dz = [  P.a2*c2+P.a3*c23+P.a4*c234,    P.a3*c23+P.a4*c234,    P.a4*c234];
    c1 = cos(q(1)); s1 = sin(q(1));
    J = [-r*s1, dr*c1;
          r*c1, dr*s1;
          0,    dz;
          0,    1 1 1];
end
