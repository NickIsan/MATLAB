% Συντάκτης : Ισανκουλίδης Νικόλαος
% omadaNthema10.m   (κύριο script)

% Θέμα 10 - Γεωτεχνικά: Υπολογισμός ρύπων σε υδροφορέα

% Τι κάνει το πρόγραμμα:

%   Λύνει την εξίσωση Monod
%       dS/dt = -(mumax/Y) * S/(Ks+S) * Xa
%   με 3 τρόπους (αναλυτικά, με ode45, με Runge-Kutta)

%   Για κάθε έναν απαντά σε δύο ερωτήματα:
%     Ερώτημα 1: σε πόσο χρόνο Tna φτάνει ο ρύπος από S0 στο SMCL
%                χωρίς παρέμβαση (φυσική εξασθένηση);
%     Ερώτημα 2: ποια αρχική συγκέντρωση μικροοργανισμών Xa,n (> Xa)
%                χρειάζεται για να φτάσει στο SMCL σε χρόνο Tb < Tna;

%   Γράφει τα αποτελέσματα στο <πρόθεμα>.res
%   Δημιουργεί 6 γραφήματα <πρόθεμα>1.jpg ... <πρόθεμα>6.jpg.

% Ρόλος του κύριου script
%   Καλεί με τη σειρά τις συναρτήσεις, μεταφέροντας
%   τα δεδομένα από τη μία στην άλλη.




clc; clear; close all;


% ΕΠΙΚΕΦΑΛΙΔΑ
% Τυπώνει: τι κάνει το πρόγραμμα, ακαδημαϊκό έτος, αριθμό ομάδας,

onomata_melon = {...
'Ισανκουλίδης Νικόλαος', ...
'Ιωσηφίδης Φώτης', ...
'Κολιπέτσας Άγγελος', ...
'Πουμπουρίδου Θεοδώρα', ...
'Τασσίδης Δαμιανός'
};
typose_epikefalida(onomata_melon);



onomata_methodon = {'Analytiki', 'ode45', 'Runge-Kutta'};
nmeth = length(onomata_methodon);
tmax_na = 10000;
anoxi_sygkrisis = 1e-3;


% ΑΝΟΙΓΜΑ ΑΡΧΕΙΩΝ
% Η συνάρτηση ζητά από τον χρήστη το πρόθεμα (π.χ. «el») και ανοίγει
%   <πρόθεμα>.dat  για ανάγνωση   και   <πρόθεμα>.res  για εγγραφή.
[prefix, onomata, fid] = anoigma_arxeion();
fid_dat = fid(1);        % κωδικός αρχείου δεδομένων
fid_res = fid(2);        % κωδικός αρχείου αποτελεσμάτων


% ΑΝΑΓΝΩΣΗ ΚΑΙ ΕΛΕΓΧΟΣ ΔΕΔΟΜΕΝΩΝ
% Η συνάρτηση διαβάζει το .dat και ελέγχει τις τιμές
% Ομαδοποιούμε σε διανύσματα αντί για πολλά βαθμωτά:
%     par  = [mumax Ks Y]      παράμετροι ανάπτυξης μικροοργανισμών
%     conc = [S0 SMCL Xa]      συγκεντρώσεις
%     tb                       επιθυμητός χρόνος για το Ερώτημα 2
[ok, par, conc, tb] = diavasma_dedomenon(fid_dat, onomata{1});

fclose(fid_dat);

% Αν τα δεδομένα είχαν λάθος, δεν έχει νόημα να συνεχίσουμε. Κλείνουμε
% και το αρχείο αποτελεσμάτων και σταματάμε (το «return» σε script
% τερματίζει την εκτέλεση). Το μήνυμα έχει ήδη τυπωθεί από την
% diavasma_dedomenon.

if ~ok
    fclose(fid_res);
    return;
end


mumax = par(1);
ks    = par(2);
y_b   = par(3);

s0   = conc(1);          % αρχική συγκέντρωση ρύπου
smcl = conc(2);          % μέγιστη επιτρεπτή συγκέντρωση (στόχος)
xa   = conc(3);          % συγκέντρωση μικροοργανισμών


%% Έλεγχος ότι υπάρχει το anal.txt (από το symbolikilysi.m)
if ~exist('anal.txt', 'file')
    fprintf('Δεν βρέθηκε το anal.txt. Τρέξτε πρώτα το symbolikilysi.m.\n');
    fclose(fid_res);
    return;
end



%% Ερώτημα 1: Χρόνος Tna
[tna, t_rk, s_rk] = erotima1(mumax, ks, y_b, s0, smcl, xa, tmax_na);
if any(isnan(tna))
    fclose(fid_res);
    return;
end

if tb >= tna(1)
    fprintf('Λάθος δεδομένων: Tb = %g >= Tna = %g (πρέπει Tb < Tna).\n', tb, tna(1));
    fclose(fid_res);
    return;
end

%% Ερώτημα 2: Βιομάζα Xa,n
xan = erotima2(mumax, ks, y_b, s0, smcl, tb);

%% Αποτελέσματα και σύγκριση στο .res
fprintf(fid_res, '\n ΑΠΟΤΕΛΕΣΜΑΤΑ \n');
fprintf(fid_res, 'Ερώτημα 1: Tna (ημέρες)\n');
for i = 1:3
    fprintf(fid_res, '  %-12s : %.6f\n', onomata_methodon{i}, tna(i));
end
fprintf(fid_res, '\nΕρώτημα 2: Xa,n\n');
for i = 1:3
    fprintf(fid_res, '  %-12s : %.6g\n', onomata_methodon{i}, xan(i));
end

fprintf(fid_res, '\n ΣΥΓΚΡΙΣΗ ΜΕΘΟΔΩΝ \n');
% Σειρά στη sygkrisimethodon: Analytiki (1), Runge-Kutta (3), ode45 (2)
sygkrisimethodon(fid_res, xa, tna(1), tna(3), tna(2), [], [], [], anoxi_sygkrisis);
sygkrisimethodon(fid_res, [], [], [], [], xan(1), xan(3), xan(2), anoxi_sygkrisis);

%%  ΓΡΑΦΗΜΑΤΑ
% κώδικας Φώτη

fclose(fid_res);
fprintf('Ολοκληρώθηκε. Αποτελέσματα στο %s.res\n', prefix);
