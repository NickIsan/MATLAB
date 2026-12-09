function [ok, par, conc, tb] = diavasma_dedomenon(fid, onoma)
% Μέλος 2 - Δαμιανος Τασσιδης

    ok = false;
    par = [];
    conc = [];
    tb = [];

    labels = {'MuMAX', 'Ks', 'Y', 'S0', 'SMCL', 'Xa', 'Tgoal'};
    values = zeros(1, numel(labels));
    line_numbers = zeros(1, numel(labels));
    number_pattern = '^[+-]?([0-9]+(\.[0-9]*)?|\.[0-9]+)([eE][+-]?[0-9]+)?$';

    line_number = 0;
    index = 0;

    while true
        line = fgetl(fid);
        if ~ischar(line)
            break;
        end
        line_number = line_number + 1;
        comment = find(line == '#', 1);
        if ~isempty(comment)
            line = line(1:comment - 1);
        end

        line = strtrim(line);
        if isempty(line)
            continue;
        end

        index = index + 1;
        if index > numel(labels)
            fprintf(2, '%s, line %d: unexpected extra data.\n', onoma, line_number);
            return;
        end

        separator = find(line == ':', 1);
        label = labels{index};
        if isempty(separator)
            fprintf(2, '%s, line %d: expected "%s: value".\n', onoma, line_number, label);
            return;
        end

        actual_label = strtrim(line(1:separator - 1));
        if ~strcmpi(actual_label, label)
            fprintf(2, '%s, line %d: expected %s, found "%s".\n', ...
                    onoma, line_number, label, actual_label);
            return;
        end

        value_text = strtrim(line(separator + 1:end));
        if isempty(regexp(value_text, number_pattern, 'once'))
            fprintf(2, '%s, line %d: %s requires a real number, found "%s".\n', ...
                    onoma, line_number, label, value_text);
            return;
        end

        values(index) = str2double(value_text);
        line_numbers(index) = line_number;
    end

    if index < numel(labels)
        fprintf(2, '%s, line %d: end of file before %s.\n', ...
                onoma, line_number + 1, labels{index + 1});
        return;
    end

    if ~elegxos_dedomenon(values, labels, line_numbers, onoma)
        return;
    end

    par = values(1:3);   % [MuMAX, Ks, Y]
    conc = values(4:6);  % [S0, SMCL, Xa]
    tb = values(end);    % Tgoal
    ok = true;
end
