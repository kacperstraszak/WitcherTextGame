start_combat :-
    assert(in_combat),
    writeln('Ospowaty drągal wstaje z ławy, dwóch jego kumpli otacza cię:'),
    combat_status.

combat_status :-
    health(HP),
    (HP =< 0 -> 
        bad_ending
    ;
        format('Twoje zdrowie: ~w~n', [HP]),
        writeln('----------------------------------------------------------------------------'),
        writeln('a) Szybki sztych (8-12 dmg)'),
        writeln('b) Mocne uderzenie (12-20 dmg, wpisz "moc." w 5 sekund)')
    ).

handle_combat(a) :-
    random(8, 13, Dmg),
    apply_damage(drągal, Dmg).

handle_combat(b) :-
    writeln('Wpisz "moc." w ciągu 5 sekund:'),
    get_time(Start),
    read_line_to_string(user_input, Input),
    get_time(End),
    (Input == "moc.", End - Start < 5 ->
        random(12, 21, Dmg),
        apply_damage(drągal, Dmg)
    ;
        writeln('Za wolno! Tracisz szansę na atak.')
    ).

apply_damage(_, Dmg) :-
    format('Zadajesz ~w obrażeń!~n', [Dmg]).