module Locations where

import GameState
import Commands (Command(..))
import UI (showHelp, showStatus)
import Combat
import DiceGame
import Data.Time.Clock (getCurrentTime, diffUTCTime)
import System.Random (randomRIO)
import Control.Monad (replicateM, when)

describeLocation :: GameState -> IO ()
describeLocation state
  | inFight state = describeCombat state
  | inDiceGame state = describeDiceGame state
  | otherwise = case location state of
      Gate -> describeGate
      Narakort -> describeNarakort
      FoxInn -> describeFoxInn state

describeGate :: IO ()
describeGate = do
  putStrLn "Stoisz przed Bramą Powroźniczą, gdzie ostatnie promienie słońca barwią kamienie na kolor starego złota. Przed tobą dwie karczmy:"
  putStrLn "----------------------------------------------------------------------------"
  putStrLn "a) Idź do \"Starego Narakortu\", gdzie światła migocą przez zabrudzone szyby, a gwar pijackich rozmów miesza się z brzękiem kufli."
  putStrLn "b) Idź do \"Pod Lisem\", jest to nisko sklepiona, brudna budowla z wywieszką w kształcie rudego lisa, przed którą dwóch podejrzanych typów w cieniu wymienia szeptem jakieś informacje."

describeNarakort :: IO ()
describeNarakort = do
  putStrLn "Zza uchylonych drzwi Narakortu dobiega ochrypły śpiew: \"Oj, nie chciejcie wiedźmina w swym domu...\""
  putStrLn "Hazardziści przy barze rzucają kośćmi. Jeden zauważa twoje medaliony:"
  putStrLn "\"Rivski, co nie? Masz ochotę postawić monetę?\""
  putStrLn "----------------------------------------------------------------------------"
  putStrLn "a) Najpierw wytłumacz mi zasady gry."
  putStrLn "b) Zacznij grę (1 moneta)."
  putStrLn "c) Wyjdź."

describeFoxInn :: GameState -> IO ()
describeFoxInn state = do
  putStrLn "Z \"Pod Lisem\" wydobywa się mdły zapach zepsutego piwa i czegoś jeszcze... czego nie chcesz rozpoznawać. Karczmarz oskarża cię wzrokiem:"
  putStrLn $ "a) \"Piwo\" (2 monety)" ++ if hasBeer state then " - Masz już piwo" else ""
  putStrLn "b) \"Nocleg\" (20 monet) - wskazuje kciukiem na schody. Pokój pod dachem. Łóżko ma tylko pluskwy, ale za to ściany - świeże ślady krwi poprzedniego lokatora. \"Targować się nie będę.\""
  putStrLn "c) Wyjdź."

handleCommand :: GameState -> Command -> IO GameState
handleCommand state Help = do
  showHelp
  return state
handleCommand state Status = do
  showStatus state
  return state
handleCommand state Invalid = do
  putStrLn "Nieznana komenda. Wpisz 'pomoc.' aby zobaczyć dostępne komendy."
  return state
handleCommand state command
  | inFight state = handleCombat state command
  | inDiceGame state = handleDiceGame state command
  | otherwise = case location state of
      Gate -> handleGate state command
      Narakort -> handleNarakort state command
      FoxInn -> handleFoxInn state command

handleGate :: GameState -> Command -> IO GameState
handleGate state A = return state { location = Narakort }
handleGate state B = return state { location = FoxInn }
handleGate state _ = return state

handleNarakort :: GameState -> Command -> IO GameState
handleNarakort state A = do
  putStrLn "\"Hah, nowicjusz co?\" - szczerzy zęby hazardzista. \"Zasady są proste jak młot krasnoluda: \""
  putStrLn "1. Każdy rzuca trzema kośćmi (suma 3-18)"
  putStrLn "2. Najpierw stawiasz 1 monetę"
  putStrLn "3. Możesz pasować i stracić tę monetę jeśli myślisz, że przegrasz"
  putStrLn "4. Albo dokładać 1 monetę i rzucać ponownie trzema kośćmi"
  putStrLn "5. Jeśli twoja suma z wszystkich rzutów będzie większa, dostaniesz wszystkie położone monety\""
  putStrLn "\"No to jak, pogrywamy, czyś stchórzył jak redański żołdak przed bitwą?\""
  putStrLn "----------------------------------------------------------------------------"
  return state
handleNarakort state B
  | gold state >= 2 = startDiceGame state
  | otherwise = do
      putStrLn "Nie masz wystarczająco monet (potrzebujesz przynajmniej 2) aby zagrać!"
      return state
handleNarakort state C = return state { location = Gate }
handleNarakort state _ = return state

handleFoxInn :: GameState -> Command -> IO GameState
handleFoxInn state A
  | not (hasBeer state) = 
      if gold state >= 2 
        then return state { gold = gold state - 2, hasBeer = True }
        else do
          putStrLn "Nie stać cię na piwo! (potrzebne 2 monety)"
          return state
  | otherwise = do
      putStrLn "\"Dopiero ci nalałem, uspokój sie pijaczyno!\""
      return state
handleFoxInn state B
  | gold state >= 20 = handleLodging state
  | otherwise = do
      putStrLn "Nie stać cię na nocleg! (potrzebne 20 monety)"
      return state
handleFoxInn state C = return state { location = Gate }
handleFoxInn state _ = return state

handleLodging :: GameState -> IO GameState
handleLodging state = do
  let newState = state { gold = gold state - 20 }
  if hasBeer newState
    then do
      putStrLn "Gdy sięgasz po kufel, ospowaty drągal wstaje z ławy. \"Wiedźmińskie ścierwo! Za mojego brata!\""
      putStrLn "Masz 5 sekund na decyzję! Wpisz \"kufel\" aby rzucić kuflem w drągala:"
      start <- getCurrentTime
      input <- getLine
      end <- getCurrentTime
      let reactionTime = diffUTCTime end start
      if input == "kufel" && reactionTime <= 5
        then do
          putStrLn "Z błyskawiczną szybkością rozbijasz kufel na głowie drągala!"
          putStrLn "\"Ała, zaraza!\" - krzyczy, osuwając się na podłogę. Jego kumpel cofa się o krok."
          startCombat newState { hasBeer = False, threwMug = True } 1
        else do
          putStrLn "Nie zdążyłeś zareagować! Drągal i jego kumpel atakują!"
          startCombat newState 2
    else do
      putStrLn "Ospowaty drągal wstaje z ławy. \"Nie ma tu dla ciebie miejsca rivski hultaju!\""
      putStrLn "Jego kumpel również się podnosi. Będziesz musiał walczyć z obydwoma!"
      startCombat newState 2