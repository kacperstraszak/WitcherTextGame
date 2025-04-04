/* The Wither (Act II) by Julian Mossakowski */
/*
# :- set_prolog_flag(encoding, utf8).
# [act_two].
*/
:- dynamic ja/1, masz/1, etap/1, brak/1, cierpliwość_velerada/1, tak/0.
:- retractall(ja(_)), retractall(masz(_)), retractall(brak(_)), retractall(etap(_)), retractall(cierpliwość_velerada(_)).
:- retractall(przedstawiles_sie).

/**/




/* Siadanie bywa ciezkie */

usiądź(X) :-
        etap(1),
        velerad_woli_zebys_usiadl(X),
        retractall(ja(_)),
        assert(ja(X)),
        write('- Słucham - rzekł Velerad, bawiąc się ciężkim buzdyganem leżącym na stole.'),
        retractall(etap(1)),
        assert(etap(2)),
        dialog(2), !.

usiądź(X) :-
        etap(1),
        mozesz_usiasc(X),
        retractall(ja(_)),
        assert(ja(X)),
        write('Velerad skrzywił się, ale nic nie powiedział. Podniósł tylko ciężki buzdygan leżący na stole.'), nl,
        trac_cierpliwosc,
        retractall(etap(1)),
        assert(etap(2)),
        dialog(2), !.

usiądź(X) :-
        ja(stoje),
        velerad_woli_zebys_usiadl(X),
        retractall(ja(_)),
        assert(ja(X)),
        write('Decydujesz się jednak usiąść. Kiedy tylko spocząłeś i wziąłeś oddech, Velerad znów cię pyta:'),nl,
        etap(_),
        loop_dialog(_), !.

usiądź(X) :-
        ja(stoje),
        retractall(ja(_)),
        assert(ja(X)),
        write('Decydujesz się jednak usiąść. Zapomniałeś, jednak, które miejsce wskazał ci Velerad.'),nl,
        trac_cierpliwosc,
        write('Kiedy tylko spocząłeś i wziąłeś oddech, Velerad znów cię pyta:'),nl,
        etap(_),
        loop_dialog(_), !.

usiądź(X) :-
        ja(X),
        write('Już tutaj siedzisz. Przestań się wiercić i odpowiedz Veleradowi.'), nl,
        etap(_),
        loop_dialog(_), !.

usiądź(X) :-
        mozesz_usiasc(X),
        velerad_woli_zebys_usiadl(X),
        retractall(ja(-)),
        assert(ja(X)),
        write('Velerad patrzy na Geralta zdumiony, kiedy wstaje i bez słowa zmienia krzesła. '), nl,
        etap(_),
        loop_dialog(_), !.

usiądź(X) :-
        mozesz_usiasc(X),
        retractall(ja(-)),
        assert(ja(X)),
        write('Velerad patrzy na Geralta zdumiony, kiedy ten wstaje i bez słowa zmienia krzesła. '), nl,
        trac_cierpliwosc,
        etap(_),
        loop_dialog(_), !.

usiądź(_) :-
        write(' Możesz usiąść tylko BLIŻEJ lub DALEJ. '), nl, !.

/* Zwą mnie bezimienny*/
przedstaw_się :-
        przedstawiles_sie,
        write('Velerad juz to słyszał. Powiedziałbym mu coś, co chce usłyszeć.'), nl, !.

przedstaw_się :-
        etap(4),
        assert(przedstawiles_sie),
        write('- Nazywam się Geralt.'), nl,
        write('- Z Rivii, jak wnoszę z wymowy?'), nl,
        write('- Z Rivii.'), nl,
        write('Velerad westchnął.'), nl,
        loop_dialog(4), !.

przedstaw_się :-
        etap(5),
        assert(przedstawiles_sie),
        write('- Nazywam się Geralt.'), nl,
        write('- Może i byc Geralt. Z Rivii, jak wnoszę z wymowy?'), nl,
        write('- Z Rivii.'), nl,
        retractall(etap(5)),
        assert(etap(6)),
        dialog(6), !.

