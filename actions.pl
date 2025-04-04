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
     Stage == 10 -> action_10;
     Stage == 11 -> action_11;
     Stage == 12 -> action_12;
     Stage == 13 -> action_13;
     Stage == 14 -> action_14;
     Stage == 15 -> action_15;
     Stage == 16 -> action_16;
     Stage == 17 -> action_17;
     Stage == 18 -> action_18;
     Stage == 19 -> action_19;
     Stage == 20 -> action_20;
     Stage == 21 -> action_21;
     Stage == 22 -> action_22;
     Stage == 23 -> action_23;
     Stage == 0 -> bad_ending;
     Stage == 0_1 -> bad_ending_2;
     Stage == 0_2 -> good_ending;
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
    writeln('Strzyga zaatakowala, natychmiast, z pólobrotu, klapiac zebami tuz przed piersia Geralta.'),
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

action_12 :-
    writeln('Strzyga zaatakowala ponownie, natychmiast, z pólobrotu, klapiac zebami tuz przed piersia Geralta.'),
    writeln('a) Odskocz'),
    writeln('b) Zamachnij mieczem').

handle_choice(a) :-
    stage(12),
    !,
    chance_jump,
    retract(stage(12)),
    assert(stage(13)),
    action.

handle_choice(b) :-
    stage(12),
    !,
    chance_attack,
    retract(stage(12)),
    assert(stage(13)),
    action.

action_13 :-
    writeln('Wiedźmin próbuje uderzyc ja w bok glowy srebrnymi kolcami osadzonymi na wierzchniej stronie rekawicy, na knykciach.'),
    writeln('a) Spróbuj uderzyć').

handle_choice(a) :-
    stage(13),
    !,
    chance_attack_2,
    retract(stage(13)),
    assert(stage(14)),
    action.

action_14 :-
    writeln('Strzyga nie spieszyla sie z nastepnym atakiem. Tym razem zblizala sie wolno, szczerzac kly, śliniac sie obrzydliwie.'),
    writeln('a) Ostrożnie obejdź strzygę'),
    writeln('b) Skocz do ataku').

handle_choice(a) :-
    stage(14),
    !,
    writeln('Geralt cofnal sie, szedl pólkolem, ostroznie stawiajac kroki, zwalniajac i przyspieszajac ruchy dekoncentrowal strzyge, utrudnil jej spiecie sie do skoku. Idac wiedzmin rozwijal dlugi, cienki, mocny lancuch, obciazony na koncu. Lancuch byl ze srebra.'),
    retract(stage(14)),
    assert(stage(15)),
    action.

handle_choice(b) :-
    stage(14),
    !,
    writeln('Strzyga rzuca się na ciebie. Umierasz.'),
    player_dead(true),
    retract(stage(14)),
    assert(stage(0)),
    action.

action_14 :-
    writeln('Strzyga nie spieszyla sie z nastepnym atakiem. Tym razem zblizala sie wolno, szczerzac kly, śliniac sie obrzydliwie.'),
    writeln('a) Ostrożnie obejdź strzygę'),
    writeln('b) Skocz do ataku').

handle_choice(a) :-
    stage(14),
    !,
    writeln('Geralt cofnal sie, szedl pólkolem, ostroznie stawiajac kroki, zwalniajac i przyspieszajac ruchy dekoncentrowal strzyge, utrudnil jej spiecie sie do skoku. Idac wiedzmin rozwijal dlugi, cienki, mocny lancuch, obciazony na koncu. Lancuch byl ze srebra.'),
    retract(stage(14)),
    assert(stage(15)),
    action.

handle_choice(b) :-
    stage(14),
    !,
    writeln('Strzyga rzuca się na ciebie. Umierasz.'),
    player_dead(true),
    retract(stage(14)),
    assert(stage(0)),
    action.

action_15 :-
    writeln('W momencie gdy strzyga sprezyla sie i skoczyla, lancuch swisnal w powietrzu i zwijajac sie jak wąż, w okamgnieniu oplótl ramiona, szyje i glowe potwora. Strzyga zwalila sie w skoku, wydajac przeszywajacy uszy wizg. Miotala sie po posadzce, ryczac okropnie, nie wiadomo bylo, z wscieklosci czy z palacego bólu, jaki zadawal jej nienawistny metal.'),
    writeln('a) Dobądź miecza i zabij strzygę'),
    writeln('b) Odsuń się od spętanej strzygi').

handle_choice(a) :-
    stage(15),
    !,
    writeln('Źle, miałeś nie zabijać strzygi.'),
    striga_dead(true),
    retract(stage(15)),
    assert(stage(0_1)),
    action.

