% Συντάκτης : Ιωσηφίδης Φώτης
function [ta3] = lysiode1(mumax, Ks, Y, S0, Smcl, Xa)
    tspan = [0 10000];
    opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10, 'MaxStep', 1);
    odefun = @(t, S) -(mumax/Y)*(max(S, 0)./(Ks + max(S, 0))).* Xa;
    [t, S] = ode45(odefun, tspan, S0, opts);

    u = find(S > 0);
    if isempty(u) || min(S) > Smcl
        ta3 = NaN;
        return;
    end

    for i = 1:length(u)
        Spos(i) = S(u(i));
        Tpos(i) = t(u(i));
    end
    for j = 1:length(Spos)
        d(j) = abs(Spos(j) - Smcl);
    end
    p = find(d == min(d), 1);

    ta3 = Tpos(p);
end
