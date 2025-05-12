-- The Witcher (Act III) by Angelika Ostrowska
module Main where

import Act3.Actions
import Act3.State
import Commands (Command (..))
import System.IO (hFlush, stdout)

main :: IO ()
main = do
  putStrLn "ROZDZIAŁ III."
  putStrLn "-Minęło kilka godzin-"
  putStrLn "Wiedźmin gwałtownie odwrócił głowę. Jego słuch z łatwością wyłowił z ciszy szelest kroków na zarośniętym pokrzywami dziedzińcu."
  action initialState3