handle_choice(b) :-
    stage(15),
    !,
    writeln('Wiedzmin nie dobywal miecza. Jak do tej pory nic w zachowaniu strzygi nie dawalo powodów przypuszczac, ze móglby to byc przypadek nieuleczalny. Geralt cofnal sie na odpowiednia odleglosc i nie spuszczajac wzroku z kotlujacego sie na posadzce ksztaltu, oddychal gleboko, koncentrowal sie.'),
    retract(stage(15)),
    assert(stage(16)),
    action.

action_16 :-
    writeln('Lancuch pekl, srebrne ogniwa, jak deszcz, sypnely sie na wszystkie strony, dzwoniac po kamieniu. Zaslepiona wsciekloscia strzyga runela do ataku wyjac.'),
    writeln('a) Odskocz'),
    writeln('b) Zamachnij mieczem'),
    writeln('c) Znak').

handle_choice(a) :-
    stage(16),
    !,
    chance_jump,
    retract(stage(16)),
    assert(stage(17)),
    action.

handle_choice(b) :-
    stage(16),
    !,
    chance_attack,
    retract(stage(16)),
    assert(stage(17)),
    action.

handle_choice(c) :-
    stage(16),
    !,
    writeln('Geralt czekal spokojnie, uniesiona prawa dlonia kreslil przed soba Znak Aard. Strzyga poleciala w tyl kilka kroków jak uderzona mlotem, ale utrzymala sie na nogach, wyciagnela szpony, obnazyla kly. Jej wlosy uniosly sie i zalopotaly, jak gdyby szla pod gwaltowny wiatr. Z trudem, charczac, krok po kroku, powoli szla. Jednak szla. Geralt zaniepokoil sie. Nie oczekiwal, ze tak prosty Znak zupelnie sparalizuje strzyge, ale i nie spodziewal sie, ze bestia pokona opór tak latwo.'),
    retract(stage(16)),
    assert(stage(17)),
    action.

action_17 :-
    writeln('Strzyga skulila sie, zrejterowala zygzakiem, Geralt byl znowu blisko, klinga migotala mu w dloni. Oczy wiedzmina rozpalily sie zlowrogim blaskiem, zza zacisnietych zebów rwal sie chrapliwy ryk. Strzyga znów cofnela sie pchnieta do tylu moca skoncentrowanej nienawisci, zlosci i przemocy emanujacych z atakujacego ja czlowieka, bijacych w nia falami, wdzierajacych sie do mózgu i trzewi. Przerazona az do bólu nie znanym jej dotychczas uczuciem wydala z siebie roztrzesiony, cienki kwik, zakrecila sie w miejscu i rzucila do oblakanczej ucieczki w mroczna platanine korytarzy dworzyszcza.'),
    writeln('a) Goń strzygę aby ją zabić'),
    writeln('b) Przygotuj się do odczarowania strzygi').

handle_choice(a) :-
    stage(17),
    !,
    writeln('Źle, miałeś nie zabijać strzygi.'),
    striga_dead(true),
    retract(stage(17)),
    assert(stage(0_1)),
    action.

handle_choice(b) :-
    stage(17),
    !,
    writeln('Geralt, wstrzasany dreszczem, stal posrodku sali. Sam. Zadygotal na wspomnienie momentu, w którym wchlonal w siebie ten ladunek zla, by skierowac go, jak zwierciadlem, na potwora. Nigdy jeszcze nie spotkal sie z taka koncentracja nienawisci i morderczego szalu, nawet u bazyliszków cieszacych sie pod tym wzgledem najgorsza slawa. Tym lepiej, tym mocniejsze uderzenie odebrala sama strzyga. To mu da troche wiecej czasu na dalsze dzialanie, zanim bestia otrzasnie sie z szoku.Strzyga nie moze dostac sie do krypty przed jutrzenka, inaczej caly dotychczasowy trud zda sie na nic.'),
    retract(stage(17)),
    assert(stage(18)),
    action.

action_18 :-
    writeln('Zszedl po schodach. Krypta byla nieduza, miescila trzy kamienne sarkofagi.'),
    writeln('a) Spójrz na pierwszy sarkofag'),
    writeln('b) Spójrz na drugi sarkofag'),
    writeln('c) Zacznij przygotowania').

handle_choice(a) :-
    stage(18),
    !,
    writeln('Pierwszy sarkofag, stojący w najciemniejszym kącie krypty, był masywny i nienaruszony. Jego pokrywa została dokładnie uszczelniona - widać było ślady starej zaprawy, która z czasem stwardniała niczym skała. W przeciwieństwie do pozostałych grobowców ten wydawał się nietknięty przez wieki. Nie było na nim żadnych śladów prób otwarcia, żadnych pęknięć ani przesunięć.'),
    action.

