
function [tend] = rungekuta(mu_max, Ks, Y, S0, Smcl, Xa)
fun = @(t, S) -(mu_max / Y) * (S / (Ks + S)) * Xa;

t = 0;
S = S0;
dt = 1;

t_vals = t;
S_vals = S;


while S > Smcl
    k1 = fun(t, S);
    k2 = fun(t + dt/2, S + (dt/2)*k1);
    k3 = fun(t + dt/2, S + (dt/2)*k2);
    k4 = fun(t + dt,   S + dt*k3);

    S = S + (dt/6) * (k1 + 2*k2 + 2*k3 + k4);
    t = t + dt;

    t_vals(end+1) = t;
    S_vals(end+1) = S;
endwhile
size(t_vals);
tend = t_vals(end);
end
