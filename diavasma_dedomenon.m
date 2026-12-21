% Συντάκτης: Τασσίδης Δαμιανός

% Τι κάνει η συνάρτηση:
% Διαβάζει το αρχείο δεδομένων μία φορά και ελέγχει τα
% δεδομένα. Κανόνες εκφώνησης που πρέπει να τηρούνται:
%   - Οι κενές γραμμές αγνοούνται.
%   - Ό,τι ακολουθεί τον χαρακτήρα # σε μια γραμμή είναι σχόλιο.
%   - Σε λάθος τυπώνεται ποιο είναι, σε ποιο αρχείο και γραμμή.
%
% Είσοδοι : fid (κωδικός ανοιχτού .dat), onoma (όνομα αρχείου, για μηνύματα)
% Έξοδοι  : ok    (true/false)
%           par   = [mumax Ks Y]
%           conc  = [S0 SMCL Xa]
%           tb    (χρόνος Ερωτήματος 2)
function [ok, par, conc, tb] = diavasma_dedomenon(fid, onoma)
    onomata_timon = {'mumax', 'Ks', 'Y', 'S0', 'SMCL', 'Xa', 'Tb'};
    nvalues = numel(onomata_timon);
    xar_sxolio = '#'; % Πρέπει να διαγράψουμε τα σχόλια

    ok = false;  par = [];  conc = [];  tb = [];

    timi = zeros(1, nvalues);        % οι τιμές που διαβάστηκαν
    grammi_timis = zeros(1, nvalues);% σε ποια γραμμή του αρχείου βρέθηκε η καθεμία
    nfound = 0;                      % πόσες τιμές έχουμε βρει ως τώρα
    ngrammi = 0;                     % αριθμός τρέχουσας γραμμής

    while true
        grammi = fgetl(fid);         % διαβάζει γραμμή - στο τέλος αρχείου εμφανίζει -1
        if ~ischar(grammi)           % Για όταν διαβάζει το -1
          break;
          %end
        end
        ngrammi = ngrammi + 1;

      %{
      if ngrammi == 1
    if numel(grammi) >= 3 && isequal(double(grammi(1:3)), [239, 187, 191])
        grammi = grammi(4:end);
    elseif ~isempty(grammi) && double(grammi(1)) == 65279
        grammi = grammi(2:end);
    end
     end
     %}

        % Κόβουμε το σχόλιο (ό,τι ξεκινά από το #) και τα κενά γύρω-γύρω.
        thesi = strfind(grammi, xar_sxolio);  % Που βρίσκεται το #; Επιστρέφει πίνακα με όλες τις θέσεις
        if ~isempty(thesi)                    % Εάν υπάρχει #
            grammi = grammi(1:thesi(1)-1);    % Κρατάμε χαρακτήρες μέχρι το σχόλιο
        end

        grammi = strtrim(grammi);             % Κόβει κενά στην αρχή και τέλος γραμμής
        if isempty(grammi)
          continue;
        end     % κενή γραμμή: αγνοείται


        if nfound == nvalues                  % Αν έχουμε ήδη βρει 7 τιμές
            fprintf(['Λάθος στο αρχείο %s, γραμμή %d: υπάρχουν περισσότερα ' ...
                     'δεδομένα από τα %d που αναμένονται.\n'], onoma, ngrammi, nvalues);
            return;
        end
        nfound = nfound + 1;
        [x, minima] = elegxos_dedomenon(grammi, onomata_timon{nfound});   % Καλούμε τον έλέγχο δεδομένων
        if ~isempty(minima)                                               % Αν υπήρξε λάθος
            fprintf('Λάθος στο αρχείο %s, γραμμή %d: %s\n', onoma, ngrammi, minima);
            return;
        end
        timi(nfound) = x;      % Αν όλα πήγαν καλά, αποθηκεύουμε τον έγκυρο αριθμό
        grammi_timis(nfound) = ngrammi;
    end

    % Βγήκαμε από τον βρόχο
    if nfound < nvalues         % Ποια είνια η πρώτη τιμή που λείπει
        fprintf(['Λάθος στο αρχείο %s: τέλος αρχείου μετά από %d τιμές ' ...
                 '(αναμένονται %d, λείπει το %s).\n'], ...
                onoma, nfound, nvalues, onomata_timon{nfound + 1});
        return;
    end

    % Ομαδοποίηση σε διανύσματα (κανόνας εκφώνησης).
    par  = timi(1:3);       % [mumax Ks Y]
    conc = timi(4:6);       % [S0 SMCL Xa]
    tb   = timi(7);

    % Ο ρύπος πρέπει να ξεκινά πάνω από το επιτρεπτό όριο.
    if conc(1) <= conc(2)
        fprintf(['Λάθος στο αρχείο %s, γραμμή %d: το SMCL (%g) πρέπει να ' ...
                 'είναι μικρότερο από το S0 (%g).\n'], ...
                onoma, grammi_timis(5), conc(2), conc(1));
        return;
    end
    ok = true;
end