handle_choice(b) :-
    stage(18),
    !,
    writeln('Drugi sarkofag, stojący po lewej stronie krypty, był otwarty i pusty. Pokrywa leżała obok, przesunięta niedbale, jakby ktoś - lub coś - wyszło z niego w pośpiechu. Wewnątrz, na kamiennej płycie, wciąż widniały resztki zbutwiałego materiału, być może dawnego całunu pogrzebowego.'),
    action.

handle_choice(c) :-
    stage(18),
    !,
    retract(stage(18)),
    assert(stage(19)),
    action.

action_19 :-
    writeln('Wiedźmin zaczął przygotowania w grobowcu z którego wyszła strzyga.'),
    writeln('a) W pierwszym'),
    writeln('b) W drugim').

handle_choice(a) :-
    stage(19),
    !,
    writeln('Źle.'),
    retract(stage(19)),
    assert(stage(0_1)),
    action.

handle_choice(b) :-
    stage(19),
    !,
    writeln('Geralt wydobyl zza pazuchy trzeci flakonik, wypil szybko jego zawartosc, wszedl do grobowca, zanurzyl sie w nim. Zasunal pokrywe dopiero wtedy, gdy z góry uslyszal znów ryk strzygi. Polozyl sie na wznak, na plycie od wewnatrz nakreslil Znak Yrden. Na piersiach polozyl miecz i postawil malenka klepsydre wypelniona fosforyzujacym piaskiem. Skrzyzowal rece. Nie slyszal juz wrzasków strzygi przetrzasajacej dworzyszcze. Przestawal slyszec cokolwiek, bo czworolist i jaskólcze ziele zaczynaly dzialac.'),
    writeln('Kiedy Geralt otworzyl oczy, piasek w klepsydrze przesypal sie juz do konca, co oznaczalo, ze jego letarg byl nawet dluzszy, niz nalezalo. Nadstawil uszu - nie uslyszal nic. Jego zmysly dzialaly juz normalnie. Ujal miecz w dlon, przesunal reka po pokrywie sarkofagu mruczac formule, po czym lekko, na kilka cali, odsunal plyte. Cisza. Odsunal wieko bardziej, usiadl, trzymajac bron w pogotowiu wystawil glowe ponad grobowiec. W krypcie bylo ciemno, ale wiedzmin wiedzial, ze na zewnatrz swita. Skrzesal ognia, zapalil miniaturowy kaganek, uniósl go, slac na sciany krypty dziwaczne cienie.'),
    retract(stage(19)),
    assert(stage(20)),
    action.

action_20 :-
    writeln('Wygramolil sie z sarkofagu, obolaly, zdretwialy, zziebniety. I wtedy dostrzegl ja. Lezala na wznak przy grobowcu, nieprzytomna. Byla raczej brzydka. Szczuplutka, brudna. Wlosy - ploworude - siegaly jej prawie do pasa. Stawiajac kaganek na plycie uklakl przy niej, pochylil sie. Usta miala blade, na kosci policzkowej duzy krwiak od jego uderzenia.'),
    writeln('a) Oglądaj z oddali'),
    writeln('b) Sprawdź jej zęby').

handle_choice(a) :-
    stage(20),
    !,
    writeln('Wiedźmin przyglądał się dziewczynie w bezpiecznej odległości. Nagle otworzyła oczy.'),
    retract(stage(20)),
    assert(stage(21)),
    action.

handle_choice(b) :-
    stage(20),
    !,
    writeln('Geralt zdjal rekawice, odlozyl miecz, bezceremonialnie zadarl jej palcem górna warge. Zeby miala normalne. Siegnal po jej reke zagrzebana w splatanych wlosach. Zanim namacal dlon, zobaczyl otwarte oczy. Za pózno. Chlasnela go szponami po szyi, tnac gleboko, krew bryznela jej na twarz. Zawyla, godzac w oczy druga reka.'),
    retract(stage(20)),
    assert(stage(21)),
    action.

action_21 :-
    writeln('Zwalil sie na nia, lapiac za przeguby obu rak, przygwazdzajac do posadzki. Klapnela zebami - juz za krótkimi - przed jego twarza. Uderzyl ja czolem w twarz, mocniej przydusil. Nie miala juz dawnej sily, wila sie tylko pod nim. Nie bylo czasu. Wiedzmin zaklal i ugryzl ja mocno w szyje tuz pod uchem, wbil zeby i zaciskal je, dopóki nieludzkie wycie nie zmienilo sie w cienki, rozpaczliwy krzyk, a potem dlawiacy sie szloch - placz krzywdzonej czternastoletniej dziewczynki.'),
    writeln('Puscil ja, gdy przestala sie poruszac, uniósl sie na kolana. Namacal lezacy obok miecz, przylozyl nieprzytomnej dziewczynie ostrze do gardla, pochylil sie nad jej dlonia. Paznokcie byly brudne, polamane, zakrwawione, ale... normalne. Najzupelniej normalne.'),
    writeln('a) Wstań'),
    writeln('a) Tamuj krwawienie').

