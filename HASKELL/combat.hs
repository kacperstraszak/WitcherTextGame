module Combat where

import GameState
import Commands (Command(..))
import System.Random (randomRIO)
import Control.Monad (when)
import Endings

describeCombat :: GameState -> IO ()
describeCombat state = do
  putStrLn "\n--- Walka ---"
  putStrLn $ "Twoje zdrowie: " ++ show (health state)
  when (heavyHealth state > 0) $ putStrLn $ "Drągal: " ++ show (heavyHealth state) ++ "/30 HP"
  when (buddyHealth state > 0) $ putStrLn $ "Kumpel: " ++ show (buddyHealth state) ++ "/20 HP"
  putStrLn "a) Szybki atak (100% trafienia, 8-12 obrażeń)"
  putStrLn "b) Mocny cios (75% trafienia, 15-25 obrażeń)"
  putStrLn "c) Unik (80% szans na uniknięcie ataku przeciwnika)"

startCombat :: GameState -> Int -> IO GameState
startCombat state enemiesCount = return state 
  { inFight = True
  , heavyHealth = if enemiesCount >= 2 then 30 else 0
  , buddyHealth = if enemiesCount >= 1 then 20 else 0
  }

handleCombat :: GameState -> Command -> IO GameState
handleCombat state A = do
  damage <- randomRIO (8, 12) :: IO Int
  putStrLn $ "Szybki atak! Zadajesz " ++ show damage ++ " obrażeń!"
  newState <- applyDamageToEnemies state damage
  checkVictory newState

handleCombat state B = do
  chance <- randomRIO (1, 100) :: IO Int
  if chance <= 75
    then do
      damage <- randomRIO (15, 25) :: IO Int
      putStrLn $ "Mocny cios trafia celnie! Zadajesz " ++ show damage ++ " obrażeń!"
      newState <- applyDamageToEnemies state damage
      checkVictory newState
    else do
      putStrLn "Mocny cios chybił!"
      enemyTurn state

handleCombat state C = do
  chance <- randomRIO (1, 100) :: IO Int
  if chance <= 80
    then do
      putStrLn "Zręcznie unikasz ataku przeciwnika!"
      return state
    else do
      putStrLn $ "Nie udało się uniknąć!"
      enemyTurn state

handleCombat state _ = return state

applyDamageToEnemies :: GameState -> Int -> IO GameState
applyDamageToEnemies state damage
  | heavyHealth state > 0 && buddyHealth state > 0 = do
      target <- randomRIO (0, 1) :: IO Int
      if target == 0
        then do
          let newHealth = heavyHealth state - damage
          if newHealth <= 0
            then do
              putStrLn "Drągal pada z hukiem na podłogę!"
              return state { heavyHealth = 0 }
            else do
              putStrLn $ "Drągal ma jeszcze " ++ show newHealth ++ " zdrowia."
              return state { heavyHealth = newHealth }
        else do
          let newHealth = buddyHealth state - damage
          if newHealth <= 0
            then do
              putStrLn "\"Matko...\" - kumpel osuwa się na kolana i pada."
              return state { buddyHealth = 0 }
            else do
              putStrLn $ "Kumpel ma jeszcze " ++ show newHealth ++ " zdrowia."
              return state { buddyHealth = newHealth }
  | heavyHealth state > 0 = do
      let newHealth = heavyHealth state - damage
      if newHealth <= 0
        then do
          putStrLn "Drągal pada z hukiem na podłogę!"
          return state { heavyHealth = 0 }
        else do
          putStrLn $ "Drągal ma jeszcze " ++ show newHealth ++ " zdrowia."
          return state { heavyHealth = newHealth }
  | buddyHealth state > 0 = do
      let newHealth = buddyHealth state - damage
      if newHealth <= 0
        then do
          putStrLn "\"Matko...\" - kumpel osuwa się na kolana i pada."
          return state { buddyHealth = 0 }
        else do
          putStrLn $ "Kumpel ma jeszcze " ++ show newHealth ++ " zdrowia."
          return state { buddyHealth = newHealth }
  | otherwise = return state

enemyTurn :: GameState -> IO GameState
enemyTurn state
  | heavyHealth state > 0 && buddyHealth state > 0 = do
      damage <- randomRIO (5, 15) :: IO Int
      let totalDamage = round (fromIntegral damage * 1.75)
      putStrLn $ "Drągal i kumpel atakują razem, zadając " ++ show totalDamage ++ " obrażeń!"
      let newHealth = health state - totalDamage
      if newHealth <= 0
        then badEnding
        else return state { health = newHealth }
  | heavyHealth state > 0 = do
      damage <- randomRIO (5, 15) :: IO Int
      putStrLn $ "Drągal atakuje, zadając " ++ show damage ++ " obrażeń!"
      let newHealth = health state - damage
      if newHealth <= 0
        then badEnding
        else return state { health = newHealth }
  | buddyHealth state > 0 = do
      damage <- randomRIO (3, 10) :: IO Int
      let reducedDamage = round (fromIntegral damage * 0.75)
      putStrLn $ "Kumpel atakuje, zadając " ++ show reducedDamage ++ " obrażeń!"
      let newHealth = health state - reducedDamage
      if newHealth <= 0
        then badEnding
        else return state { health = newHealth }
  | otherwise = checkVictory state

checkVictory :: GameState -> IO GameState
checkVictory state
  | heavyHealth state <= 0 && buddyHealth state <= 0 = goodEnding
  | otherwise = do
    enemyTurn state
    return state