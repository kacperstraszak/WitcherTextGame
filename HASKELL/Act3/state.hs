module Act3.State where

data GameState3 = GameState3
  { stage :: Int,
    gold3 :: Int,
    health3 :: Int,
    strigaHealth :: Int,
    playerDead :: Bool,
    strigaDead :: Bool
  }

initialState3 :: GameState3
initialState3 =
  GameState3
    { stage = 1,
      gold3 = 50,
      health3 = 100,
      strigaHealth = 1000,
      playerDead = False,
      strigaDead = False
    }
