% Συντάκτης: Τασσίδης Δαμιανός

% Τι κάνει η συνάρτηση:
% Παίρνει μία γραμμή του αρχείου δεδομένων που διαβάζεται ως κείμενο από την diavasma_dedomenon
% Την μετατρέπει σε έναν αριθμό ή NaN σε περίπτωση λάθους
% Αυτός ο αριθμός καλείται ξανά από τη diavasma_dedomenon
% Είσοδοι : keimeno      (κείμενο της γραμμής, χωρίς σχόλιο αφού έχει αφαιρεθεί στη diavasma_dedomenon)
%           onoma_timis  (π.χ. 'Ks')
% Έξοδοι  : x       (αριθμός, ή NaN αν η τιμή είναι λανθασμένη)
%           minima  (κείμενο λάθους, ή '' αν όλα είναι σωστά)
function [x, minima] = elegxos_dedomenon(keimeno, onoma_timis)
    minima = '';
    % Η str2double επιστρέφει NaN όταν το κείμενο δεν είναι αριθμός και
    % μιγαδικό αποτέλεσμα όταν το κείμενο μοιάζει με μιγαδικό (π.χ. 1+2i).
    % Αν η γραμμή έχει "Ετικέτα: τιμή", κράτα μόνο το δεξί κομμάτι
  parts = strsplit(keimeno, ':');
    if numel(parts) == 2
        line_num = strtrim(parts{2});
    else
        line_num = keimeno;
    end
    x = str2double(line_num);
    % Αλλιώς παίρνει το κείμενο και το μετατρέπει σε αριθμό που μπορεί να κάνει πράξεις το Octave

    % Ελέγχουμε 4 βασικά πράγματα για το x
    if ~isscalar(x) || isnan(x) % Είναι αριθμός;
        minima = sprintf('το %s δεν είναι αριθμός (βρέθηκε «%s»).', ...
                         onoma_timis, keimeno);
        x = NaN;
    elseif ~isreal(x) % Είναι πραγματικός;
        minima = sprintf('το %s είναι μιγαδικός αριθμός (πρέπει πραγματικός).', ...
                         onoma_timis);
        x = NaN;
    elseif isinf(x) % Είναι άπειρο;
        minima = sprintf('το %s είναι άπειρο (πρέπει πεπερασμένος αριθμός).', ...
                         onoma_timis);
        x = NaN;
    elseif x <= 0   % Είναι αυστηρά θετικός;
        minima = sprintf('το %s πρέπει να είναι θετικό (βρέθηκε %g).', ...
                         onoma_timis, x);
        x = NaN;
    end
end
