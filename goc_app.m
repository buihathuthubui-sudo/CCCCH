function a = goc_app(q)    % goc bao cao [q2 q3 q4] (rad) -> goc app a1 a2 a3 (do, tu phuong dung)
    q = rad2deg(q(2:4));
    a = [90 - q(1), -q(2), -90 - q(3)];
end
