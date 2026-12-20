mumax=input('Mumax=');
Ks=input('Ks=');
Y=input('Y=');
S0=input('S0=');
Smcl=input('Smcl=');
Xa=input('Xa=');
Tgoal=input('Tgoal=');
if ~isempty(Xa)
  [Ta2] = rungekuta(mumax, Ks, Y, S0, Smcl, Xa)
elseif isempty(Xa)
  [Xa2]= rungekuta23(mumax, Ks, Y, S0, Smcl,Tgoal)
endif

