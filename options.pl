/* The Wither (Act II) by Julian Mossakowski */
sprawdze(krol):-
    write('     a. "To król wydał to zlecenie. Więcej dowiem się od niego."'),nl.
sprawdze(strzyga):-
    write('     b. "Szczegóły, Velerad."'),nl.
sprawdze(czarodzieje_1):-
    write('     b. "Nikt nie próbował wezwać jakiegoś czarodzieja?"'),nl.
sprawdze(strzyga_2) :-
    write('     a. "Czy strzyga zawsze poluje w nocy?"'),nl.
sprawdze(wiedzmin_1):-
    write('     c. "Czy jacyś inni wiedźmini podejmowali się zlecenia?"'), nl.
sprawdze(wiedzmin_2):-
    write('     c. "Co zrobił ten kolejny wiedźmin?"'),nl.
sprawdze(druga_nagroda):-
    write('     c. "Ktoś oferował pieniądze za zabicie strzygi wbrew woli króla?"'),nl.
sprawdze(czarodzieje_2):-
    write('     b. "Czy czarodzieje byli zgodni co do zdjęcia klątwy?"'), nl.
sprawdze(mlynarz) :-
    write('     c. "Czy przeżył jakiś świadek ataku strzygi?'), nl.

gen_options :-
    powinienem_sprawdzic(X), sprawdze(X), fail.
gen_options.