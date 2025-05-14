module MainActTwo where

import TwoState
import TwoInfo
import System.IO (hFlush, stdout)
import WezPolecenie
import System.Exit (exitSuccess)

main_act_two :: IO ()
main_act_two = start_act_two 

start_act_two :: IO ()
start_act_two = do
    putStrLn "----------------------------------------------------------------------------------------------------. " 
    putStrLn "ROZDZIAŁ II. " 
    putStrLn "Strażnicy prowadzą cię przed Velerada, grododzierżcę Wyzimy. W karczmie straciłeś ostrożność. " 
    putStrLn "Tutaj nie możesz popełnić tego samego błędu. Velerad da ci tylko 3 szanse, zanim kompletnie wyprowadzisz go z równowagi. "  
    instrukcje
    putStrLn "Velerad, podrapał się w podbródek, zastanowił się. Nie usmiechało mu się pozostanie sam na sam z tobą."
    putStr "- Wyjdźcie - rozkazał strażnikom w końcu. Nie przeszukali cię dokładnie - zabrali całą broń, "
    putStr "owszem, ale wciąż masz swój wiedźmiński MEDALION, potwierdzający twoją tożsamość zawodowego łowcy potworów "
    putStrLn "oraz OGŁOSZENIE z rozstajów, które cię sprowadziło do tego miasta. Mogą być przydatne w tej rozmowie. "
    putStrLn "- A ty siadaj. Nie, nie tu. Tam dalej, jeśli wola."
    putStrLn "Twój wyglad i zachowanie w karczmie dawało mu powodów, żeby się ciebie bać. Lepiej robić, co każe."
    putStrLn "Możesz usiąść BLIŻEJ lub DALEJ od niego."
    loop act2start

loop :: TwoState -> IO ()
loop state
  | game_over state = do
    input <- getLine
    if input == "tak"
      then start_act_two
      else do
        putStr "KONIEC GRY"
        exitSuccess
  | otherwise = do
      cmd <- getTwoCommand
      putStrLn ""
      newState <- wezPolecenie state cmd
      case command cmd of
        Halt    -> runConvo
        _       -> loop newState


getTwoCommand :: IO TwoCommand
getTwoCommand = do
  putStr "> "
  hFlush stdout
  input <- getLine
  let ws = words input
  return $ case ws of
    [cmd] -> case cmd of
      "instrukcje"          -> TwoCommand Instrukcje ""
      "potwierdź"           -> TwoCommand Potwierdź ""
      "zaprzecz"            -> TwoCommand Zaprzecz ""
      "przedstaw_się"       -> TwoCommand Przedstaw ""
      "cierpliwość_velerada"-> TwoCommand Cierpliwość ""
      "halt"                -> TwoCommand Halt ""
      "ekwipunek"           -> TwoCommand Ekwipunek ""
      _                     -> TwoCommand InvalidTwo ""
    (cmd:arg:_) -> case cmd of
      "usiądź"              -> TwoCommand Usiądź arg
      "pokaż"               -> TwoCommand Pokaż arg
      _                     -> TwoCommand InvalidTwo ""
    _ -> TwoCommand InvalidTwo ""