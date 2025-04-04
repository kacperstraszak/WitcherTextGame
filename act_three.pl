/* The Wither (Act III) by Angelika Ostrowska */

:- dynamic stage/1, gold/1.
:- [actions].

% Start aktu 3
start_3 :-
    cleanup_3,
    writeln('Wiedźmin gwałtowanie odwócił głowę. Jego sluch z łatwoscia wylowil z ciszy szelest kroków na zarosnietym pokrzywami dziedzincu.'),
    action.

cleanup_3 :-
    retractall(stage(_)),
    retractall(gold(_)),
    assert(stage(1)),
    assert(gold(50)).

a :- handle_choice(a).
b :- handle_choice(b).
c :- handle_choice(c).

