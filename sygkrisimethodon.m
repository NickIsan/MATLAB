% Συντάκτης : Κολιπέτσας Άγγελος
% Το σφάλμα κάθε μεθόδου ορίζεται ως (|Αναλυτική λύση - Αριθμητική|)/Αναλυτική λύση * 100
function [er_runge, er_ode45] = sygkrisimethodon(fid, Xa, Ta1, Ta2, Ta3, ...
                                                 Xa1, Xa2, Xa3, anoxi)
    % Όριο σφάλματος (%) από την ανοχή anoxi (π.χ. 1e-3 -> 0.1%)
    orio = anoxi * 100;

    if ~isempty(Xa)
        er_runge = (abs((Ta1 - Ta2) / Ta1)) * 100;
        er_ode45 = (abs((Ta1 - Ta3) / Ta1)) * 100;
        fprintf(fid, 'Σφάλμα της μεθόδου Runge-Kutta (Tna) = %.4f%%\n', er_runge);
        fprintf(fid, 'Σφάλμα της μεθόδου ode45 (Tna) = %.4f%%\n', er_ode45);
        if er_runge <= orio && er_ode45 <= orio
            fprintf(fid, 'Οι τρεις μέθοδοι συγκλίνουν\n');
        elseif er_runge > orio && er_ode45 <= orio
            fprintf(fid, 'Η μέθοδος Runge-Kutta αποκλίνει\n');
        elseif er_runge <= orio && er_ode45 > orio
            fprintf(fid, 'Η μέθοδος ode45 αποκλίνει\n');
        else
            fprintf(fid, 'Οι μέθοδοι δεν συγκλίνουν\n');
        end
    else
        er_runge = (abs((Xa1 - Xa2) / Xa1)) * 100;
        er_ode45 = (abs((Xa1 - Xa3) / Xa1)) * 100;
        fprintf(fid, 'Σφάλμα της μεθόδου Runge-Kutta (Xa,n) = %.4f%%\n', er_runge);
        fprintf(fid, 'Σφάλμα της μεθόδου ode45 (Xa,n) = %.4f%%\n', er_ode45);
        if er_runge <= orio && er_ode45 <= orio
            fprintf(fid, 'Οι τρεις μέθοδοι συγκλίνουν\n');
        elseif er_runge > orio && er_ode45 <= orio
            fprintf(fid, 'Η μέθοδος Runge-Kutta αποκλίνει\n');
        elseif er_runge <= orio && er_ode45 > orio
            fprintf(fid, 'Η μέθοδος ode45 αποκλίνει\n');
        else
            fprintf(fid, 'Οι μέθοδοι δεν συγκλίνουν\n');
        end
    end
end
