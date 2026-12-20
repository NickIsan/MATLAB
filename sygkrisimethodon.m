%Το σφαλμα καθε μεθοδου οριζεται ως (|Αναλυτικη λυση-Αιρθμητικη|)/Αναλυτικη λυση *100
%{
er_rungeXa=(abs((Xa1-Xa2)/Xa1))*100
er_ode45Xa=(abs((Xa1-Xa3)/Xa1))*100
er_rungeTa=(abs((Ta1-Ta2)/Ta1))*100
er_ode45Ta=(abs((Ta1-Ta3)/Ta1))*100
%}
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

