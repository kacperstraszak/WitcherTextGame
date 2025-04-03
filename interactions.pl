handle_choice(a) :-
    location(gate),
    !,
    retract(location(gate)),
    assert(location(narakort)),
    describe_narakort.

handle_choice(b) :-
    location(gate),
    !,
    retract(location(gate)),
    assert(location(fox_inn)),
    describe_fox_inn.

handle_choice(a) :-
    location(narakort),
    !,
    gold(G),
    (G >= 1 ->
        retract(gold(G)),
        NewGold is G - 1,
        assert(gold(NewGold)),
        play_dice_game
    ;
        writeln('Nie masz monet!')
    ).

handle_choice(b) :-
    location(narakort),
    !,
    retract(location(narakort)),
    assert(location(fox_inn)),
    describe_fox_inn.

handle_choice(a) :-
    location(fox_inn),
    has_beer(false),
    !,
    gold(G),
    (G >= 2 ->
        retract(gold(G)),
        NewGold is G - 2,
        assert(gold(NewGold)),
        retract(has_beer(false)),
        assert(has_beer(true)),
        describe_fox_inn
    ;
        writeln('Nie stać cię na piwo!')
    ).

handle_choice(b) :-
    location(fox_inn),
    !,
    gold(G),
    (G >= 20 ->
        retract(gold(G)),
        NewGold is G - 20,
        assert(gold(NewGold)),
        good_ending
    ;
        writeln('Nie stać cię na nocleg!')
    ).

handle_choice(c) :-
    location(fox_inn),
    !,
    retract(location(fox_inn)),
    assert(location(gate)),
    describe_gate.

play_dice_game :-
    random(3, 19, PlayerRoll),
    random(3, 19, BankRoll),
    format('Twój rzut: ~w vs bank: ~w  (cel: 24)~n', [PlayerRoll, BankRoll]),
    (PlayerRoll > 24 -> 
        writeln('Wygrałeś! +2 monety'),
        gold(G),
        NewG is G + 2,
        retract(gold(G)),
        assert(gold(NewG))
    ;
     PlayerRoll > BankRoll -> 
        writeln('Wygrałeś! +1 moneta'),
        gold(G),
        NewG is G + 1,
        retract(gold(G)),
        assert(gold(NewG))
    ;
        writeln('Przegrałeś! -1 moneta')
    ),
    describe_narakort.