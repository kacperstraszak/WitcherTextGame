-- The Wither (Act I) by Kacper Straszak

module Main where

import GameState
import Commands (Command(..))
import UI (showHelp, showStatus)
import Locations
import Combat
import Endings
import DiceGame
import System.IO (hFlush, stdout)
import Control.Monad (when)
import System.Exit (exitSuccess)

main :: IO ()
main = gameLoop initialState

gameLoop :: GameState -> IO ()
gameLoop state = do
  describeLocation state
  command <- getCommand
  case command of
    Halt -> do
      putStrLn "Do zobaczenia!"
      exitSuccess
    _ -> do
      newState <- handleCommand state command
      when (health newState > 0) $ gameLoop newState

getCommand :: IO Command
getCommand = do
  putStr "> "
  hFlush stdout
  input <- getLine
  return $ case input of
    "a" -> A
    "b" -> B
    "c" -> C
    "pomoc" -> Help
    "p" -> Help
    "stan" -> Status
    "st" -> Status
    "halt" -> Halt
    "kufel" -> A
    _ -> Invalid