show_options(main_gate) :-
    writeln('a) "Stary Narakort" - głośna, dobrze oświetlona'),
    writeln('b) "Pod Lisem" - mniejsza, podejrzana'),
    writeln('c) Rozbić obóz za miastem').

show_options(old_narakort) :-
    writeln('a) Zamówić piwo'),
    writeln('b) Zapytać o nocleg'),
    writeln('c) Wyjść').

show_options(fox_inn) :-
    writeln('a) Zamówić piwo'),
    writeln('b) Przekupić karczmarza'),
    writeln('c) Zastraszyć obecnych').

location_description(main_gate) :-
    writeln('Stoisz przed Bramą Powroźniczą. Widzisz dwie karczmy:').

location_description(old_narakort) :-
    writeln('W "Starym Narakorcie" jest gwarno i tłoczno.').

location_description(fox_inn) :-
    writeln('W karczmie "Pod Lisem" jest ciemno i pusto.').