przedstaw_się :-
        etap(1),
        assert(przedstawiles_sie),
        write('- Nazywam się Geralt.'), nl,
        write('Velerad nie chciał tego teraz slyszeć. Na jego twarzy zaczęła malować się złość.'), nl,
        trac_cierpliwosc,
        write('- Z Rivii, jak wnoszę z wymowy?'), nl,
        write('- Z Rivii.'), nl,
        write('- Może i byc Geralt, a teraz słuchaj. - Powiedział Velerad. '),
        retract(etap(1)),
        assert(etap(2)),
        dialog(2), !.

przedstaw_się :-
        assert(przedstawiles_sie),
        write('- Nazywam się Geralt.'), nl,
        write('- Z Rivii, jak wnoszę z wymowy? - Velerad zdenerwował się lekko.'), nl,
        trac_cierpliwosc,
        write('- Z Rivii.'), nl,
        write('- Może i byc Geralt, ale nie o to pytałem. '),
        etap(B),
        loop_dialog(B), !.

/* Pokaż mi swoje towary*/
pokaż(medalion) :-
        brak(medalion),
        write('Velerad juz wie, kim jest Geralt. Może warto spróbować czegoś innego.'), nl, !.

pokaż(ogłoszenie) :-
        brak(ogłoszenie),
        write('Zmięte ogłoszenie wciąż leży na stole. Chyba nic więcej nie można dodać.'), nl, !.


pokaż(medalion) :-
        etap(1),
        retractall(masz(medalion)),
        assert(brak(medalion)),
        write('Geralt rozpinasz kubrak, wydobywając spod niego okrągły medalion na srebrnym łancuszku. '),
        write('Na medalionie wyobrażony jest łeb wilka z wyszczerzonymi kłami. '), nl,
        write('- Rozumiem, ze mam być pod wrażeniem. - Powiedział Velerad, niezbyt zachwycony. '),nl,
        trac_cierpliwosc,
        retract(etap(1)),
        assert(etap(2)),
        dialog(2), !.

pokaż(medalion) :-
        etap(2),
        retractall(masz(medalion)),
        assert(brak(medalion)),
        write('Geralt rozpina kubrak, wydobywając spod niego okrągły medalion na srebrnym łancuszku. '),
        write('Na medalionie wyobrażony jest łeb wilka z wyszczerzonymi kłami. '), nl,
        write('- Ach, a więc to tak - powiedział Velerad coraz bardziej wzburzony. '),nl,
        trac_cierpliwosc,
        write('- Łowca potworów nam się znalazł. Chcesz mi może powiedzieć, że ci trzej wilkolakami byli, co? '),
        write('Czy może jest jakieś inne wyjaśnienie dla wiedźmina, żeby mordować bywalców karczm miejskich?'), nl,
        loop_dialog(2), !.

pokaż(medalion) :-
        etap(3),
        retractall(masz(medalion)),
        assert(brak(medalion)),
        write('Sięgasz w rozcięcie kawtana, wygrzebujesz spod niego okrągły medalion na srebrnym łancuszku. '),
        write('Na medalionie wyobrażony jest łeb wilka z wyszczerzonymi kłami.'), nl,
        write('- Nie wiem jak to ma sie do tego, o co cie pytam, ale niech bedzie, że rozumiesz.'),
        retract(etap(3)),
        sub_decyzja(1), !.

pokaż(medalion) :-
        etap(4),
        retractall(masz(medalion)),
        assert(brak(medalion)),
        write('Znów sięgasz w rozcięcie kaftana, wygrzebujesz okrągły medalion na srebrnym łancuszku. '),
        write('Na medalionie wyobrażony jest łeb wilka z wyszczerzonymi kłami.'),nl,
        retract(etap(4)),
        sub_decyzja(3), !.


pokaż(ogłoszenie) :-
        etap(1),
        retractall(masz(ogłoszenie)),
        assert(brak(ogłoszenie)),
        write('Spokojnym krokiem Geralt podchodzi do Velerada, chcac wreczyc mu znalezione ogłoszenie. '),
        write('To jak się poruszasz daje Veleradowi poczucie, że nie skrzywdzisz go, jednak '),
        write('zaciska mocniej dłoń na buzdyganie. '), nl,
        trac_cierpliwosc,
        retract(etap(1)),
        assert(etap(3)),
        dialog(3), !.

pokaż(ogłoszenie) :-
        etap(2),
        retractall(masz(ogłoszenie)),
        assert(brak(ogłoszenie)),
        retract(etap(2)),
        assert(etap(3)),
        dialog(3), !.

