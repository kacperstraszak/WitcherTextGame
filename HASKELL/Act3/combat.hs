module Act3.Combat where

import Act3.State
import System.Random (randomRIO)

-- TODO: sprawdzic czy wynik chanceAttack wywolane kolejne razy nie jest taki sam jak przy 1 wywolaniu

chanceJump :: GameState3 -> IO GameState3
chanceJump state = do
  roll <- randomRIO (1, 100) :: IO Int
  if roll <= 80
    then do
      putStrLn "Zwinny unik! Udaje ci się uniknąć ataku Strzygi."
      return state
    else do
      putStrLn "Nie udało się uniknąć..."
      playerDamage 5 state

chanceAttack :: GameState3 -> IO GameState3
chanceAttack state = do
  attackRoll <- randomRIO (1, 100) :: IO Int
  if attackRoll <= 60
    then do
      putStrLn "Zadajesz obrażenia."
      strigaDamage 10 state
    else do
      putStrLn "Atak nieudany..."
      return state

chanceAttack2 :: GameState3 -> IO GameState3
chanceAttack2 state = do
  attackRoll <- randomRIO (1, 100) :: IO Int
  if attackRoll <= 90
    then do
      putStrLn "Strzyga zaryczala potwornie, wypelniajac dworzyszcze dudniacym echem, przypadla do ziemi, zamarla i poczela wyc, glucho, zlowrogo, wsciekle. Wiedzmin usmiechnal sie zlosliwie. Pierwsza próba, tak jak liczyl, wypadla pomyslnie. Srebro bylo zabójcze dla strzygi, jak dla wiekszosci potworów powolanych do zycia przez czary. Istniala wiec szansa: bestia byla jak inne, a to moglo gwarantowac pomyslne odczarowanie, zas srebrny miecz, ostatecznosc, mógl gwarantowac mu zycie."
      strigaDamage 100 state
    else do
      putStrLn "Atak nieudany... Strzyga boi się srebra, więc pewnie jest szansa ją odczarować."
      return state

playerDamage :: Int -> GameState3 -> IO GameState3
playerDamage dmg state = do
  let hp = health3 state
      newHP = max 0 (hp - dmg)
      dead = newHP <= 0
  putStrLn $ "Tracisz " ++ show dmg ++ " zdrowia. Pozostało ci " ++ show newHP ++ " HP."
  return state {health3 = newHP, playerDead = dead}

strigaDamage :: Int -> GameState3 -> IO GameState3
strigaDamage dmg state = do
  let hp = strigaHealth state
      newHP = max 0 (hp - dmg)
      dead = newHP <= 0
  putStrLn $ "Zadajesz " ++ show dmg ++ " obrażeń. Strzydze pozostało " ++ show newHP ++ " HP."
  return state {strigaHealth = newHP, strigaDead = dead}
