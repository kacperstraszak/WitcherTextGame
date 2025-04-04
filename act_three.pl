/* The Wither (Act III) by Angelika Ostrowska */

:- dynamic stage/1, gold/1, health/1, striga_health/1, player_dead/1, striga_dead/1.
:- [actions].

:- unload_file(convos).

% Start aktu 3
start_3 :-
    cleanup_3,
    writeln('ROZDZIAŁ III.'),
    writeln('-Minęło kilka godzin-'),
    writeln('Wiedźmin gwałtowanie odwócił głowę. Jego sluch z łatwoscia wylowil z ciszy szelest kroków na zarosnietym pokrzywami dziedzincu.'),
    action.
:- start_3.

cleanup_3 :-
    retractall(stage(_)),
    retractall(gold(_)),
    retractall(health(_)),
    retractall(striga_health(_)),
    retractall(player_dead(_)),
    retractall(striga_dead(_)),
    assert(stage(1)),
    assert(gold(50)),
    assert(health(100)),
    assert(striga_health(1000)),
    assert(player_dead(false)),
    assert(striga_dead(false)).

a :- handle_choice(a).
b :- handle_choice(b).
c :- handle_choice(c).

