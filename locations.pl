describe_location :-
    location(Loc),
    (Loc == gate -> describe_gate;
     Loc == narakort -> describe_narakort;
     Loc == fox_inn -> describe_fox_inn;
     writeln('Błąd lokalizacji: nieznana lokalizacja')).

describe_gate :-
    writeln('Stoisz przed Bramą Powroźniczą. Przed tobą dwie karczmy:'),
    writeln('a) "Stary Narakort" - gwar, światła, ryzyko rozpoznania'),
    writeln('b) "Pod Lisem" - nora, gdzie nikt nie zadaje pytań... dopóki płacisz').

describe_narakort :-
    writeln('Hazardziści przy barze rzucają kośćmi. Jeden zauważa twoje medaliony:'),
    writeln('"Rivski, co nie? Masz ochotę postawić monetę?"'),
    writeln('a) Zagraj w kości (stawka: 1 moneta)'),
    writeln('b) Wyjdź do "Pod Lisem"').

describe_fox_inn :-
    has_beer(HasBeer),
    (HasBeer == true ->
        writeln('Trzymasz w ręku ciężki gliniany kufel. Ospowaty drągal wbija w ciebie wzrok.'),
        writeln('a) Rzuć kuflem w drągala'),
        writeln('b) Poproś o nocleg (20 monet)')
    ;
        writeln('Zatęchła izba. Karczmarz oskarża cię wzrokiem:'),
        writeln('a) "Piwo" (2 monety)'),
        writeln('b) "Nocleg" (20 monet)'),
        writeln('c) Wyjdź')
    ).