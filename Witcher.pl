:- dynamic location/1, health/1, gold/1, has_beer/1, threw_mug/1, in_dice_game/1, second_round/1.
:- [locations, interactions, dice_game, combat, endings].

% Inicjalizacja
start :-
    cleanup,
    init_game_state,
    writeln('Witaj w grze "Wiedźmin"!'),
    writeln('Późne popołudnie, kramy zamknięte.'),
    describe_location.

cleanup :-
    retractall(location(_)),
    retractall(health(_)),
    retractall(gold(_)),
    retractall(has_beer(_)),
    retractall(threw_mug(_)),
    retractall(in_dice_game(_)),
    retractall(second_round(_)).

init_game_state :-
    assert(location(gate)),
    assert(health(50)),
    assert(gold(15)),
    assert(has_beer(false)),
    assert(threw_mug(false)).

% Podstawowe komendy
a :- handle_choice(a).
b :- handle_choice(b).
c :- handle_choice(c).

stats :-
    health(HP),
    gold(G),
    format('Zdrowie: ~w~n Złoto: ~w monet~n', [HP, G]).


