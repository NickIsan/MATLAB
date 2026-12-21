% Συντάκτης : Ισανκουλίδης Νικόλαος
function [tna, t_rk, s_rk] = erotima1(mumax, ks, y_b, s0, smcl, xa, tmax_na)
    tna = nan(1, 3);
    t_rk = [];
    s_rk = [];

    % 1. Αναλυτική λύση
    [~, tna(1)] = analytiki_lysi(ks, xa, y_b, mumax, s0, smcl, []);

    % 2. ode45
    tna(2) = lysiode1(mumax, ks, y_b, s0, smcl, xa);
    if isnan(tna(2))
        fprintf('Λάθος: η ode45 δεν έφτασε στο SMCL εντός %g ημερών.\n', tmax_na);
        return;
    end

    % 3. Runge-Kutta (ίδια ορίσματα με την ode45)
    lambda_na = (mumax * xa) / (y_b * ks);
    rk_opts = odeset('MaxStep', min(1, 0.5 / lambda_na));
    ode_rk = @(t, S) -(mumax / y_b) * (max(S, 0) ./ (ks + max(S, 0))) * xa;
    [t_rk, s_rk] = rungekuta(ode_rk, [0 tmax_na], s0, rk_opts);

    idx = find(s_rk <= smcl, 1, 'first');
    if isempty(idx)
        fprintf('Λάθος: η Runge-Kutta δεν έφτασε στο SMCL εντός %g ημερών.\n', tmax_na);
        return;
    elseif idx == 1
        tna(3) = t_rk(1);
    else
        tna(3) = t_rk(idx - 1) + (smcl - s_rk(idx - 1)) * ...
                 (t_rk(idx) - t_rk(idx - 1)) / (s_rk(idx) - s_rk(idx - 1));
    end
end
