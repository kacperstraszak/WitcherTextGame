location_choice(main_gate, a) :-
    retract(i_am_at(main_gate)),
    assert(i_am_at(old_narakort)),
    writeln('Wchodzisz do "Starego Narakortu". Jest gwarno i tłoczno.'),
    look.

location_choice(main_gate, b) :-
    retract(i_am_at(main_gate)),
    assert(i_am_at(fox_inn)),
    writeln('Wchodzisz do karczmy "Pod Lisem". Jest ciemno i pusto.'),
    look.

location_choice(main_gate, c) :-
    retract(i_am_at(main_gate)),
    assert(i_am_at(forest_camp)),
    writeln('Rozbijasz obóz w lesie za miastem.'),
    random_event(forest_camp).

location_choice(old_narakort, a) :-
    writeln('Pijesz piwo i obserwujesz otoczenie. Nikt nie zwraca na ciebie uwagi.').

location_choice(old_narakort, b) :-
    gold(G),
    (G >= 20 ->
        update_gold(-20),
        writeln('Wynajmujesz pokój na noc. Rankiem opuszczasz karczmę.'),
        peaceful_ending
    ;
        writeln('Nie stać cię na nocleg. Musisz szukać innego miejsca.'),
        retract(i_am_at(old_narakort)),
        assert(i_am_at(main_gate)),
        look
    ).

location_choice(old_narakort, c) :-
    retract(i_am_at(old_narakort)),
    assert(i_am_at(main_gate)),
    look.

location_choice(fox_inn, a) :-
    writeln('Karczmarz podaje ci piwo. W kącie siedzi podejrzany typ.').

location_choice(fox_inn, b) :-
    gold(G),
    (G >= 10 ->
        update_gold(-10),
        writeln('Karczmarz chowa monetę i wskazuje ci pokój.'),
        sleep_in_room
    ;
        writeln('Nie masz wystarczająco złota. Karczmarz kręci nosem.')
    ).

location_choice(fox_inn, c) :-
    writeln('Próbujesz zastraszyć obecnych...'),
    reputation(Rep),
    (Rep >= 3 ->
        writeln('Pokazujesz miecz. Wszyscy się odsuwają.'),
        writeln('"Możesz zostać, ale nie sprawiaj kłopotów" - mówi karczmarz.')
    ;
        writeln('Wybucha bójka!'),
        start_combat([thug, 40])
    ).

random_event(forest_camp) :-
    random(1, 101, Roll),
    (Roll =< 70 ->
        writeln('Noc mija spokojnie. Rankiem ruszasz w dalszą drogę.'),
        peaceful_ending
    ;
        writeln('W nocy zostajesz napadnięty!'),
        start_combat([bandit, 30])
    ).

sleep_in_room :-
    random(1, 101, Roll),
    (Roll =< 50 ->
        writeln('Śpisz spokojnie. Rankiem opuszczasz karczmę.'),
        retract(i_am_at(fox_inn)),
        assert(i_am_at(main_gate)),
        look
    ;
        writeln('W nocy słyszysz podejrzane szelesty...'),
        start_combat([thief, 25])
    ).