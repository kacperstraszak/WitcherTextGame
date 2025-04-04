describe_location :-
    location(Loc),
    (Loc == gate -> describe_gate;
     Loc == narakort -> describe_narakort;
     Loc == fox_inn -> describe_fox_inn;
     writeln('Błąd lokalizacji: nieznana lokalizacja')).

describe_gate :-
    writeln('Stoisz przed Bramą Powroźniczą. Przed tobą dwie karczmy:'),
    writeln('----------------------------------------------------------------------------'),
    writeln('a) "Stary Narakort" - gwar, światła, dużo większe ryzyko rozpoznania'),
    writeln('b) "Pod Lisem" - nora, gdzie nikt nie zadaje pytań... dopóki płacisz').

describe_narakort :-
    writeln('Hazardziści przy barze rzucają kośćmi. Jeden zauważa twoje medaliony:'),
    writeln('"Rivski, co nie? Masz ochotę postawić monetę?"'),
    writeln('----------------------------------------------------------------------------'),
    writeln('a) Najpierw wytłumacz mi zasady gry.'),
    writeln('b) Zacznij grę (1 moneta).'),
    writeln('c) Wyjdź.').

describe_fox_inn :-
        writeln('Zatęchła izba. Karczmarz oskarża cię wzrokiem:'),
        writeln('a) "Piwo" (2 monety).'),
        writeln('b) "Nocleg" (20 monet).'),
        writeln('c) Wyjdź.').