% Συντάκτης: Τασσίδης Δαμιανός

% Τι κάνει η συνάρτηση:
% Γράφει στο αρχείο αποτελεσμάτων <πρόθεμα>.res τα δεδομένα εισόδου, τα αποτελέσματα
% και το συμπέρασμα της σύγκρισης των 3 μεθόδων στοιχισμένα
% Η στοίχηση γίνεται με πλάτος πεδίου στο fprintf (π.χ. %-14s, %16.6f).

% Είσοδοι : fid, inp (το πακέτο struct με τους πίνακες par, conc, tb),
% res (το πακέτο struct των αποτελεσμάτων tna, xan, maxdiff, sygkrisi_ok),
% onomata_methodon (ανομοιογενής πίνακας με τα ονόματα των 3 μεθόδων)

function grapse_apotelesmata(fid, inp, res, onomata_methodon) % Δεν έχουμε επιστροφή μεταβλητής αφού γράφουμε κατευθείαν στο αρχείο
    nmeth = numel(onomata_methodon);  % Μέτρημα μεθόδων

    % Για να φαίνεται πιο ωραίο
    platos_grammis = 60;
    grammi = repmat('=', 1, platos_grammis); % Επαναλαμβάνει ένα στοιχείο (στοιχείο,γραμμές,στήλες)
    %

    onomata_dedomenon = {'mumax', 'Ks', 'Y', 'S0', 'SMCL', 'Xa', 'Tb'};
    timi_dedomenon = [inp.par, inp.conc, inp.tb]; % Από το input πάρε τους πίνακες

    fprintf(fid, '%s\n', grammi); % Τυπώνει τα =
    fprintf(fid, 'ΑΠΟΤΕΛΕΣΜΑΤΑ - Εξίσωση Monod\n');
    fprintf(fid, '%s\n\n', grammi); % Ξανά τα =

    fprintf(fid, 'ΔΕΔΟΜΕΝΑ ΕΙΣΟΔΟΥ\n');
    fprintf(fid, '%-12s %16s\n', 'Megethos', 'Timi'); % Γεμίζει με 12 κενά στα δεξιά καθ 16 στα αριστερά
    for i = 1:numel(timi_dedomenon)  % Σαρώνει τα 7 δεδομένα και τυπώνει όνομα και τιμή
        fprintf(fid, '%-12s %16.6g\n', onomata_dedomenon{i}, timi_dedomenon(i));
    end

    fprintf(fid, '\nΕΡΩΤΗΜΑ 1: χρόνος φυσικής εξασθένησης Tna\n');
    fprintf(fid, '%-14s %16s\n', 'Methodos', 'Tna');
    for im = 1:nmeth
        fprintf(fid, '%-14s %16.6f\n', onomata_methodon{im}, res.tna(im));
    end

    fprintf(fid, '\nΕΡΩΤΗΜΑ 2: αρχική συγκέντρωση μικροοργανισμών Xa,n\n');
    fprintf(fid, '%-14s %16s\n', 'Methodos', 'Xa,n');
    for im = 1:nmeth
        fprintf(fid, '%-14s %16.6f\n', onomata_methodon{im}, res.xan(im));
    end

    fprintf(fid, '\nΣΥΓΚΡΙΣΗ ΜΕΘΟΔΩΝ\n');
    fprintf(fid, 'Μέγιστη σχετική διαφορά μεταξύ των μεθόδων: %.3e\n', res.maxdiff);
    if res.sygkrisi_ok
        fprintf(fid, 'Οι τρεις μέθοδοι συμφωνούν.\n');
    else
        fprintf(fid, 'ΠΡΟΣΟΧΗ: οι μέθοδοι ΔΕΝ συμφωνούν εντός της ανοχής.\n');
    end
end
