:- dynamic location/1, health/1, gold/1, has_beer/1, threw_mug/1, in_combat/0.

% Inicjalizacja
start :-
    % Czyszczenie starych danych
    retractall(location(_)),
    retractall(health(_)),
    retractall(gold(_)),
    retractall(has_beer(_)),
    retractall(threw_mug(_)),
    retractall(in_combat),
    
    % Inicjalizacja stanu gry
    assert(location(gate)),
    assert(health(50)),
    assert(gold(15)),
    assert(has_beer(false)),
    assert(threw_mug(false)),
    
    % Wyświetlenie powitania
    writeln('Witaj w grze "Wiedźmin"!'),
    writeln('Późne popołudnie, kramy zamknięte.'),
    describe_location.

% Podstawowe komendy
a :- handle_choice(a).
b :- handle_choice(b).
c :- handle_choice(c).

stats :-
    health(HP),
    gold(G),
    format('Zdrowie: ~w~nZłoto: ~w monet~n', [HP, G]).

% Załaduj inne pliki
:- [locations].
:- [interactions].
:- [combat].
:- [endings].

% Uruchomienie gry
:- start.