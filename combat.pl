start_combat([Enemy, Health]) :-
    combat_loop(Enemy, Health).

combat_loop(Enemy, Health) :-
    Health > 0,
    health(PlayerHealth),
    PlayerHealth > 0,
    format('Walka z ~w (życie: ~w)~n', [Enemy, Health]),
    writeln('a) Szybki atak (mniejsze obrażenia)'),
    writeln('b) Mocny atak (większe obrażenia)'),
    read_line_to_string(user_input, Choice),
    (Choice = "a" ->
        random_between(5, 15, Damage),
        format('Zadajesz ~w obrażeń!~n', [Damage]),
        NewHealth is Health - Damage
    ; Choice = "b" ->
        random_between(10, 20, Damage),
        format('Zadajesz ~w obrażeń!~n', [Damage]),
        NewHealth is Health - Damage
    ;
        writeln('Niepoprawny wybór!'),
        NewHealth = Health
    ),
    (NewHealth =< 0 ->
        format('Pokonałeś ~w!~n', [Enemy])
    ;
        random_between(5, 15, EnemyDamage),
        update_health(-EnemyDamage),
        format('~w zadaje ci ~w obrażeń!~n', [Enemy, EnemyDamage]),
        health(NewPlayerHealth),
        (NewPlayerHealth =< 0 ->
            bad_ending
        ;
            combat_loop(Enemy, NewHealth)
        )
    ).