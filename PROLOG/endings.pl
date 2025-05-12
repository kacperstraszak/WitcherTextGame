/* The Wither (Act I) by Kacper Straszak */

bad_ending :-
    writeln('Krew zalewa ci oczy. Ostatnie, co słyszysz, to rechot drągala...'),
    writeln('KONIEC GRY'),
    halt.

good_ending :-
    nl,
    writeln('Kumpel jeszcze próbował wstać, wybełkotał coś przez zakrwawione zęby, ale ostrze ponownie przecisnęło się przez powietrze. I wtedy zamilkł.'),
    nl,
    writeln('W karczmie zapanowała cisza. Tylko w kącie ktoś łkał cicho, ktoś inny wymiotował za beczką po kapuście.'),
    writeln('Karczmarz, blady jak płótno, osunął się na kolana. Nikt nie odważył się spojrzeć ci w oczy.'),
    nl,
    writeln('Wtedy drzwi zaskrzypiały. Do środka wpadli strażnicy. Na ich twarzach nie było już buty – tylko strach i napięcie.'),
    writeln('Na widok trupów sięgneli po broń, ale ty już stałeś w miejscu, z opuszczonym mieczem.'),
    writeln('"Rzuć to, zbóju! Pójdziesz z nami!" - Krzyknął strażnik - "Leć po ludzi, Treska! Trzeba go unieruchomić." '),
    nl,
    writeln('Wyciągasz lewą rękę i kreślisz w powietrzu szybki znak. Powietrze gęstnieje. Strażnicy cofają się instynktownie, jak psy przerażone burzą.'),
    writeln('Wtedy mówisz:'),
    writeln('"Nie trzeba. Sam pójdę."'),
    writeln('Głos twój brzmi jak szczęk stali.'),
    nl,
    writeln('Strażnicy nie odpowiadają. Kiwają tylko głowami, jak dzieci. Wychodzą pierwsi, ty ruszasz za nimi, chowając miecz do pochwy.'),
    writeln('Za twoimi plecami – milczenie, krew i oczy, które już nigdy nie spojrzą na świat tak samo.'),
    nl,
    writeln('KONIEC ROZDZIAŁU I.'),
    [act_two].
