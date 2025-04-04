/* The Wither (Act II) by Julian Mossakowski */
:- [options].
:- dynamic meeting/0.
:- retractall(meeting).

a :-
    rozmowca(velerad),
    wiem_o(czarodzieje_1),
    wiem_o(druga_nagroda),
    retract(rozmowca(velerad)),
    retract(powinienem_sprawdzic(krol)),
    assert(rozmowca(segelin)),
    assert(powinienem_sprawdzic(strzyga_2)),
    assert(powinienem_sprawdzic(mlynarz)),
    assert(powinienem_sprawdzic(czarodzieje_2)),
    write('- Do pałacu tego nowego, którędy?'),nl,
    write('- Spokojnie, zaprowadzę cię. '),
    write('Tylko Geralt: ostrożnie w tym pałacu, bacz na słowa, zwłaszcza przy królu. Segelin może ci poradzić,'),
    write('abyś nie używał słowa "strzyga", tylko "królewna". Podobno kiedyś spotkał go za to gniew króla.'), nl,
    nl, write("============================================================================="), nl,
    write('Foltest był szczupły, miał ładną - za ładną - twarz. Nie miał jeszcze czterdziestki. Siedział przy '),
    write('kominku, po obu stronach mając swoich zaufanych doradców - OSTRITA, oraz SEGELINA'),
    write('- Ach, a więc to jest ten wiedźmin. - Powiedział król, kiedy Geralt zbliżył się do światła. - Włosy '),
    write('siwe jak twoje, Segelin, a jednak wygląda na młodszego niż my wszyscy. Mam nadzieję, że jednak masz jakieś doświadczenie.'), nl,
    write('- Trochę mam. - odpowiadaż sucho.'),nl,
    write('- Ze strzygami też?'),nl,
    write('- Też.'),nl,
    write('- A więc dobrze. Zostawię cię teraz z moimi doradcami, poinformują cię o tym, o czym Velerad nie był w stanie. Mnie wzywają inne sprawy'),nl,
    write('Król wychodzi, a wy siadacie do przedyskutowania sprawy.'), nl, 
    gen_options, !.

