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
if ~isempty(Xa)
  [Ta3]=lysiode1(mumax,Ks,Y,S0,Smcl,Xa)
elseif isempty(Xa)
  [Xa3]=lysiode2(mumax,Ks,Y,S0,Smcl,Tgoal)
endif
[Xa1,Ta1]=analytiki_lysi(Ks,Xa,Y,mumax,S0,Smcl,Tgoal)


%Το σφαλμα καθε μεθοδου οριζεται ως (|Αναλυτικη λυση-Αιρθμητικη|)/Αναλυτικη λυση *100
if ~isempty(Xa)
   er_rungeTa=(abs((Ta1-Ta2)/Ta1))*100
   er_ode45Ta=(abs((Ta1-Ta3)/Ta1))*100
   fprintf('Σφάλμα της μεθόδου Runge-Kutta= %.4f%%\n',er_rungeTa)
   fprintf('Σφάλμα της μεθόδου ode45= %.4f%%\n',er_ode45Ta)
  if er_rungeTa<=1 && er_ode45Ta<=1
    fprintf('Οι τρεις μέθοδοι συγκλίνουν\n')
  elseif er_rungeTa>1 && er_ode45Ta<=1
    fprintf('Η μέθοδος Runge-Kutta αποκλίνει\n')
    elseif er_rungeTa<=1 && er_ode45Ta>1
  fprintf('Η μέθοδος ode45 αποκλίνει\n')
elseif er_rungeTa>1 && er_ode45Ta>1
   fprintf('Οι μέθοδοι δεν συγκλίνουν\n')
 endif
elseif isempty(Xa)
 er_rungeXa=(abs((Xa1-Xa2)/Xa1))*100
 er_ode45Xa=(abs((Xa1-Xa3)/Xa1))*100
 fprintf('Σφάλμα της μεθόδου Runge-Kutta= %.4f%%\n',er_rungeXa)
    fprintf('Σφάλμα της μεθόδου ode45= %.4f%%\n',er_ode45Xa)
    if er_rungeXa<=1 && er_ode45Xa<=1
    fprintf('Οι τρεις μέθοδοι συγκλίνουν\n')
  elseif er_rungeXa>1 && er_ode45Xa<=1
    fprintf('Η μέθοδος Runge-Kutta αποκλίνει\n')
    elseif er_rungeXa<=1 && er_ode45Xa>1
  fprintf('Η μέθοδος ode45 αποκλίνει\n')
elseif er_rungeXa>1 && er_ode45Xa>1
   fprintf('Οι μέθοδοι δεν συγκλίνουν\n')
 endif
  endif
