function p = diem_day(d)    % [goc de (do), r, z] -> [x y z]
    p = [d(2)*cosd(d(1)) d(2)*sind(d(1)) d(3)];
end
