module GameState where

data Location = Gate | Narakort | FoxInn deriving (Eq, Show)

data GameState = GameState
  { location :: Location
  , health :: Int
  , gold :: Int
  , hasBeer :: Bool
  , threwMug :: Bool
  , inDiceGame :: Bool
  , inFight :: Bool
  , currentPlayerSum :: Maybe Int
  , currentBankSum :: Maybe Int
  , heavyHealth :: Int
  , buddyHealth :: Int
  } deriving (Show)

initialState :: GameState
initialState = GameState
  { location = Gate
  , health = 50
  , gold = 22
  , hasBeer = False
  , threwMug = False
  , inDiceGame = False
  , inFight = False
  , currentPlayerSum = Nothing
  , currentBankSum = Nothing
  , heavyHealth = 0
  , buddyHealth = 0
  }