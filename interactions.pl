a :- handle_choice(a).
b :- handle_choice(b).
c :- handle_choice(c).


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
    \+ in_dice_game(true),
    !,
    writeln('"Hah, nowicjusz co?" - szczerzy zęby hazardzista. "Zasady są proste jak młot krasnoluda: "'),
    writeln('1. Każdy rzuca trzema kośćmi (suma 3-18)'),
    writeln('2. Najpierw stawiasz 1 monetę'),
    writeln('3. Możesz pasować i stracić tę monetę jeśli myślisz, że przegrasz'),
    writeln('4. Albo dokładać 1 monetę i rzucać ponownie trzema kośćmi'),
    writeln('5. Jeśli twoja suma z wszystkich rzutów będzie większa, dostaniesz wszystkie położone monety"'),
    writeln('"No to jak, pogrywamy, czyś stchórzył jak redański żołdak przed bitwą?"'),
    writeln('----------------------------------------------------------------------------'),
    describe_narakort.

handle_choice(b) :-
    location(narakort),
    \+ in_dice_game(true),
    !,
    
    (has_coins(2) -> 
        start_dice_game,
        assert(start_dice_game(true))
    ;
        writeln('Nie masz wystarczająco monet (potrzebujesz przynajmniej 2) aby zagrać!'),
        describe_narakort
    ).

handle_choice(c) :-
    location(narakort),
    \+ in_dice_game(true),
    !,
    leave_to_gate.

handle_choice(a) :-
    in_dice_game(true),
    has_coins(1),
    !,
    play_second_round,
    describe_narakort.

handle_choice(b) :-
    in_dice_game(true),
    !,
    writeln('Pasujesz. Tracisz swoją monetę.'),
    retract(in_dice_game(_)),  
    describe_narakort.

handle_choice(a) :-
    location(fox_inn),
    \+ in_fight(true),
    has_beer(false),
    !,
    (has_coins(2) ->
        deduct_coin(2),
        retract(has_beer(false)),
        assert(has_beer(true)),
        describe_fox_inn
    ;
        writeln('Nie stać cię na piwo! (potrzebne 2 monety)')
    ).

handle_choice(a) :-
    location(fox_inn),
    \+ in_fight(true),
    has_beer(true),
    !,
    writeln('"Dopiero ci nalałem, uspokój sie pijaczyno!"').

handle_choice(b) :-
    location(fox_inn),
    \+ in_fight(true),
    !,
    (has_coins(20) ->
        deduct_coin(20),
        (has_beer(true) ->
            writeln('Gdy sięgasz po kufel, ospowaty drągal wstaje z ławy. "Wiedźmińskie ścierwo! Za mojego brata!"'),
            writeln('Masz 5 sekund na decyzję! Wpisz "kufel." aby rzucić kuflem w drągala:'),
            get_time(Start),
            read_line_to_string(user_input, Input),
            get_time(End),
            (Input == "kufel.", End - Start =< 5 ->
                retract(has_beer(true)),
                assert(threw_mug(true)),
                writeln('Z błyskawiczną szybkością rozbijasz kufel na głowie drągala!'),
                writeln('"Ała, zaraza!" - krzyczy, osuwając się na podłogę. Jego kumpel cofa się o krok.'),
                start_combat(1)  % Walka tylko z kumplem
            ;
                writeln('Nie zdążyłeś zareagować! Drągal i jego kumpel atakują!'),
                start_combat(2)  % Walka z obydwoma
            )
        ;
            writeln('Ospowaty drągal wstaje z ławy. "Nie ma tu dla ciebie miejsca rivski hultaju!"'),
            writeln('Jego kumpel również się podnosi. Będziesz musiał walczyć z obydwoma!'),
            start_combat(2)
        )
    ;
        writeln('Nie stać cię na nocleg! (potrzebne 20 monet)')
    ).

handle_choice(c) :-
    location(fox_inn),
    \+ in_fight(true),
    !,
    leave_to_gate.

handle_choice(a) :-
    in_fight(true),
    !,
    random(8, 13, Damage),
    apply_damage(enemy, Damage),
    check_victory,
    enemy_turn.

handle_choice(b) :-
    in_fight(true),
    !,
    random(0, 100, Chance),
    (Chance < 75 -> 
        random(15, 26, Damage),
        apply_damage(enemy, Damage),
        writeln('Mocny cios trafia celnie!')
    ;
        writeln('Mocny cios chybił!')
    ),
    check_victory,
    enemy_turn.

handle_choice(c) :-
    in_fight(true),
    !,
    random(0, 100, Chance),
    (Chance < 80 ->
        writeln('Zręcznie unikasz ataku przeciwnika!')
    ;
        random(5, 16, Damage),
        apply_damage(player, Damage),
        format('Nie udało się uniknąć! Otrzymujesz ~w obrażeń.~n', [Damage])
    ),
    (health(HP), HP > 0 -> enemy_turn ; true).

has_coins:-
    gold(G),
    G >= 2.

has_coins(Amount) :-
    gold(G),
    G >= Amount.

deduct_coin(Amount) :-
    gold(G),
    NewG is G - Amount,
    retract(gold(_)),
    assert(gold(NewG)),
    format('Wpłaciłeś monety. Zostało ci: ~w~n', [NewG]).

leave_to_gate :-
    retract(location(_)),
    assert(location(gate)),
    describe_gate.