pokaż(_) :-
        write('Obawiam się, że nie wiem o co ci chodzi.'), nl, !.

/* Pytanie 'czy'*/

potwierdź :-
        etap(1),
        write('Po długim spacerze ze strazą do tego pokoju warto odpocząć. Wybierz gdzie chcesz usiąść.'), nl, !.

potwierdź :- 
        etap(2),
        loop_dialog(2), !.

potwierdź :-
        etap(3),
        write('Kiwa głową na znak, że zrozumiał. Velerad sapnął gniewnie.'), nl,
        retract(etap(3)),
        sub_decyzja(2), !.



potwierdź :-
        etap(4),
        write('- Mam. - Odpowiada krótko'), nl, 
        trac_cierpliwosc,
        loop_dialog(4), !.

potwierdź :-
        etap(5),
        write('- Mam. - Odpowiada krótko'), nl, 
        trac_cierpliwosc,
        loop_dialog(5), !.

potwierdź :-
        write('- Pewnie.'), nl,
        dialog(7), !.

zaprzecz :-
        etap(1),
        write(' Wiedźmin nie siada. '),nl,
        write('- Dobrze, więc. Nie chcesz usiąść, możesz tam stać. Nie ruszaj się tylko. - Powiedział Velerad, '),
        write('kładąc rękę na buzdyganie, bedąc gotowym się obronić, jeśli mu zagrozisz.'),
        trac_cierpliwosc,
        retract(etap(1)),
        assert(etap(2)),
        dialog(2), !.

zaprzecz :-
        etap(2),
        trac_cierpliwosc,
        write('- Bardzo śmieszne, ale jeśli nie chcesz skończyć na palu, radzę, zebyś stał się bardziej rozmowny.'),
        nl, loop_dialog(2), !.

zaprzecz :-
        etap(3),
        trac_cierpliwosc,
        write('- Bardzo śmieszne, ale jeśli nie chcesz skończyć na palu, radzę, zebyś stał się bardziej rozmowny.'),
        nl, loop_dialog(3), !.

zaprzecz :-
        etap(4),
        write('- Nie mam. - Wiedźmin odpowiada chłodno.'),nl, nl,
        write('To nie była mądra decyzja.'),nl, nl,
        write('- A wiec to tak. Zabijasz trzy osoby w karczmie i liczysz, ze mozesz uciec kiedy '),
        write('zostawimy cie z bestia. '),
        game_over, !.

zaprzecz :-
        etap(5),
        write('- Nie mam. - Wiedźmin odpowiada krótko.'), nl,
        trac_cierpliwosc,
        loop_dialog(5), !.

zaprzecz :-
        etap(6),
        write('- Nie bardzo, ale tobie nie zabronię.'),nl,
        dialog(7), !.

sub_decyzja(1) :-
        przedstawiles_sie,
        assert(etap(6)),
        dialog(6).

sub_decyzja(1) :-
        assert(etap(5)),
        dialog(5).

sub_decyzja(2) :-
        masz(medalion),
        assert(etap(4)),
        dialog(4).
sub_decyzja(2) :-
        przedstawiles_sie,
        assert(etap(6)),
        dialog(6).
sub_decyzja(2) :-
        assert(etap(5)),
        dialog(5).

sub_decyzja(3) :-
        przedstawiles_sie,
        assert(etap(6)),
        dialog(6).

sub_decyzja(3) :-
        assert(etap(5)),
        dialog(5).


/* Rozwój fabuły*/

dialog(2) :-
        write('- Ja jestem Velerad, grododzierżca Wyzimy. Co mi masz do powiedzenia, '),
        write('mości rozbójniku, zanim pojdziesz do lochu? Trzech zabitych, proba rzucenia '),
        write('uroku, niezle, calkiem niezle. Za takie rzeczy u nas w Wyzimie wbija się na pal. '),
        write('Ale ze mnie sprawiedliwy człek, wyslucham cie przedtem. Mów.'),nl,
        write('To dobry moment, żeby pokazać to ogłoszenie'), nl.

dialog(3) :-
        masz(medalion),
        write('Wiedźmin rozpina kubrak, wydobywasz spod niego zwitek białej koziej skóry. '),
        sub_dialog(1).

