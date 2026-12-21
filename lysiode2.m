% Συντάκτης : Ιωσηφίδης Φώτης
function [Xa3] = lysiode2(mumax, Ks, Y, S0, Smcl, tgoal)
    tspan = [0 tgoal/2 tgoal];
    Xarx = 0;
    opts = odeset('RelTol', 1e-8, 'AbsTol', 1e-10);
    S = [S0];
    while S(end) > Smcl
        Xarx = Xarx + 1e6;
        odefun = @(t, S) -(mumax/Y)*(max(S, 0)./(Ks + max(S, 0))).* Xarx;
        [~, S] = ode45(odefun, tspan, S0, opts);
    end
    Xarx = Xarx - 1e6;
    S = [S0];
    while S(end) > Smcl
        Xarx = Xarx + 10000;
        odefun = @(t, S) -(mumax/Y)*(max(S, 0)./(Ks + max(S, 0))).* Xarx;
        [~, S] = ode45(odefun, tspan, S0, opts);
    end
    Xa3 = Xarx;
end
