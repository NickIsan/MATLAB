% Συντάκτης : Πουμπουρίδου Θεοδώρα
% Συντάκτης : Ισανκουλίδης
function [Xan] = rungekuta23(mu_max, Ks, Y, S0, Smcl, Tb)
    dt = 1;
    Xan = 1;
    while rungekuta2(mu_max, Ks, Y, S0, Smcl, Xan, Tb, dt) > Smcl
        Xan = Xan * 10;
    end

    % --- ΒΗΜΑ ΠΙΣΩ: Γυρνάμε στην προηγούμενη τάξη μεγέθους (/ 10) ---
    step = (Xan - Xan/10) / 100;
    Xan = Xan / 10;

    % --- ΦΑΣΗ 2: Ψιλά βήματα μέσα στη σωστή κλίμακα ---
    while rungekuta2(mu_max, Ks, Y, S0, Smcl, Xan, Tb, dt) > Smcl
        Xan = Xan + step;
    end

    % Μετά τη Φάση 2, κάνουμε ένα μικρό βήμα πίσω και σπάμε σε 1000 κομμάτια:
    Xan = Xan - step;
    step = step / 1000;
    while rungekuta2(mu_max, Ks, Y, S0, Smcl, Xan, Tb, dt) > Smcl
        Xan = Xan + step;
    end
end

function S_end = rungekuta2(mu_max, Ks, Y, S0, Smcl, X, Tb, dt)
    fun = @(t, S) -(mu_max / Y) * (max(S, 0) / (Ks + max(S, 0))) * X;
    dt = min(dt, 0.5 / ((mu_max * X) / (Y * Ks)));
    opts = odeset('MaxStep', dt);
    [~, S_vals] = rungekuta(fun, [0 Tb/2 Tb], S0, opts);
    S_end = S_vals(end);
end
