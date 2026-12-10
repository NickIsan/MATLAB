%clc;clear;close all;
pkg load symbolic;
% Ορισμός συμβολικών παραμέτρων (θετικές για καθαρή λύση)
syms t mu_max Y Ks Xa S0 positive;
syms S(t);

% Ορισμός της διαφορικής εξίσωσης
rs = diff(S, t) == -(mu_max / Y) * (S / (Ks + S)) * Xa;

% Αρχική συνθήκη S(0) = S0
cond = S(0) == S0;

% Συμβολική επίλυση
symsol = dsolve(rs, cond);

% Εμφάνιση στο Command Window και εγγραφή στο anal.txt
%disp(symsol);
syms Smcl positive;
symsol==Smcl;

%eq=Ks*lambertw(exp((Ks*log(S0) + S0 - Xa*mu_max*t/Y)/Ks)/Ks)==symsol
solx=solve(symsol==Smcl,Xa);
solt=solve(symsol==Smcl,t);
%disp(solx);

fid = fopen('anal.txt', 'w');
fprintf(fid, '%s\n', char(symsol));
fprintf(fid, '%s\n', char(solx));
fprintf(fid,'%s\n',char(solt));
fclose(fid);
