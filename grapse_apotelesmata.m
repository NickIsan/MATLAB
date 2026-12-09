function grapse_apotelesmata(fid_res, tna, xan)
% Μέλος 2 - Δαμιανος Τασσιδης

    methodoi = {'Analytical', 'ode45', 'Runge-Kutta'};

    if numel(tna) ~= numel(methodoi) || numel(xan) ~= numel(methodoi)
        error('Each result vector must contain one value for each of the three methods.');
    end

    fprintf(fid_res, 'QUESTION 1 - Natural attenuation\n');
    fprintf(fid_res, '%-16s %16s\n', 'Method', 'Tna (days)');
    for index = 1:numel(methodoi)
        fprintf(fid_res, '%-16s %16.8g\n', methodoi{index}, tna(index));
    end

    fprintf(fid_res, '\nQUESTION 2 - Enhanced attenuation\n');
    fprintf(fid_res, '%-16s %16s\n', 'Method', 'Xa,n (cells/L)');
    for index = 1:numel(methodoi)
        fprintf(fid_res, '%-16s %16.8g\n', methodoi{index}, xan(index));
    end
end
