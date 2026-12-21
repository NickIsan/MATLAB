% Συντάκτης : Πουμπουρίδου Θεοδώρα
function [t_vals, S_vals] = rungekuta(fun, tspan, S0, opts)
    % Ίδια ορίσματα εισόδου/εξόδου με την ode45(fun, tspan, S0, opts)
    t = tspan(1);
    t_end = tspan(end);
    S = S0(:);

    dt = (t_end - t) / 1000;
    if nargin >= 4 && isstruct(opts) && isfield(opts, 'MaxStep') && ~isempty(opts.MaxStep)
        dt = opts.MaxStep;
    end

    if length(tspan) == 2
        n_steps = max(1, ceil((t_end - t) / dt));
        t_vals = zeros(n_steps + 1, 1);
        S_vals = zeros(n_steps + 1, length(S));
        t_vals(1) = t;
        S_vals(1, :) = S.';
        k = 1;

        while t < t_end
            if t_end - t <= dt
                h = t_end - t;
                t_next = t_end;
            else
                h = dt;
                t_next = t + dt;
            end
            S = rk4_step(fun, t, S, h);
            t = t_next;

            k = k + 1;
            t_vals(k, 1) = t;
            S_vals(k, :) = S.';
        end

        t_vals = t_vals(1:k);
        S_vals = S_vals(1:k, :);
    else
        t_vals = tspan(:);
        S_vals = zeros(length(tspan), length(S));
        S_vals(1, :) = S.';

        for i = 2:length(tspan)
            while t < tspan(i)
                if tspan(i) - t <= dt
                    h = tspan(i) - t;
                    t_next = tspan(i);
                else
                    h = dt;
                    t_next = t + dt;
                end
                S = rk4_step(fun, t, S, h);
                t = t_next;
            end
            S_vals(i, :) = S.';
        end
    end
end

function S_next = rk4_step(fun, t, S, h)
    k1 = fun(t, S);
    k2 = fun(t + h/2, S + (h/2)*k1);
    k3 = fun(t + h/2, S + (h/2)*k2);
    k4 = fun(t + h,   S + h*k3);
    S_next = S + (h/6) * (k1 + 2*k2 + 2*k3 + k4);
end