dialog(3) :-
        write('Wiedźmin sięga w rozcięcie kawtana, wygrzebujesz z niego zwitek białej koziej skóry. '),
        sub_dialog(1).

dialog(4) :-
        write('medalion wiedźmiński masz?'), nl.

dialog(5) :-
        write('- Imię jakies masz? Może być byle jakie, nie pytam z ciekawości, tylko dla ułatwienia rozmowy. '), nl.

dialog(6) :-
        nl, write('- Tak. Wiesz co, Geralt? Z tym - Velerad klepnął w orędzie otwartą dłonią - '),
        write('z tym daj sobie spokój. To poważna sprawa. Wielu już próbowało. To, bracie, nie '),
        write('to samo, co paru obwiesiów pochlastać.'), nl, 
        write('- Wiem. To mój fach, grododzierżco. Napisane jest: trzy tysiace orenów nagrody.'),nl,
        write('- Trzy tysiące - Velerad wydał wargi. Z królestwem w tym stanie nagroda wydawała '),
        write('się za duża, nawet na krolewską sakwę.'), nl,
        write('- Co za czasy - westchnął grododzierżca. - Co za parszywe czasy! Jeszcze dwadzieścia '),
        write('lat temu, kto by pomyślał, nawet po pijanemu, że takie profesje bedą? Wiedzmini! '),
        write('Wędrowni zabójcy bazyliszków! Domokrążni pogromcy smoków i utopców! Geralt? W twoim '),
        write('cechu piwo wolno pić?'), nl.

dialog(7) :-
        write('Velerad klasnął w dłonie.'),nl,
        write('- Piwa! - zawolal. '),
        sub_dialog(2), nl,
        write('Velerad już wie, kim jest Geralt, i czego szuka w Wyzimie. Z jakiegoś powodu grododzierżca mu współczuje. '),
        [act_two_info].

sub_dialog(1) :-
        write('Dobyte ogłoszenie kładzie na stole przed Veleradem'), nl,
        write('- Na rozstajach, po karczmach przybijacie - mówi cicho. - Prawda to, co napisane?'), nl,
        write('- A - mruknął Velerad, patrząc na wytrawione na skórze runy. - To taka '),
        write('sprawa. Że też od razu się nie domyślilem. Ano, prawda, najprawdziwsza. '),
        write('Podpisane jest: Foltest, król, pan Temerii, Pontaru i Mahakamu. Znaczy, '),
        write('prawda. Ale orędzie orędziem, a prawo prawem. Ja tu, w Wyzimie, prawa '),
        write('pilnuje i porządku! Ludzi mordować nie pozwolę! Zrozumiałeś?'), nl.

sub_dialog(2) :-
        ja(dalej),
        write('- A ty, Geralt, siadaj bliżej, co mi tam!'), nl.

sub_dialog(2) :-
        ja(stoje),
        write('- A ty, Geralt, siadaj bliżej, co mi tam!'), nl.
sub_dialog(2) :-
        nl.        

/*Będziemy tu siedzieć, aż sie nie przyznasz*/
loop_dialog(2) :-
        write('- No słucham. Co masz mi do powiedzenia? - Velerad pyta nerwowo. To dobry moment, żeby pokazać to ogłoszenie.'), nl.

loop_dialog(3) :-
        write('- No słucham. Zrozumiałes?'), nl.

loop_dialog(4) :-
        write('-A mogłbys mi pokazać, proszę, ten medalion?'), nl.

loop_dialog(5) :-
        write('- Szkoda ceregieli. Już nieważne o te morderstwa, chcę z tobą normalnie pogadać. Dasz mi jakieś imię, którego mogę użyć?'), nl.


ekwipunek :-
        masz(X), write(X), nl, fail.
ekwipunek.

/*Nie złość mnie: nie polubisz mnie, gdy będę zły*/

trac_cierpliwosc :-
        nl,write('Nie jestem pewien, czy to był dobry pomysł. '),
        cierpliwość_velerada(X),
        zmniejsz_cierpliwosc(X).

zmniejsz_cierpliwosc(3) :-
        retract(cierpliwość_velerada(3)),
        assert(cierpliwość_velerada(2)),
        write('Velerad nie jest zadowolony. Zostały ci jeszcze dwie szanse.'), nl, nl.

