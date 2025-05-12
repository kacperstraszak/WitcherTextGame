module DiceGame where

import GameState
import Commands (Command(..))
import System.Random (randomRIO)
import Control.Monad (replicateM)
import Data.Maybe (fromMaybe)

describeDiceGame :: GameState -> IO ()
describeDiceGame state = do
  case (currentPlayerSum state, currentBankSum state) of
    (Just playerSum, Just bankSum) -> do
      putStrLn $ "Twoja suma: " ++ show playerSum
      putStrLn $ "Suma banku: " ++ show bankSum
      putStrLn "\"Co, niepewny swoich rzutów? Może jednak zostawisz kości prawdziwym graczom?\" - szczerzy zęby w szyderczym uśmiechu"
    _ -> putStrLn "Błąd gry: brak danych o rzutach!"
  putStrLn "----------------------------------------------------------------------------"
  putStrLn "a) Graj dalej (dodatkowa 1 moneta)."
  putStrLn "b) Pasuj (strać 1 monetę)."

startDiceGame :: GameState -> IO GameState
startDiceGame state = do
  first_roll_p <- randomRIO (1, 6)
  second_roll_p <- randomRIO (1, 6)
  third_roll_p <- randomRIO (1, 6)
  putStrLn $ "Twoje rzuty: " ++ show first_roll_p ++ " + " ++ show second_roll_p ++ " + " ++ show third_roll_p
  let playerSum = sum [first_roll_p, second_roll_p, third_roll_p]

  first_roll_b <- randomRIO (1, 6)
  second_roll_b <- randomRIO (1, 6)
  third_roll_b <- randomRIO (1, 6)
  putStrLn $ "Rzuty banku: " ++ show first_roll_b ++ " + " ++ show second_roll_b ++ " + " ++ show third_roll_b
  let bankSum = sum [first_roll_b, second_roll_b, third_roll_b]
  return $ state 
    { inDiceGame = True
    , currentPlayerSum = Just playerSum
    , currentBankSum = Just bankSum
    , gold = gold state - 1
    }

handleDiceGame :: GameState -> Command -> IO GameState
handleDiceGame state A = do
  first_roll_p <- randomRIO (1, 6)
  second_roll_p <- randomRIO (1, 6)
  third_roll_p <- randomRIO (1, 6)
  putStrLn $ "Twoje rzuty: " ++ show first_roll_p ++ " + " ++ show second_roll_p ++ " + " ++ show third_roll_p
  let playerSum2 = sum [first_roll_p, second_roll_p, third_roll_p]

  first_roll_b <- randomRIO (1, 6)
  second_roll_b <- randomRIO (1, 6)
  third_roll_b <- randomRIO (1, 6)
  putStrLn $ "Rzuty banku: " ++ show first_roll_b ++ " + " ++ show second_roll_b ++ " + " ++ show third_roll_b
  let bankSum2 = sum [first_roll_b, second_roll_b, third_roll_b]
  
  let playerSum = fromMaybe 0 (currentPlayerSum state)
      bankSum = fromMaybe 0 (currentBankSum state)
      finalPlayerSum = playerSum + playerSum2
      finalBankSum = bankSum + bankSum2
  
  putStrLn $ "Twój łączny wynik: " ++ show finalPlayerSum
  putStrLn $ "Lączny wynik banku: " ++ show finalBankSum
  
  if finalPlayerSum >= finalBankSum
    then do
      let newGold = gold state + 3
      putStrLn "\"Do diabła z Caingorn! Jakim cudem ciągle wygrywasz, wiedźminie?!\" - hazardzista spluwa pod stół, nie kryjąc irytacji."
      return $ state 
        { inDiceGame = False
        , currentPlayerSum = Nothing
        , currentBankSum = Nothing
        , gold = newGold
        }
    else do
      putStrLn "\"Hah! Może czas wrócić do zabijania potworów, co? Kości to nie twoja specjalność!\" - prycha, rozkładając ręce."
      return $ state 
        { inDiceGame = False
        , currentPlayerSum = Nothing
        , currentBankSum = Nothing
        , gold = gold state - 1
        }

handleDiceGame state B = do
  putStrLn "Pasujesz. Tracisz swoją monetę."
  return $ state 
    { inDiceGame = False
    , currentPlayerSum = Nothing
    , currentBankSum = Nothing
    , gold = gold state - 1
    }

handleDiceGame state _ = return state
