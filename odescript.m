mumax=input('Mumax=');
Ks=input('Ks=');
Y=input('Y=');
S0=input('S0=');
Smcl=input('Smcl=');
Xa=input('Xa=');
Tgoal=input('Tgoal=');
if ~isempty(Xa)
  [ta3]=lysiode1(mumax,Ks,Y,S0,Smcl,Xa)
elseif isempty(Xa)
  [Xa3]=lysiode2(mumax,Ks,Y,S0,Smcl,Tgoal)
endif

