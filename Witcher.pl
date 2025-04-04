/* The Wither (Act I) by Kacper Straszak */

:- set_prolog_flag(encoding, utf8).

:- dynamic location/1, health/1, gold/1, has_beer/1, threw_mug/1, in_dice_game/1, second_round/1, in_fight/1, start/0.
:- [locations, interactions, dice_game, combat, endings].

% Start gry
start :-
    cleanup,
    init_game_state,
    writeln('Witaj w grze "Wiedźmin"!'),
    pomoc,
    writeln('Jest późne popołudnie, kramy powroźników i rymarzy juz zamkniete, a uliczka pusta.'),
    writeln('W powietrzu unosi się zapach gotowanej kapusty i smoły, mieszając się z ostrą wonią rynsztoków.'),
    writeln('Cienie wieczoru już pełzną po murach, a w oddali widać pierwszych strażników rozpoczynających wieczorny obchód. Ich ciężkie buty stukają o bruk.'),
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

a :- handle_choice(a).
b :- handle_choice(b).
c :- handle_choice(c).

pomoc :- 
    writeln('Dostępne komendy:'),
    writeln('----------------------------------------------------------'),
    writeln('a.             =       wybór opcji a'),
    writeln('b.             =       wybór opcji b'),
    writeln('c.             =       wybór opcji c'),
    writeln('pomoc./p.      =       wyświetl dostępne komendy'),
    writeln('stan./st.      =       Poznaj stan swojego zdrowia i złota'),
    writeln('halt.          =       zakończ grę'),
    writeln('----------------------------------------------------------').
p :- pomoc.

stan :-
    health(HP),
    gold(G),
    format('Zdrowie: ~w~n Złoto: ~w monet~n', [HP, G]).
st :- stan.
