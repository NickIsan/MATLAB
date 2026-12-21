% Συντάκτης : Ισανκουλίδης Νικόλαος
function [prefix, onomata, fid] = anoigma_arxeion()
    % Ζητά από τον χρήστη ένα πρόθεμα (π.χ. 'mix') και ανοίγει:
    %     <πρόθεμα>.dat  για ανάγνωση      <πρόθεμα>.res  για εγγραφή
    % Αν κάποιο αρχείο δεν ανοίγει: τυπώνει μήνυμα λάθους και ξαναρωτά, ώσπου να πετύχει.

    % Έξοδοι : prefix   (κείμενο)  το πρόθεμα που δόθηκε
    %          onomata  (ανομοιογενής πίνακας)     {όνομα .dat, όνομα .res}
    %          fid      (διάνυσμα) [fid του .dat, fid του .res]
    %          fid = File Identifier

    katalixi_dat = '.dat';
    katalixi_res = '.res';

    % Το fid = -1 σημαίνει «δεν άνοιξε». Ο βρόχος συνεχίζει όσο
    % κάποιο από τα δύο δεν έχει ανοίξει.

    fid = [-1, -1]; % Αναγκάζει να ξεκινήσει ο βρόχος
    onomata = {'', ''};
    prefix = '';
    while any(fid < 0)
      prefix = strtrim(input('Δώσε πρόθεμα αρχείων: ', 's'));
        % Αφαιρεί τυχόν κενά στην αρχή και στο τέλος του κειμένου
        if isempty(prefix)
            fprintf('Το πρόθεμα δεν μπορεί να είναι κενό.\n');
            continue;
        end

      onomata = {[prefix katalixi_dat], [prefix katalixi_res]}; % Ενώνει το πρόθεμα με τις καταλήξεις

      fid(1) = fopen(onomata{1}, 'r');
      if fid(1) < 0
        fprintf('Δεν ανοίγει το αρχείο %s για ανάγνωση.\n', onomata{1});
      else
        fid(2) = fopen(onomata{2}, 'w');
        if fid(2) < 0
          fprintf('Δεν ανοίγει το αρχείο %s για εγγραφή.\n', onomata{2});
          fclose(fid(1));  % κλείνουμε ό,τι είχε ήδη ανοίξει
          fid(1) = -1;
        end
      end
     end
     % fprintf('Άνοιξαν επιτυχώς τα αρχεία %s και %s.\n', onomata{1}, onomata{2});
end
