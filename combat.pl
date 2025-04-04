:- dynamic drągal_health/1, kolega_health/1.
:- discontiguous apply_damage/2.

% Inicjalizacja walki
start_combat(EnemiesCount) :-
    retractall(drągal_health(_)),
    retractall(kolega_health(_)),
    retractall(in_fight(_)),
    assert(in_fight(true)),
    (EnemiesCount =:= 1 ->
        assert(kolega_health(20)),
        assert(drągal_health(0))
    ;
        assert(drągal_health(30)),
        assert(kolega_health(20))),
    combat_turn.

% Główna tura walki
combat_turn :-
    \+ combat_continues, !,
    check_victory.

combat_turn :-
    format('~n--- Walka ---~n'),
    health(HP), format('Twoje zdrowie: ~w~n', [HP]),
    print_enemy_status,
    writeln('a) Szybki atak (100% trafienia, 8-12 obrażeń)'),
    writeln('b) Mocny cios (75% trafienia, 15-25 obrażeń)'),
    writeln('c) Unik (80% szans na uniknięcie ataku przeciwnika)').

% Mechanika obrażeń – gracz atakuje
apply_damage(enemy, Damage) :-
    find_active_enemies(ActiveEnemies),
    (ActiveEnemies = [only_kolega] ->
        apply_damage_to_kolega(Damage)
    ; ActiveEnemies = [only_drągal] ->
        apply_damage_to_drągal(Damage)
    ; ActiveEnemies = [both] ->
        drągal_health(HP),
        (HP =< Damage ->
            DmgToDrągal is HP,
            kill_drągal,
            Remaining is Damage - DmgToDrągal,
            Modified is round(Remaining * 0.75),
            Modified > 0 -> apply_damage_to_kolega(Modified)
        ;
            random_member(Target, [drągal, kolega]),
            (Target = drągal -> apply_damage_to_drągal(Damage)
            ; apply_damage_to_kolega(Damage))
        )
    ).

apply_damage(player, Damage) :-
    health(CurrentHP),
    NewHP is max(0, CurrentHP - Damage),
    retract(health(_)),
    assert(health(NewHP)),
    (NewHP > 0 ->
        format('Tracisz ~w zdrowia. Pozostało ci ~w HP.~n', [Damage, NewHP])
    ; true).

% Zadawanie obrażeń konkretnym przeciwnikom
apply_damage_to_drągal(Damage) :-
    drągal_health(CurrentHP),
    CurrentHP > 0,
    NewHP is max(0, CurrentHP - Damage),
    retract(drągal_health(_)),
    assert(drągal_health(NewHP)),
    format('Zadajesz ~w obrażeń drągalowi!~n', [Damage]),
    (NewHP > 0 ->
        format('Drągal ma jeszcze ~w zdrowia.~n', [NewHP])
    ; writeln('Drągal pada z hukiem na podłogę!')).

apply_damage_to_kolega(Damage) :-
    kolega_health(CurrentHP),
    CurrentHP > 0,
    NewHP is max(0, CurrentHP - Damage),
    retract(kolega_health(_)),
    assert(kolega_health(NewHP)),
    format('Zadajesz ~w obrażeń kumplowi!~n', [Damage]),
    (NewHP > 0 ->
        format('Kumpel ma jeszcze ~w zdrowia.~n', [NewHP])
    ; writeln('"Matko..." - kumpel osuwa się na kolana i pada.')),
    check_victory.

kill_drągal :-
    drągal_health(HP), HP > 0,
    retract(drągal_health(_)),
    assert(drągal_health(0)),
    writeln('"Do diabła z tym!" - drągal pada martwy, a jego kumpel blednie.'),
    check_victory.

% Status przeciwników
print_enemy_status :-
    (drągal_health(HP1), HP1 > 0 -> format('Drągal: ~w/30 HP~n', [HP1]) ; true),
    (kolega_health(HP2), HP2 > 0 -> format('Kumpel: ~w/20 HP~n', [HP2]) ; true).

% Sprawdzenie czy walka trwa
combat_continues :-
    in_fight(true),
    health(HP), HP > 0,
    (drągal_health(H1), H1 > 0 ; kolega_health(H2), H2 > 0).

% Atak przeciwnika
enemy_turn :-
    find_active_enemies(ActiveEnemies),
    (ActiveEnemies = [only_kolega] ->
        random(3, 11, Dmg),
        Modified is round(Dmg * 0.75),
        format('Kumpel atakuje, zadając ~w obrażeń!~n', [Modified]),
        apply_damage(player, Modified)
    ; ActiveEnemies = [only_drągal] ->
        random(5, 16, Dmg),
        format('Drągal atakuje, zadając ~w obrażeń!~n', [Dmg]),
        apply_damage(player, Dmg)
    ; ActiveEnemies = [both] ->
        random(5, 16, Dmg),
        Modified is round(Dmg * 1.75),
        format('Drągal i kumpel atakują razem, zadając ~w obrażeń!~n', [Modified]),
        apply_damage(player, Modified)
    ),
    combat_turn.

check_victory :-
    drągal_health(HP1),
    HP1 == 0,
    kolega_health(HP2),
    HP2 == 0,
    !,
    retractall(in_fight(_)),
    retractall(drągal_health(_)),
    retractall(kolega_health(_)),
    good_ending.

check_victory :-
    health(HP), HP =< 0,
    !,
    bad_ending.

check_victory :-
    true.


% Pomocnicze
find_active_enemies(Active) :-
    (drągal_health(H1), H1 > 0 ->
        (kolega_health(H2), H2 > 0 -> Active = [both] ; Active = [only_drągal])
    ; kolega_health(H2), H2 > 0 -> Active = [only_kolega]
    ; Active = []
    ).
