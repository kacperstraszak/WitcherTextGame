module UI where

import GameState
import Commands (Command(..))

showHelp :: IO ()
showHelp = do
  putStrLn "Dostępne komendy:"
  putStrLn "----------------------------------------------------------"
  putStrLn "a            =       wybór opcji a"
  putStrLn "b            =       wybór opcji b"
  putStrLn "c            =       wybór opcji c"
  putStrLn "pomoc/p      =       wyświetl dostępne komendy"
  putStrLn "stan/st      =       Poznaj stan swojego zdrowia i złota"
  putStrLn "halt         =       zakończ grę"
  putStrLn "----------------------------------------------------------"

showStatus :: GameState -> IO ()
showStatus state = do
  putStrLn $ "Zdrowie: " ++ show (health state)
  putStrLn $ "Złoto: " ++ show (gold state) ++ " monet"