a :- 
    rozmowca(segelin),
    nie_wiem_o(strzyga_2),
    retract(nie_wiem_o(strzyga_2)),
    retract(powinienem_sprawdzic(strzyga_2)),
    assert(wiem_o(strzyga_2)),
    write('- Czy ataki na ludzi zdarzają sie tylko podczas pełni?'), nl,
    write('- Tak - odrzekł Segelin. - Jeżeli napada poza starym pałacem. W pałacu, niezaleznie od fazy 
ksieżyca, ludzie ginęli zawsze. Ale wychodzi tylko podczas pełni, a i to nie kazdej. '), nl,
    write('- Czy był chociaż jeden wypadek ataku za dnia?'), nl,
    write('- Nie. Za dnia nie. '), nl,
    ending(ab), !.

a :-
    rozmowca(velerad),
    write("Poczekaj, może jeszcze Velerad ci coś powie tutaj, niepilnowany przez dwór króla."), nl, !.

a :- 
    meeting,
    funnel.

b :-
    rozmowca(velerad),
    nie_wiem_o(strzyga),
    retract(nie_wiem_o(strzyga)),
    retract(powinienem_sprawdzic(strzyga)),
    assert(wiem_o(strzyga)),
    assert(powinienem_sprawdzic(czarodzieje_1)),
    write('- To królewskie orędzie, grododzierżco. Znacie szczegóły?'),nl,
    write('- Uparłeś się. Jak chcesz. Słuchaj - Velerad popił piwa, sciszył głos'),
    write(' - Nasz miłościwy Foltest jeszcze jako królewicz, za rządów starego Medella, pokazywał nam, co potrafi, a potrafił wiele. '),
    write('Nas wszystkich jednak zaskoczył, kiedy swojej własnej rodzonej siostrze Addzie zrobił dziecko. Wywołało to niemały '),
    write('kryzys polityczny, jako iż oboje wcześniej mogli zawrzeć śluby wzmacniające Temerię, jednak Adda była zruinowana, a Foltest, się '),
    write('okazało, świata za nią nie widział. W końcu Adda urodziła coś tak szpetnego, że jedna położna'),
    write('wyskoczyła oknem z wieży i zabiła się, a druga dostała pomieszania zmysłów i do dzisiaj jest kołowata. Podobno to była dziewczynka. '),
    write('Na szczęście długo nie pożyła. Adda zresztą też. I tutaj Foltest znów się wykazał, bo zamiast spalić bękarta, razem z jej matką pochował ją w pałacowej krypcie. '),nl,
    gen_options, !.

b :- 
    rozmowca(velerad),
    wiem_o(strzyga),
    retract(nie_wiem_o(czarodzieje_1)),
    retract(powinienem_sprawdzic(czarodzieje_1)),
    assert(wiem_o(czarodzieje_1)),
    
    write('- Należało wezwać kogoś z Wiedzących.'),nl,
    write('- Może i trzeba było. W każdym razie nie odczuwaliśmy potrzeby przez 7 lat, kiedy to pewnej pełni niemowlak '),
    write('wyszedł z sarkofagu i zaatakował pałac. Bestia podrosła w trumnie, i to nieźle, a i zęby wyrosły jej jak się patrzy. '),
    write('Szkoda, że nie widziałeś trupów. W każdym razie po tym Foltest zmienił siedzibę na nowy pałac, stary stoi zupełnie '),
    write('opuszczony, nie licząc strzygi, oraz ściągnął do nas całą gromadę czarodziejów - ile oni jazgotu narobili.'),
    write('Tyle pomysłów było, żeby spalić strzygę wraz z pałacem, ponadziewać ją osinowymi kołkami kiedy odpoczywała w dzień, '),
    write('ale był ten jeden błazen, co oświadczył Foltestowi, że to takie czary można odczynić spędzając noc w krypcie i zwrócić królowi córeczkę, '),
    write('a on uczepił się tego pomysłu i już nie było mowy o zabijaniu zębatej królewny.'), nl,
    gen_options, !.

b :- 
    rozmowca(segelin),
    nie_wiem_o(czarodzieje_2),
    retract(nie_wiem_o(czarodzieje_2)),
    retract(powinienem_sprawdzic(czarodzieje_2)),
    assert(wiem_o(czarodzieje_2)),
    write('- Czy wsród Wiedzacych byl ktos znany? Slawny?'),nl,
    write('- Byli tacy i wówczas, i pózniej. Nie pamietam imion... A wy, panie Ostrit?'),nl,
    write('- Nie pamietam - rzekl wielmoza. - Ale wiem, ze niektórzy cieszyli sie slawa i uznaniem. Mówilo
sie o tym duzo.'),
    write('- Czy byli zgodni co do tego, ze zaklecie mozna zdjac?'),nl,
    write('- Byli dalecy od zgody - usmiechnal sie Segelin. - W kazdym przedmiocie. Ale takie
stwierdzenie padlo. Mialo to byc proste, wrecz nie wymagajace zdolnosci magicznych, i jak
zrozumialem, wystarczylo, aby ktos spedzil noc, od zachodu slonca do trzecich kurów, w
podziemiu, przy sarkofagu. '),nl,
    ending(ab), !.



b :- rozmowca(velerad),
    write("Przebadaj inne wątki, aby mieć pewność, że nic cię nie ominie."),nl,
    gen_options, !.

b :- 
    meeting,
    funnel.

c :- 
    nie_wiem_o(wiedzmin_1),
    retract(nie_wiem_o(wiedzmin_1)),
    retract(powinienem_sprawdzic(wiedzmin_1)),
    assert(wiem_o(wiedzmin_1)),
    assert(powinienem_sprawdzic(wiedzmin_2)),
    write('- A wiedźmini? Próbowali?'),nl,
    write('- Było kilku, a jakże. Najczęściej, kiedy usłyszeli, że strzyge trzeba odczarować, a nie zabić,'),
    write('wzruszali ramionami i odjeżdzali. Dlatego tez znacznie wzrósł mój szacunek dla wiedzminów, Geralt. '),
    write('No a potem przyjechał jeden, młodszy był od ciebie, imienia nie pamiętam, o ile je w ogóle podał. Ten spróbował.'), nl,
    write('- No i?'),nl,
    write('- Zębata królewna rozwłóczyla jego flaki na sporej odległości. Z pół strzelenia z łuku.'),nl,
    write('- To wszyscy?'),nl,
    write('- Był jeszcze jeden.  - Velerad zamilkł, jakby jednak powiedział coś, czego nie powinien.'),nl,
    gen_options, !.

c :- 
    wiem_o(wiedzmin_1),
    retract(nie_wiem_o(wiedzmin_2)),
    retract(powinienem_sprawdzic(wiedzmin_2)),
    assert(wiem_o(wiedzmin_2)),
    assert(powinienem_sprawdzic(druga_nagroda)),
    write('- Jeszcze jeden wiedźmin?'),nl,
    write('-Eh.. Tak, był jeszcze jeden. Z poczatku, gdy mu Foltest zagrozil
szubienica, jeżeli zabije lub okaleczy strzyge, roześmiał sie tylko i zaczął sie pakować. No, ale
potem podjął się zadania. Widzisz, Geralt, jest tu w Wyzimie paru rozumnych ludzi, nawet na
wysokich stanowiskach, którym cała ta sprawa obrzydła. Ponoć przekonali wiedźmina, żeby załatwił sprawę bez czarów 
i zatłukł strzygę, a całość wytłumaczyłoby się jako wypadek przy pracy. Król odesłałby go z niczym, ale za to możni
panowie podzieliliby się kiesą. Ostatecznie nic takiego się nie stało, wiedźmin zwiał gdy zobaczył pewnej nocy 
naszą strzygę w akcji.'),nl, 
    gen_options, !.

c :- 
    wiem_o(wiedzmin_2),
    retract(nie_wiem_o(druga_nagroda)),
    retract(powinienem_sprawdzic(druga_nagroda)),
    assert(wiem_o(druga_nagroda)),
    write("- Rozumni ludzie zapewne mają jeszcze te kiesę przy sobie."),nl,
    write("- Ano pewno mają. Plotki mówią że to będzie jakieś tysiąc, choć takie plotki mają swój zwyczaj wyolbrzymiać. "), nl,
    write("- Mało. Zwłaszcza, jak na to, że król daje trzy tysiące."),nl,
    gen_options, !.

c :-
    rozmowca(segelin),
    assert(meeting),
    retract(powinienem_sprawdzic(mlynarz)),
    write('- Zawsze pożera ofiary?'),nl,
    write('- Niech cię, Geralt, zaraz wieczerza będzie. Tfu! Pożera, nadgryza, zostawia, róznie, zależnie od
humoru zapewne. Jednemu tylko głowe odgryzla, paru wybebeszyła, a paru ogryzła na czysto, do
goła, można by rzec. Taka jej mać!'),nl,
    write('- Uważaj, Velerad - syknął Ostrit. - O strzydze gadaj, co chcesz, ale Addy nie obrażaj przy mnie,
bo przy królu się nie odważasz!'),nl,
    write(' - Czy był ktoś, kogo zaatakowala, a przeżył? - pytasz, pozornie nie zwracając uwagi na
wybuch wielmoży. '),nl,
    write('- Tak, na samym początku, 6 lat temu. Rzuciła się na dwóch żołnierzy stojących na warcie przy krypcie. Jeden z nich
przeżył. Trudno będzie nam dzisiaj powiedzieć gdzie jest, tak dawno to było.'), nl,
    write('- No i później, dużo później, był jeszcze ten młynarz, którego napadła pod miastem. '),
    ending(c).

ending(c) :-
    powinienem_sprawdzic(_),
    write('Jeśli chcesz, może uda nam się załatwić tobie spotkanie z nim.'),
    gen_options, !.   

ending(ab) :-
    powinienem_sprawdzic(_),
    gen_options, !.

ending(_) :-
    ending.


ending :-
    nl, write("============================================================================="), nl,
    write('2 dni po rozmowie z Ostritem i Segelinem w końcu przyprowadzono młynarza do pokoju, gdzie zakwaterowano Wiedźmina.
Rozmowa z nim nic nie dała. Był przerażony, cały czas bełkotał i jąkał się. Więcej powiedziały mu jego blizny. 
Strzyga miała naprawdę szeroki rozstaw szczęk i ostre zęby i pazury. Kiedy młynarza wyprowadzono, do pokoju wszedł Foltest.'),nl,
    write('- Siadaj, wizyta nieoficjalna. - rzekł król na wejściu. - No, to jak wygląda sytuacja, mistrzu wiedźminie?'),nl,
    write('- Do pełni cztery dni. Wtedy będzie można odczynić klątwę, jeśli spędzi się noc w krypcie, a trzeci kur zaskoczy.. 
królewnę poza sarkofagiem. '),nl,
    write('- Strzygę, nazywajmy rzeczy po imieniu, królewną to ona będzie. Czyli sprawa wydaje się prosta.'),nl,
    write('- To nie jest proste. Noc trzeba przeżyć, a jeszcze mogą wystąpić inne komplikacje. Są przypadki... beznadziejne.'),nl,
    write('- Tak, rozumiem. Słysze takie rzeczy od niektórych - to beznadziejne, lepiej na wstępie bez ceregieli skończyć sprawę, 
królowi powiedzieć, że inaczej się nie dało. Król nie zapłaci, ale my zapłacimy. I tanio im to wyjdzie, bo król każe powiesić wiedźmina, 
więc nawet grosza nie weźmie. '), nl,
    write("- Król bezwarunkowo każe ściąć wiedźmina?"),nl,
    write("- Król nie wie. To jasne, że zabijesz ją, gdy się zrobi gorąco, czy mi się to podoba, czy nie. Bo inaczej ona ciebie zabije. Nie dopuszczę, jednak, aby zabito ją nie próbując uratować. Nie będę wiedział, co się tam wydarzy, ale 
wierzę ci. Jeśli mi obiecasz, że zrobisz wszystko, co w twojej mocy, żeby ją odczarować, puszczę cię wolno, jeżeli ona nie przeżyje. Obiecasz mi?"),nl,
    write('     Wybierz opcje:'),nl,
    write('     a. tak.'),nl,
    write('     b. skłam.'), nl.



funnel:-
    nl, write("============================================================================="), nl,
    write("Tu się wczytuje akt III"), nl.