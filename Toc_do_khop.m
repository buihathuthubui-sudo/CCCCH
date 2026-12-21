%% 3. JACOBI: TOC DO DAU HUT -> TOC DO KHOP
axn = 'xyz';
fprintf('\n3) Toc do dau hut cho phep (mm/s) theo gioi han firmware, phi giu nguyen:\n');
for k = 1:numel(names)
    q = Qk(k,:);  if any(isnan(q)), continue; end
    J = jac4(q, Papp);
    fprintf('   %-9s cond(J) = %4.0f  ', names{k}, cond(J));
    for d = 1:3
        e = zeros(4,1); e(d) = 1;
        qd1 = abs(rad2deg(J \ e)).';            % do/s tren 1 mm/s
        [v, j] = min(omega_max ./ qd1);
        fprintf('%s: %6.1f (J%d)  ', axn(d), v, j);
    end
    fprintf('\n');
end
