
function [Xan] = rungekuta23(mu_max, Ks, Y, S0, Smcl,Tb)
    dt = 1;
    Xan = 1;
    while rungekuta2(mu_max, Ks, Y, S0, Smcl, Xan, Tb,dt) > Smcl
        Xan = Xan * 10;
    end

    % --- ΒΗΜΑ ΠΙΣΩ: Γυρνάμε στην προηγούμενη τάξη μεγέθους (/ 10) ---
    % Τώρα ξέρουμε ότι η λύση είναι ανάμεσα στο 1e7 και 1e8
    step = (Xan - Xan/10) / 100; % 100 βήματα μέσα στο διάστημα (ακρίβεια 1%)
    Xan = Xan / 10;

    % --- ΦΑΣΗ 2: Ψιλά βήματα μέσα στη σωστή κλίμακα ---
    while rungekuta2(mu_max, Ks, Y, S0, Smcl, Xan, Tb,dt) > Smcl
        Xan = Xan + step;
    end
    % Μετά τη Φάση 2, κάνεις ένα μικρό βήμα πίσω και σπας σε 100 κομμάτια ξανά:
Xan = Xan - step;
step = step / 1000;
while rungekuta2(mu_max, Ks, Y, S0, Smcl, Xan, Tb, dt) > Smcl
    Xan = Xan + step;
end

    disp(Xan);
end

function S = rungekuta2(mu_max, Ks, Y, S0, Smcl, X, Tb,dt)
    fun = @(t, S) -(mu_max / Y) * (S / (Ks + S)) * X;
    t = 0;
    S = S0;

    while t <Tb % && S > Smcl
        h = min(dt, Tb - t);
        k1 = fun(t, S);
        k2 = fun(t + h/2, S + (h/2)*k1);
        k3 = fun(t + h/2, S + (h/2)*k2);
        k4 = fun(t + h,   S + h*k3);

        S = S + (h/6) * (k1 + 2*k2 + 2*k3 + k4);
        t = t + h;
    end
end