handle_choice(a) :-
    stage(21),
    !,
    retract(stage(21)),
    assert(stage(22)),
    action.

handle_choice(b) :-
    stage(21),
    !,
    retract(stage(21)),
    assert(stage(22)),
    action.

action_22 :-
    writeln('Wiedzmin wstal z trudem. Przez wejscie do krypty wlewala sie juz lepko-mokra szarosc poranka. Ruszyl ku schodom, ale zachwial sie, usiadl ciezko na posadzce. Przez przesiakniete plótno krew lala mu sie po rece, sciekala do rekawa. Rozpial kaftan, rozdarl koszule, prul, darl szmaty, wiazal je wokól szyi wiedzac, ze nie ma za duzo czasu, ze zaraz zemdleje... Zdazyl. I zemdlal.'),
    writeln('...'),
    writeln('W Wyzimie, za jeziorem, kogut, stroszac pióra w chlodnej wilgoci, zapial ochryple po raz trzeci. Zobaczyl bielone sciany i belkowany sufit komnatki nad kordegarda. Poruszyl glowa krzywiac sie z bólu, jeknal. Szyje mial obandazowana, grubo, solidnie, fachowo..'),
    writeln('Lez czarowniku - powiedzial Velerad. - Lez, nie ruszaj sie'),
    writeln('a) Spytaj o miecz'),
    writeln('b) Spytaj o królewnę').

handle_choice(a) :-
    stage(22),
    !,
    writeln('Mój... miecz...'),
    writeln('Tak, tak. Najwazniejszy jest oczywiscie twój srebrny, wiedzminski miecz. Jest tu, nie obawiaj sie. I miecz, i kuferek. I trzy tysiace orenów. Tak, tak, nic nie mów. To ja jestem stary duren, a ty jestes madry wiedzmin. Foltest powtarza to od dwóch dni'),
    writeln('Dwóch...'),
    writeln('Ano, dwóch. Niezle rozplatala ci szyje, widac bylo wszystko, co tam masz w srodku. Straciles mnóstwo krwi. Szczesciem pognalismy do dworzyszcza zaraz po trzecich kurach. W Wyzimie nikt nie spal tamtej nocy. Nie dalo sie. Okropniescie tam halasowali. Nie meczy cie moje gadanie?'),
    retract(stage(22)),
    assert(stage(23)),
    action.

handle_choice(b) :-
    stage(22),
    !,
    writeln('Kró... lewna?'),
    writeln('Królewna jak królewna. Chuda. I glupawa taka jakas. Placze bez ustanku. I sika w lózko. Ale Foltest mówi, ze to sie jej odmieni. Mysle, ze nie na gorsze, co, Geralt?'),
    retract(stage(22)),
    assert(stage(23)),
    action.

action_23 :-
    writeln('Wiedzmin zamknal oczy. Dobrze, ide juz - Velerad wstal. - Odpoczywaj. Geralt? Zanim pójde, powiedz, dlaczego chciales ja zagryzc? He? Geralt? Wiedzmin spal.'),
    retract(stage(23)),
    assert(stage(0_2)),
    action.

bad_ending :-
    stage(0),
    !,
    writeln('Umarłeś.'),
    writeln('KONIEC GRY.').

bad_ending_2 :-
    stage(0_1),
    !,
    writeln('Nie udało się odczarować strzygi.'),
    writeln('KONIEC GRY.').


good_ending :-
    stage(0_2),
    !,
    writeln('Odczarowałeś strzygę. Dobre zakończenie.'),
    writeln('KONIEC GRY.').

% Walka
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

chance_attack_2 :-
    random(1, 101, Attack),
    (Attack =< 90 ->  % 90% szans na atak
        writeln('Strzyga zaryczala potwornie, wypelniajac dworzyszcze dudniacym echem, przypadla do ziemi, zamarla i poczela wyc, glucho, zlowrogo, wsciekle. Wiedzmin usmiechnal sie zlosliwie. Pierwsza próba, tak jak liczyl, wypadla pomyslnie. Srebro bylo zabójcze dla strzygi, jak dla wiekszosci potworów powolanych do zycia przez czary. Istniala wiec szansa: bestia byla jak inne, a to moglo gwarantowac pomyslne odczarowanie, zas srebrny miecz, ostatecznosc, mógl gwarantowac mu zycie.'),
        striga_damage(100)
    ;
        writeln('Atak nieudany... Strzyga boi się srebra, więc pewnie jest szansa ją odczarować.')).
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
