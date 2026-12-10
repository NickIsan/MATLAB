 %{
 Από diavasma_dedomenwn
    par   = [mumax Ks Y] Αυτό δεν χρειάζεται να το γράψεις
    mumax = par(1);
    Ks = par(2);
    Y = par(3);


    k = mumax * xa / Y;


    conc  = [S0 SMCL Xa] Αυτό δεν χρειάζεται να το γράψεις
    S0 = conc(1)
    και τα λοιπά

%}


function [Xa,Twin]=analytiki_lysi(Ksgiv,Xa,Ygiv,mu_maxgiv,S0giv,Smclgiv,t);
  %{
  fn='anal.txt';
  fr=fopen(fn,'r');
  St=fgetl(fr);
  %St=str2func(['@(t)',St])
St2 = strrep(St, 'LambertW', 'lambertw');

  %S=St2
St3=str2func(['@(t)',St2]);
  fclose(fr);
  S=St3(t);
  %}
  %Για το 1ο ερώτημα όπου έχω δεδομένο Χα και αναζητω το tα
  fn='anal.txt';
  fr=fopen(fn,'r');
  a=fgetl(fr);
  xa=fgetl(fr);
  ta=fgetl(fr);
  xa = strrep(xa, '**', '^');
  ta = strrep(ta, '**', '^');

  if ~isempty(Xa)
    ta2=str2func (['@( Ks,Xa,Y,mu_max,S0,Smcl)',ta]);

    Twin=ta2(Ksgiv,Xa,Ygiv,mu_maxgiv,S0giv,Smclgiv);
    Xa=Xa;
   % Twin = double(subs(Ta5, [Ks, mu_max, Y, S0, Smcl, Xa],...
           % [ Ksgiv, mu_maxgiv, Ygiv,S0giv, Smclgiv, Xa]));
  elseif isempty(Xa)
    xa2=str2func (['@( Ks,Y,mu_max,S0,Smcl,t)',xa]);
    Xa=xa2(Ksgiv,Ygiv,mu_maxgiv,S0giv,Smclgiv,t);
    Twin=t;
%Xa = double(subs(Xa5, [Ks, mu_max, Y, S0, Smcl, t], ...
       %     [Ksgiv, mu_maxgiv, Ygiv, S0giv, Smclgiv, t]));
  endif
  fclose(fr);

end
