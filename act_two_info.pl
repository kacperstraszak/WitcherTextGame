/* The Wither (Act II) by Julian Mossakowski */
/*
# :- set_prolog_flag(encoding, utf8), [act_two_info].
*/
:- unload_file(act_two).
:- set_prolog_flag(encoding, utf8).
:- dynamic rozmowca/1, powinienem_sprawdzic/1, spotkal/1.
:- dynamic nie_wiem_o/1, wiem_o/1.
:- retractall(rozmowca(_)),  retractall(nie_wiem_o(_)), retractall(powinienem_sprawdzic(_)).
:- retractall(niedawana(_)),  retractall(spotkal(_)).

:- [convos].

rozmowca(velerad).
nie_wiem_o(krol).
nie_wiem_o(strzyga).
nie_wiem_o(strzyga_2).
nie_wiem_o(wiedzmin_1).
nie_wiem_o(wiedzmin_2).
nie_wiem_o(mlynarz).
nie_wiem_o(czarodzieje_1).
nie_wiem_o(czarodzieje_2).
nie_wiem_o(druga_nagroda).
powinienem_sprawdzic(krol).
powinienem_sprawdzic(strzyga).
powinienem_sprawdzic(wiedzmin_1).


niedawana(strzyga_2).
niedawana(wiedzmin_2).
niedawana(mlynarz).
niedawana(czarodzieje_1).
niedawana(czarodzieje_2).
niedawana(druga_nagroda).

opis(krol) :-
    write('Król Foltest, władca Temerii. Nie będzie lepszego źródła informacji o zleceniu.'),nl, nl.

opis(strzyga) :-
    write('Strzyga - potwór polujący na ludzi w nocy. Trzeba ustalić skąd się wzięła.'),nl, nl.

opis(strzyga_2) :-
    write('Jedyne co wiemy, to że strzyga poluje w okolicy starego pałacu. Trzeba ustalić, czy klątwa, która ją stworzyła, jest silniejsza od tych ci znanych.'),nl, nl.

opis(wiedzmin_1) :-
    write('Żaden znany ci wiedźmin nie oparłby się zleceniu na taką sumę. Ktoś na pewno już musiał próbować.'),nl, nl.

opis(wiedzmin_2) :-
    write('Velerad napomniał coś o drugim wiedźminie. Może mu udało się coś więcej ustalić.'),nl, nl.

opis(mlynarz) :-
    write('Ktoś widział strzygę i przeżył. Może jego relacja coś ci da.'),nl, nl.

opis(druga_nagroda) :-
    write('Velerad wspomniał o drugiej nagrodzie. Może jednak nie warto się narażać z odczynianiem klątwy, jeśli i tak zapłacą Geraltowi za zabicie potwora.'),nl, nl.

opis(czarodzieje_1) :-
    write('Dziecko tak brzydkie, że położne oszalały.. Czy nikt nie skonsultował się jakiegoś czarodzieja?'),nl, nl.

opis(czarodzieje_2) :-
    write('Tylu wiedzących, a strzyga wciąż poluje. Czy to skonsultowani czarodzieje byli niższego sortu, czy klątwa faktycznie jest tak ciężka?'),nl, nl.


start :-
    nl, write("============================================================================="), nl,
    write('Piwo, zimne i pieniste, przyniosło Veleradowi trochę ulgi. Wszelki strach, który odczuwał '),
    write('wobec Geralta teraz zniknął, a piwo dodatkowo coraz bardziej rozwiązywało mu język.'),nl,
    write('- Ach Geralt, Geralt.. - mówił, pochylając się lekko nad stołem, bardziej ze smutku i zmęczenia, niż przez piwo uderzające mu do głowy. - '),
    write('Gdzież to ten świat zmierza? Gdzie się nie obrócisz, z całego królestwa nabiegają wszelakie historie o potworach, klątwach i choróbskach, co szkoda opisywać. '),
    write('No i jeszcze to do kompletu! - postukał w ogłoszenie, wciąż leżące na stole. - Strzyga! U nas w Wyzimie!'),nl, nl,
    write('     Teraz przyszła pora, abyś zebrał informacje o zleceniu. Każdy detal Geraltowi się przyda, więc upewnij się, że niczego '),
    write('nie przegapiłeś, zanim udasz się walczyć ze strzygą.'), nl,
    write('     Wybierz jedną z opcji:'), nl,
    write('     a. "To król daje zlecenie. Więcej dowiem się od niego."'), nl,
    write('     b. "Szczegóły, Velerad."'), nl,
    write('     c. "Czy jacyś inni wiedźmini podejmowali się zlecenia?"'), nl.


:- start.