/* The Wither (Act I) by Kacper Straszak */

describe_location :-
    location(Loc),
    (Loc == gate -> describe_gate;
     Loc == narakort -> describe_narakort;
     Loc == fox_inn -> describe_fox_inn;
     writeln('Błąd lokalizacji: nieznana lokalizacja')).

describe_gate :-
    writeln('Stoisz przed Bramą Powroźniczą, gdzie ostatnie promienie słońca barwią kamienie na kolor starego złota. Przed tobą dwie karczmy:'),
    writeln('----------------------------------------------------------------------------'),
    writeln('a) Idź do "Starego Narakortu", gdzie światła migocą przez zabrudzone szyby, a gwar pijackich rozmów miesza się z brzękiem kufli.'),
    writeln('b) Idź do "Pod Lisem", jest to nisko sklepiona, brudna budowla z wywieszką w kształcie rudego lisa, przed którą dwóch podejrzanych typów w cieniu wymienia szeptem jakieś informacje.').

describe_narakort :-
    writeln('Zza uchylonych drzwi Narakortu dobiega ochrypły śpiew: "Oj, nie chciejcie wiedźmina w swym domu..."'),
    writeln('Hazardziści przy barze rzucają kośćmi. Jeden zauważa twoje medaliony:'),
    writeln('"Rivski, co nie? Masz ochotę postawić monetę?"'),
    writeln('----------------------------------------------------------------------------'),
    writeln('a) Najpierw wytłumacz mi zasady gry.'),
    writeln('b) Zacznij grę (1 moneta).'),
    writeln('c) Wyjdź.').

describe_fox_inn :-
        writeln('Z "Pod Lisem" wydobywa się mdły zapach zepsutego piwa i czegoś jeszcze... czego nie chcesz rozpoznawać. Karczmarz oskarża cię wzrokiem:'),
        writeln('a) "Piwo" (2 monety) - w półmroku lokalu karczmarz przeciera brudne gliniane kufle rękawem.'),
        writeln('b) "Nocleg" (20 monet) - wskazuje kciukiem na schody. Pokój pod dachem. Łóżko ma tylko pluskwy, ale za to ściany - świeże ślady krwi poprzedniego lokatora. "Targować się nie będę."'),
        writeln('c) Wyjdź.').