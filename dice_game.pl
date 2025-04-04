:- dynamic current_player_sum/1, current_bank_sum/1.

start_dice_game :-
    deduct_coin(1),
    assert(in_dice_game(true)), 
    play_round.

play_round :-
    random(1, 7, D1), random(1, 7, D2), random(1, 7, D3),
    PlayerSum is D1 + D2 + D3,
    random(1, 5, B1), random(1, 5, B2), random(1, 5, B3), % Zmodyfikowane żeby łatwiej grać
    BankSum is B1 + B2 + B3,
    format('Twój rzut: ~w + ~w + ~w = ~w~n', [D1, D2, D3, PlayerSum]),
    format('Rzut banku:  ~w + ~w + ~w = ~w~n', [B1, B2, B3, BankSum]),
    retractall(current_player_sum(_)),
    retractall(current_bank_sum(_)),
    assert(current_player_sum(PlayerSum)),
    assert(current_bank_sum(BankSum)),
    writeln('"Co, niepewny swoich rzutów? Może jednak zostawisz kości prawdziwym graczom?" - szczerzy zęby w szyderczym uśmiechu'),
    writeln('----------------------------------------------------------------------------'),
    writeln('a) Graj dalej (dodatkowa 1 moneta).'),
    writeln('b) Pasuj (strać 1 monetę).').

play_second_round :-
    % Najpierw sprawdź czy wartości istnieją
    (current_bank_sum(BankSum), current_player_sum(PlayerSum) ->
        deduct_coin(1),
        random(1, 5, B4), random(1, 5, B5), random(1, 5, B6), % Zmodyfikowane żeby łatwiej grać
        random(1, 7, D4), random(1, 7, D5), random(1, 7, D6),
        
        FinalBankSum is BankSum + B4 + B5 + B6,
        FinalPlayerSum is PlayerSum + D4 + D5 + D6,
        
        % Aktualizuj sumy
        retract(current_bank_sum(_)),
        retract(current_player_sum(_)),
        assert(current_bank_sum(FinalBankSum)),
        assert(current_player_sum(FinalPlayerSum)),
        
        % Wyświetl wyniki
        format('Twój drugi rzut: ~w + ~w + ~w~n', [D4, D5, D6]),
        format('Łącznie: ~w~n', [FinalPlayerSum]),
        format('Rzut banku:  ~w + ~w + ~w~n', [B4, B5, B6]),
        format('Łącznie: ~w~n', [FinalBankSum]),
        
        % Sprawdź wynik
        (FinalPlayerSum >= FinalBankSum ->
            award_win(5),
            writeln('"Do diabła z Caingorn! Jakim cudem ciągle wygrywasz, wiedźminie?!" - hazardzista spluwa pod stół, nie kryjąc irytacji.')
        ;
            writeln('"Hah! Może czas wrócić do zabijania potworów, co? Kości to nie twoja specjalność!" - prycha, rozkładając ręce.')
        ),
        writeln('----------------------------------------------------------------------------'),
        
        % Zakończ rundę
        retract(in_dice_game(_))
    ;
        writeln('Błąd gry: brak danych o poprzednich rzutach!'),
        retract(in_dice_game(_))
    ).


award_win(Amount) :-
    gold(G),
    NewG is G + Amount,
    retract(gold(_)),
    assert(gold(NewG)),
    format('Wygrałeś! Teraz masz: ~w~n', [NewG]).