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
    writeln('Tak.'),
    retract(stage(6)),
    assert(stage(7)),
    action.

handle_choice(b) :-
    stage(6),
    !,
    writeln('Nie.'),
    retract(stage(6)),
    assert(stage(7)),
    action.

action_7 :-
    writeln('Wiedzminie?'),
    writeln('Tak?'),
    writeln('To prawda, ze chcialem obalic Foltesta. Nie ja jeden. Ale ja jeden pragnalem jego smierci, chcialem, by umarl w mekach, by oszalal, by zywcem zgnil. Wiesz, dlaczego?'),
    writeln('a) Powiedz mu żeby zamilkł.'),
    writeln('b) Słuchaj dalej.').

handle_choice(a) :-
    stage(7),
    !,
    writeln('Zamilcz - warknął Geralt. Mężczyzna zignorował jego prośbę.'),
    retract(stage(7)),
    assert(stage(8)),
    action.

handle_choice(b) :-
    stage(7),
    !,
    writeln('...'),
    retract(stage(7)),
    assert(stage(8)),
    action.

action_8 :-
    writeln('Kochalem Adde. Królewska siostre. Królewska kochanke. Królewska dziewke. Kochalem ja... Uwierz mi, nie rzucalem zadnych uroków. Nie znam sie na zadnych czarach. Tylko raz w zlosci powiedzialem... Tylko raz. To jego matka, stara królowa. To na pewno ona. Nie mogla patrzec, ze on i Adda... To nie ja. Ja tylko raz, wiesz, próbowalem perswadowac, a Adda... Wiedzminie! Zamroczylo mnie i powiedzialem... Wiedzminie? To ja? Ja?'),
    writeln('a) Tak, to twoja wina.'),
    writeln('b) Nie, to nie twoja wina.'),
    writeln('c) To już nie ma znaczenia.').

handle_choice(a) :-
    stage(8),
    !,
    retract(stage(8)),
    assert(stage(9)),
    action.

handle_choice(b) :-
    stage(8),
    !,
    retract(stage(8)),
    assert(stage(9)),
    action.

handle_choice(c) :-
    stage(8),
    !,
    retract(stage(8)),
    assert(stage(9)),
    action.

action_9 :-
    writeln('Wiedzminie? Pólnoc blisko?; Blisko.'),
    writeln('Ostrit nie uslyszal zgrzytu odsuwanej plyty grobowca, ale wiedzmin tak. Pochylil sie i rozcial sztyletem wiezy wielmozy. Ostrit nie czekal na zadne slowa, zerwal sie, niezgrabnie pokustykal zdretwialy, pobiegl. Jego wzrok na tyle juz przyzwyczail sie do ciemnosci, ze widzial droge prowadzaca z glównej sali do wyjscia.'),
    writeln('Z hukiem wyskoczyla z podlogi plyta blokujaca wejscie do krypty. Geralt, przezornie ukryty za balustrada schodów, dostrzegl pokraczna postac strzygi, pedzaca zwinnie, szybko i nieomylnie w slad za oddalajacym sie tupotem butów Ostrita. Strzyga nie wydala z siebie najmniejszego dzwieku.'),
    writeln('a) Krzyknij “Uważaj!”'),
    writeln('b) Oglądaj rozwój sytuacji.').

handle_choice(a) :-
    stage(9),
    !,
    writeln('Wiedźmin krzyknął, ale na niewiele się to zdało.'),
    retract(stage(9)),
    assert(stage(10)),
    action.

handle_choice(b) :-
    stage(9),
    !,
    writeln('Wiedźmin nie zareagował.'),
    retract(stage(9)),
    assert(stage(10)),
    action.

action_10 :-
    writeln('Potworny, rozedrgany, opetanczy wrzask rozdarl noc, wstrzasnal starymi murami i trwal, wznoszac sie i opadajac, wibrujac. Wiedzmin nie mógl dokladnie ocenic odleglosci - jego wyczulony sluch mylil - ale wiedzial, ze strzyga dopadla Ostrita szybko.'),
    writeln('Strzyga pożerała Ostrita. Wiedźmin poprawił zbroję i czekał. Uslyszal. Szla powoli, czlapiac po posadzce. A potem zobaczyl ja.'),
    writeln('Nieproporcjonalnie duza glowa osadzona na krótkiej szyi okolona byla splatana, wijaca sie aureola czerwonawych wlosów. Oczy swiecily w mroku jak dwa karbunkuly.'),
    writeln('Strzyga stala nieruchomo, wpatrzona w Geralta. Nagle otworzyla paszcze - jak gdyby chwalac sie rzedami bialych, spiczastych zebisk, po czym klapnela zuchwa z trzaskiem przypominajacym zamykanie skrzyni.'),
    writeln('a) Dobądź miecza'),
    writeln('b) Odskocz').

handle_choice(a) :-
    stage(10),
    !,
    writeln('Zanim Geralt zdążył sięgnąć po miecz, strzyga skoczyla, z miejsca, bez rozbiegu, godzac w wiedzmina okrwawionymi pazurami..'),
    retract(stage(10)),
    assert(stage(11)),
    action.

handle_choice(b) :-
    stage(10),
    !,
    writeln('Geralt odskoczyl w bok, zawirowal w blyskawicznym piruecie, strzyga otarla sie o niego, tez zawirowala, tnac powietrze szponami.'),
    retract(stage(10)),
    assert(stage(11)),
    action.

action_11 :-
    writeln('Strzyga zaatakowala ponownie, natychmiast, z pólobrotu, klapiac zebami tuz przed piersia Geralta.'),
    writeln('a) Odskocz'),
    writeln('b) Zamachnij mieczem').

handle_choice(a) :-
    stage(11),
    !,
    chance_jump,
    retract(stage(11)),
    assert(stage(12)),
    action.

handle_choice(b) :-
    stage(11),
    !,
    chance_attack,
    retract(stage(11)),
    assert(stage(12)),
    action.

chance_jump :-
    random(1, 101, Roll),
    (Roll =< 80 ->  % 80% szans na unik
        writeln('Zwinny unik! Udaje ci się uniknąć ataku Strzygi.'),
    ;
        writeln('Nie udało się uniknąć...')),
        player_damage(5).
    .

chance_attack :-
    random(1, 101, Attack),
    (Attack =< 60 ->  % 60% szans na atak
        writeln('Zadajesz obrażenia.'),
        striga_damage(10)
    ;
        writeln('Atak nieudany...')).
    .

player_damage(Damage) :-
    health(HP),
    NewHP is max(0, HP - Damage),
    retract(health(_)),
    assert(health(NewHP)),
    (NewHP > 0 ->
        format('Tracisz ~w zdrowia. Pozostało ci ~w HP.~n', [Damage, NewHP])
    ; player_dead(true)).

striga_damage(Damage) :-
    striga_health(HP),
    NewHP is max(0, HP - Damage),
    retract(striga_health(_)),
    assert(striga_health(NewHP)),
    (NewHP > 0 ->
        format('Zadajesz ~w obrażeń. Strzydze pozostało ~w HP.~n', [Damage, NewHP])
    ; striga_dead(true)).
