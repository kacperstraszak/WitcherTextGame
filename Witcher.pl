:- dynamic i_am_at/1, holding/1, reputation/1, health/1, gold/1.
:- retractall(i_am_at(_)), retractall(holding(_)), retractall(reputation(_)), 
   retractall(health(_)), retractall(gold(_)).

% Ładowanie modułów
:- [locations, stats, items, interactions, combat, endings].

% Inicjalizacja gry
start :-
    writeln('Witaj w grze "Noc w Wyzimie"!'),
    writeln('Jesteś rivskim przybyszem w mieście Wyzima.'),
    writeln('Późne popołudnie, kramy są już zamknięte, a uliczka pusta.'),
    writeln('Masz na sobie czarny płaszcz i prowadzisz konia.'),
    nl,
    assert(i_am_at(main_gate)),
    assert(health(100)),
    assert(gold(15)),
    assert(reputation(0)),
    look.

look :-
    i_am_at(Place),
    location_description(Place),
    show_options(Place).

% System wyborów
a :- handle_choice(a).
b :- handle_choice(b).
c :- handle_choice(c).

handle_choice(Choice) :-
    i_am_at(Place),
    (location_choice(Place, Choice) ->
        true
    ;
        writeln('Niepoprawny wybór. Spróbuj ponownie.'),
        nl, look
    ).

% Podstawowe komendy
stats :-
    health(H),
    gold(G),
    reputation(R),
    format('Zdrowie: ~w~nZłoto: ~w~nReputacja: ~w~n', [H, G, R]).

:- initialization(start).