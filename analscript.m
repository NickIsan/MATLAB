symbolikilysi;
Ksgiv=input ('Ks=');
mu_maxgiv=input  ('mu_max=');
Ygiv=input  (' Y= ');
S0giv=input ('S0=');
Smclgiv= input ('Smcl=');
Xa=input ('Xa=');
t=input ('Tgoal=');
[Xa,Ta]=analytiki_lysi(Ksgiv,Xa,Ygiv,mu_maxgiv,S0giv,Smclgiv,t);
disp(Xa);
disp(Ta);

