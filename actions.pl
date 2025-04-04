:- discontiguous handle_choice/1.

action :-
    stage(Stage),
    (Stage == 1 -> action_1;
     Stage == 2 -> action_2;
     Stage == 3 -> action_3;
     Stage == 4 -> action_4;
     Stage == 5 -> action_5;
     Stage == 6 -> action_6;
     Stage == 7 -> action_7;
     Stage == 8 -> action_8;
     Stage == 9 -> action_9;
     writeln('Błąd etapu: nieznany etap')).

action_1 :-
    writeln('a) Wstań.').

handle_choice(a) :-
    stage(1),
    !,
    writeln('Wiedźmin zbiegł na dół po schodach.'),
    retract(stage(1)),
    assert(stage(2)),
    action.

action_2 :-
    writeln('Na dziedzincu bylo jeszcze na tyle jasno, by nadchodzacy czlowiek mógl zobaczyc twarz wiedzmina. Czlowiek - byl to Ostrit - cofnal sie gwaltownie, mimowolny grymas przerazenia i wstretu wykrzywil mu usta.'),
    writeln('a) Przestrasz go.'),
    writeln('b) Przywitaj się.'),
    writeln('c) Wytłumacz dlaczego tak wyglądasz.').

handle_choice(a) :-
    stage(2),
    !,
    writeln('Wiedźmin skradał się, a następnie wydał z siebie głośny krzyk. Ostrit wrzasnął niemal niedostając zawału.'),
    retract(stage(2)),
    assert(stage(3)),
    action.

handle_choice(b) :-
    stage(2),
    !,
    writeln('Cześć Ostrit!.'),
    retract(stage(2)),
    assert(stage(3)),
    action.

handle_choice(c) :-
    stage(2),
    !,
    writeln('Po wypiciu mieszanki pokrzyku, tojadu i swietlika twarz nabiera koloru kredy, a zrenice zajmuja cale teczówki. Ale mikstura pozwala widziec w najglebszych ciemnosciach, a o mi chodzi.'),
    retract(stage(2)),
    assert(stage(3)),
    action.

action_3 :-
    writeln('Wygladasz, jakbys juz byl trupem, czarowniku - powiedzial Ostrit. - Pewnie ze strachu. Nie bój sie. Przynosze ci ulaskawienie'),
    writeln('a) Odpowiedz.'),
    writeln('b) Milcz.').

handle_choice(a) :-
    stage(3),
    !,
    writeln('Ułaskawienie?'),
    retract(stage(3)),
    assert(stage(4)),
    action.

handle_choice(b) :-
    stage(3),
    !,
    writeln('...'),
    writeln('Nie slyszysz, co powiedzialem, rivski znachorze?'),
    retract(stage(3)),
    assert(stage(4)),
    action.

action_4 :-
    writeln('Jestes uratowany. I bogaty - Ostrit zwazyl w reku spora sakwe i rzucil ja pod nogi Geralta. - Tysiac orenów. Bierz to, wsiadaj na konia i wynos sie stad!'),
    writeln('a) Weź sakwę.'),
    writeln('b) Odpowiedz.'),
    writeln('c) Milcz.').

handle_choice(a) :-
    stage(4),
    !,
    gold(G),
    NewG is G + 1000,
    retract(gold(_)),
    assert(gold(NewG)),
    writeln('Przyjąłeś 1000 orenów. Czy spełnisz życzenie Ostrita?'),
    retract(stage(4)),
    assert(stage(5)),
    action.

handle_choice(b) :-
    stage(4),
    !,
    writeln('O co chodzi?'),
    retract(stage(4)),
    assert(stage(5)),
    action.

handle_choice(c) :-
    stage(4),
    !,
    writeln('...'),
    writeln('Nie wytrzeszczaj na mnie oczu! - Ostrit podniósl glos.'),
    retract(stage(4)),
    assert(stage(5)),
    action.

action_5 :-
    writeln('Latwiej bedzie usunac Foltesta z tronu, jezeli strzyga dokuczy ludziom jeszcze bardziej? Jezeli królewskie szalenstwo do cna obrzydnie i wielmozom, i pospólstwu, prawda? Jechalem do was przez Redanie, przez Novigrad. Wiele sie tam mówi o tym, ze niektórzy w Wyzimie wygladaja króla Vizimira jako wybawiciela i prawdziwego monarche. Ale mnie, panie Ostrit, nie obchodzi ani polityka, ani sukcesje tronów, ani przewroty palacowe. Ja jestem tu, aby wykonac prace. Nie slyszeliscie nigdy o poczuciu obowiazku i zwyklej uczciwosci? O etyce zawodowej?'),
    writeln('Uwazaj, do kogo mówisz, wlóczego! - krzyknal wsciekle Ostrit, kladac dlon na rekojesci miecza. - Dosc juz mam tego, nie przywyklem dyskutowac z byle kim! Patrzcie go, etyka, kodeksy, moralnosc?! Kto to mówi? Zbój, który ledwo przybyl, pomordowal ludzi? Precz stad, zanim plazem przez pysk przejade!'),
    writeln('a) Spróbuj go uspokoić bez broni.'),
    writeln('b) Rzuć znak.'),
    writeln('c) Uderz go mieczem.').

handle_choice(a) :-
    stage(5),
    !,
    writeln('“Uciekaj zanim zmienię zdanie”. Mężczyzna zaczął uciekać, ale nie patrząc pod nogi potknął się o kamień, upadł i stracił przytomność.'),
    retract(stage(5)),
    assert(stage(6)),
    action.

handle_choice(b) :-
    stage(5),
    !,
    writeln('Wiedźmin nakreślił w powietrzu znak Aksji. Ostrit wyglądał na zdezorientowanego. Wiedźmin nakazał mu uspokoić się i związać sznurem.'),
    retract(stage(5)),
    assert(stage(6)),
    action.

handle_choice(c) :-
    stage(5),
    !,
    writeln('Wiedzmin nie myslal tracic sil na zaklecia, ani tym bardziej narazac srebrnej klingi na zetkniecie sie z brzeszczotem Ostrita. Znurkowal pod mlynkujacym ostrzem i nasada piesci, srebrnymi cwiekami mankietu uderzyl wielmoze w skron.'),
    retract(stage(5)),
    assert(stage(6)),
    action.

action_6 :-
    writeln('Ostrit oprzytomnial rychlo, wodzil wkolo oczami w zupelnej ciemnosci. Spostrzegl, ze jest zwiazany. Geralta, który stal tuz obok, nie widzial. Ale zorientowal sie, gdzie jest, i zawyl, przeciagle, przerazliwie.'),
    writeln('Milcz - rzekl wiedzmin. - Bo przyciagniesz ja przed czasem.'),
    writeln('Ty przeklety morderco! Gdzie jestes? Rozwiaz mnie natychmiast, lajdaku! Bedziesz za to wisial, suczy synu!'),
    writeln('Milcz.'),
    writeln('Ostrit dyszal ciezko. "Zostawisz mnie jej na pozarcie! Zwiazanego?" - spytal juz ciszej, dorzucajac plugawe wyzwisko prawie szeptem.'),
    writeln('a) Powiedz że tak.'),
    writeln('b) Powiedz że nie.').

handle_choice(a) :-
    stage(6),
    !,
    writeln('Koniec etapu.'),
    retract(stage(6)),
    assert(stage(7)),
    action.