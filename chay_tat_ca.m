%% CHAY TAT CA (F5). Phan A can Symbolic Math Toolbox va phai chay truoc phan B.
here = fileparts(mfilename('fullpath'));
if ~isempty(here), cd(here); addpath(here); end

fprintf('\n===== A. PHAN KY HIEU =====\n');
if license('test','Symbolic_Toolbox') && ~isempty(which('syms'))
    try
        bien_tham_so; dong_hoc_thuan; jacobi; dong_hoc_nghich; mo_men; xuat_latex;
    catch err
        fprintf(2, 'Loi phan A: %s\n', err.message);
    end
else
    fprintf('Bo qua: khong co Symbolic Math Toolbox.\n');
end

fprintf('\n===== B. PHAN SO =====\n');
try
    thong_so; work_space; goc_khop_tu_the_quan_trong; Toc_do_khop; mo_men_tinh; dong_luc_hoc_nghich;
catch err
    fprintf(2, 'Loi phan B: %s (%s, dong %d)\n', err.message, err.stack(1).name, err.stack(1).line);
end
