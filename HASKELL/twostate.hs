module TwoState where
 
data TwoLocation = Stoje | Blizej | Dalej deriving (Eq, Show)

data Cmd = Instrukcje | Usiądź | Pokaż | Potwierdź | Zaprzecz | Przedstaw | Cierpliwość | Ekwipunek | Halt | Invalid deriving (Eq, Show)

data TwoCommand = TwoCommand
    { command :: Cmd
    , parameter :: String
    } deriving (Show)

data TwoState = TwoState
    { etap :: Int
    , cierpliwosc :: Int
    , medalion :: Bool
    , ja :: TwoLocation
    , ogloszenie :: Bool
    , przedstawiles :: Bool
    , game_over :: Bool
    } deriving (Show)

act2start :: TwoState
act2start = TwoState
    { etap = 1
    , cierpliwosc = 3
    , medalion = True
    , ja = Stoje
    , ogloszenie = True
    , przedstawiles = False
    , game_over = False
    }