function ok = elegxos_dedomenon(values, labels, line_numbers, onoma)
% Μέλος 2 - Δαμιανος Τασσιδης

    ok = false;

    for index = 1:numel(values)
        value = values(index);
        if ~isreal(value) || isnan(value) || isinf(value) || value <= 0
            fprintf(2, '%s, line %d: %s must be finite, real and positive.\n', ...
                    onoma, line_numbers(index), labels{index});
            return;
        end
    end

    s0_index = find(strcmp(labels, 'S0'), 1);
    smcl_index = find(strcmp(labels, 'SMCL'), 1);

    if values(s0_index) <= values(smcl_index)
        fprintf(2, '%s, line %d: S0 must be greater than SMCL (line %d).\n', ...
                onoma, line_numbers(s0_index), line_numbers(smcl_index));
        return;
    end

    ok = true;
end
