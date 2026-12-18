%% 1. VUNG LAM VIEC (giac chui xuong)
fprintf('1) Vung lam viec: co tay voi toi da L1 + L2 = %.0f mm\n', P.a2 + P.a3);
for z = [0 65 80 86]                           % mat ban, dinh vat, tha khay cao, dinh trung
    zw = z + P.a4 - P.d1;
    fprintf('   z giac = %2d mm: z_w = %5.1f, r_max = %.1f mm\n', z, zw, sqrt((P.a2+P.a3)^2 - zw^2));
end

rv = 0:2:260;  zv = -20:2:200;  ok = false(numel(zv), numel(rv));
for i = 1:numel(zv)
    for j = 1:numel(rv)
        q = ik_arm([rv(j) 0 zv(i)], phi_tool, -1, P);
        ok(i,j) = ~isempty(q) && all(q >= lim(:,1).'-1e-9) && all(q <= lim(:,2).'+1e-9);
    end
end
figure; imagesc(rv, zv, ok); axis xy equal tight; colormap([1 1 1; 0.6 0.85 0.7]); hold on;
plot([0 260], [0 0], 'r-'); plot([200 200], [-20 200], 'k--');
xlabel('r (mm)'); ylabel('z (mm)');
title('Vung dat duoc khi giac chui xuong; do: mat ban, net dut: r = 200 mm');
