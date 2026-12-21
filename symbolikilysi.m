% Συντάκτης : Κολιπέτσας Άγγελος
% Ξεχωριστό script: συμβολική επίλυση της εξίσωσης Monod και εγγραφή
% των αποτελεσμάτων στο αρχείο anal.txt.

if exist('OCTAVE_VERSION', 'builtin')
    pkg load symbolic;
end
% Ορισμός συμβολικών παραμέτρων (θετικές για καθαρή λύση)
syms mu_max Ks Y S0 Smcl Xa t positive
syms S(t);

% Ορισμός της διαφορικής εξίσωσης
rs = diff(S, t) == -(mu_max / Y) * (S / (Ks + S)) * Xa;

% Αρχική συνθήκη S(0) = S0
cond = S(0) == S0;

% Συμβολική επίλυση
symsol = dsolve(rs, cond);

% Εμφάνιση στο Command Window και εγγραφή στο anal.txt
%disp(symsol);
%syms Smcl positive;
%symsol==Smcl;

%eq=Ks*lambertw(exp((Ks*log(S0) + S0 - Xa*mu_max*t/Y)/Ks)/Ks)==symsol
s_expr = simplify(symsol);
sol_x = simplify(solve(s_expr == Smcl, Xa));
sol_t = simplify(solve(s_expr == Smcl, t));
%disp(solx);


% Μετατροπή σε strings και διόρθωση για Octave/MATLAB
s_str = strrep(char(s_expr), 'LambertW', 'lambertw');
s_str = strrep(s_str, '**', '^');

x_str = strrep(char(sol_x), '**', '^');
x_str = strrep(x_str, 'log(S0^Ks/Smcl^Ks)', 'Ks*log(S0/Smcl)');

t_str = strrep(char(sol_t), '**', '^');
t_str = strrep(t_str, 'log(S0^Ks/Smcl^Ks)', 'Ks*log(S0/Smcl)');

% Εμφάνιση στην οθόνη
fprintf('S(t) = %s\n', s_str);
fprintf('Xa   = %s\n', x_str);
fprintf('Tna  = %s\n', t_str);


fid = fopen('anal.txt', 'w');
if fid < 0
    error('Αδυναμία ανοίγματος του anal.txt για εγγραφή.');
end

fprintf(fid, '%s\n', s_str);
fprintf(fid, '%s\n', x_str);
fprintf(fid, '%s\n', t_str);
fclose(fid);
