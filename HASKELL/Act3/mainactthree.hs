-- The Witcher (Act III) by Angelika Ostrowska
module Act3.MainActThree where

import Act3.Actions
import Act3.State
import Commands (Command (..))
import System.IO (hFlush, stdout)

main_act_three :: IO ()
main_act_three = do
  putStrLn "ROZDZIAŁ III."
  putStrLn "-Minęło kilka godzin-"
  putStrLn "Wiedźmin gwałtownie odwrócił głowę. Jego słuch z łatwością wyłowił z ciszy szelest kroków na zarośniętym pokrzywami dziedzińcu."
  action initialState3