zmniejsz_cierpliwosc(2) :-
        retract(cierpliwość_velerada(2)),
        assert(cierpliwość_velerada(1)),
        write('Velerad nie jest zadowolony. Została ci ostatnia szansa.'), nl, nl.

zmniejsz_cierpliwosc(1) :-
        write('Velerad wstał oburzony. Dawno nikt go tak nie rozgniewał. '), nl,
        !, game_over.

cierpliwość_velerada :-
        cierpliwość_velerada(X), write(X), nl.

game_over :-
        retractall(ja(_)), retractall(masz(_)), retractall(brak(_)),
        retractall(etap(_)), retractall(cierpliwość_velerada(_)), retractall(przedstawiles_sie),
        write('- Dalem ci szanse, a ty tylko zmarnowales moj czas. Straz! - '),
        write('Velerad zawolal straznikow czatujacych za drzwiami. - Zabierzcie go do aresztu. I '),
        write('przygotujcie pal na jutrzejszą egzekucje.'),nl,nl,
        write('Następnego dnia, kiedy publiczność zebrała się przy rynku, by podziwiać egzekucję, dokonałeś żywota 8 stóp nad ziemią nabity na pal.'),nl, nl,
        write("Jeśli chcesz spróbować jeszcze raz, napisz 'tak.'."), nl,
        fail.  

instrukcje :- 
        write("==============================================================================================="), nl,
        write("Dostepne komendy:"), nl,
        write("         instrukcje - wyswietla ową wiadomość."), nl,
        write("         usiądź(X) - usiądziesz w wybranym miejscu (DALEJ, albo BLIŻEJ)."), nl,
        write("         pokaż(X) - pokazujesz przedmiot ze swojego ekwipunku"), nl,
        write("         potwierdź - czasem szkoda słów na wyrażanie, że się rozumie - kiwnięcie głową wystarczy."), nl,
        write("         zaprzecz - nie musisz się zawsze ze wszystkimi zgadzać - czasem możesz wyrazić swoje odmienne zdanie"), nl,
        write('         przedstaw_się - Imię ma moc - warto wiedzieć, kiedy go użyć. Lepiej, żeby twoi wrogowie nie wiedzieli jak się nazywasz. '), nl,
        write('         cierpliwość_velerada - Pokaże ci, ile razy możesz się pomylić, zanim Velerad straci cierpliwość. '), nl,
        write('         ekwipunek - wyświetla przedmioty, które masz przy sobie.'), nl,
        write("==============================================================================================="), nl,
        nl.

tak :-
        assert(ja(stoje)),
        assert(velerad_woli_zebys_usiadl(dalej)),
        assert(mozesz_usiasc(bliżej)),
        assert(mozesz_usiasc(dalej)),
        assert(masz(ogłoszenie)),
        assert(masz(medalion)),
        assert(etap(1)),
        assert(cierpliwość_velerada(3)),
        nl, write('----------------------------------------------------------------------------------------------------. '), nl,
        nl, write('ROZDZIAŁ II. '), nl,
        nl, write('Strażnicy prowadzą cię przed Velerada, grododzierżcę Wyzimy. W karczmie straciłeś ostrożność. '), nl,
        write('Tutaj nie możesz popełnić tego samego błędu. Velerad da ci tylko 3 szanse, zanim kompletnie wyprowadzisz go z równowagi. '), nl, nl,
        instrukcje,
        nl,
        write('Velerad, podrapał się w podbródek, zastanowił się. '),
        write('Nie usmiechało mu się pozostanie sam na sam z tobą.'),nl,
        write('- Wyjdźcie - rozkazał strażnikom w końcu. Nie przeszukali cię dokładnie - zabrali całą broń, '),
        write('owszem, ale wciąż masz swój wiedźmiński MEDALION, potwierdzający twoją tożsamość zawodowego łowcy potworów '),
        write('oraz OGŁOSZENIE z rozstajów, które cię sprowadziło do tego miasta. Mogą być przydatne w tej rozmowie. '), nl,
        write('- A ty siadaj. Nie, nie tu. Tam dalej, jeśli wola.'),nl,
        write('Twój wyglad i zachowanie w karczmie dawało mu powodów, żeby się ciebie bać. Lepiej robić, co każe.'), nl,
        write('Możesz usiąść BLIŻEJ lub DALEJ od niego.'), nl,
        nl, !.
:- tak.