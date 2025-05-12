module Endings where

import GameState

badEnding :: IO GameState
badEnding = do
  putStrLn "Krew zalewa ci oczy. Ostatnie, co słyszysz, to rechot drągala..."
  putStrLn "KONIEC GRY"
  return initialState

goodEnding :: IO GameState
goodEnding = do
  putStrLn "\nKumpel jeszcze próbował wstać, wybełkotał coś przez zakrwawione zęby, ale ostrze ponownie przecisnęło się przez powietrze. I wtedy zamilkł."
  putStrLn "\nW karczmie zapanowała cisza. Tylko w kącie ktoś łkał cicho, ktoś inny wymiotował za beczką po kapuście."
  putStrLn "Karczmarz, blady jak płótno, osunął się na kolana. Nikt nie odważył się spojrzeć ci w oczy."
  putStrLn "\nWtedy drzwi zaskrzypiały. Do środka wpadli strażnicy. Na ich twarzach nie było już buty – tylko strach i napięcie."
  putStrLn "Na widok trupów sięgneli po broń, ale ty już stałeś w miejscu, z opuszczonym mieczem."
  putStrLn "\"Rzuć to, zbóju! Pójdziesz z nami!\" - Krzyknął strażnik - \"Leć po ludzi, Treska! Trzeba go unieruchomić.\" "
  putStrLn "\nWyciągasz lewą rękę i kreślisz w powietrzu szybki znak. Powietrze gęstnieje. Strażnicy cofają się instynktownie, jak psy przerażone burzą."
  putStrLn "Wtedy mówisz:"
  putStrLn "\"Nie trzeba. Sam pójdę.\""
  putStrLn "Głos twój brzmi jak szczęk stali."
  putStrLn "\nStrażnicy nie odpowiadają. Kiwają tylko głowami, jak dzieci. Wychodzą pierwsi, ty ruszasz za nimi, chowając miecz do pochwy."
  putStrLn "Za twoimi plecami – milczenie, krew i oczy, które już nigdy nie spojrzą na świat tak samo."
  putStrLn "\nKONIEC ROZDZIAŁU I."
  return initialState { location = Gate }