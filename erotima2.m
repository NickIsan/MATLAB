% Συντάκτης : Ισανκουλίδης Νικόλαος
function xan = erotima2(mumax, ks, y_b, s0, smcl, tb)
    xan = zeros(1, 3);

    % 1. Αναλυτική λύση
    [xan(1), ~] = analytiki_lysi(ks, [], y_b, mumax, s0, smcl, tb);

    % 2. ode45
    xan(2) = lysiode2(mumax, ks, y_b, s0, smcl, tb);

    % 3. Runge-Kutta
    xan(3) = rungekuta23(mumax, ks, y_b, s0, smcl, tb);
end
