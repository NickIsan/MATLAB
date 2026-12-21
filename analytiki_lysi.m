% Συντάκτης = Κολιπέτσας Άγγελος
function [Xa,Twin]=analytiki_lysi(Ksgiv,Xa,Ygiv,mu_maxgiv,S0giv,Smclgiv,t);
  persistent xa ta
  if isempty(xa) || isempty(ta)
  %Για το 1ο ερώτημα όπου έχω δεδομένο Χα και αναζητω το tα
  fn='anal.txt';
  fr=fopen(fn,'r');
  if fr < 0
            error('Δεν ανοίγει το αρχείο %s για ανάγνωση.', fn);
        end
  a=fgetl(fr);
  xa=fgetl(fr);
  ta=fgetl(fr);
  xa = strrep(xa, '**', '^');
  ta = strrep(ta, '**', '^');
  fclose(fr);

  if ~ischar(xa) || ~ischar(ta)
            xa = [];
            ta = [];
            error('Το αρχείο %s δεν περιέχει τις 3 αναμενόμενες γραμμές.', fn);
        end

        xa = strrep(xa, '**', '^');
        ta = strrep(ta, '**', '^');
    end




  if ~isempty(Xa)
    ta2=str2func (['@( Ks,Xa,Y,mu_max,S0,Smcl)',ta]);

    Twin=ta2(Ksgiv,Xa,Ygiv,mu_maxgiv,S0giv,Smclgiv);

  else
    xa2=str2func (['@( Ks,Y,mu_max,S0,Smcl,t)',xa]);
    Xa=xa2(Ksgiv,Ygiv,mu_maxgiv,S0giv,Smclgiv,t);
    Twin=t;

  endif
end
