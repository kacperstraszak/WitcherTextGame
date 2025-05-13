module TwoState where
 
data TwoLocation = Stoje | Blizej | Dalej deriving (Eq, Show)

data Cmd = Instrukcje | Usiądź | Pokaż | Potwierdź | Zaprzecz | Przedstaw | Cierpliwość | Ekwipunek | Halt | InvalidTwo deriving (Eq, Show)
data InfoCommand = A | B | C | InvalidInfo deriving (Eq, Show)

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

data InfoState = InfoState
    { a :: String
    , b :: String
    , c :: String
    , aWszystkie :: Bool
    , bWszystkie :: Bool
    , cWszystkie :: Bool
    , canPalace :: Bool
    }

infoStart :: InfoState
infoStart = InfoState
    { a = opcjaKról
    , b = opcjaStrzyga
    , c = opcjaWiedzmin1
    , aWszystkie = False
    , bWszystkie = False
    , cWszystkie = False
    , canPalace = False
    }

opcjaKról =         "     a. 'To król wydał to zlecenie. Więcej dowiem się od niego.'"
opcjaStrzyga2 =     "     a. 'Czy strzyga zawsze poluje w nocy?'"
opcjaCzarodzieje2 = "     b. 'Czy czarodzieje byli zgodni co do zdjęcia klątwy?'"
opcjaStrzyga =      "     b. 'Szczegóły, Velerad.'"
opcjaCzarodzieje1 = "     b. 'Nikt nie próbował wezwać jakiegoś czarodzieja?'"
opcjaDrugaNagroda = "     c. 'Ktoś oferował pieniądze za zabicie strzygi wbrew woli króla?'"
opcjaMłynarz =      "     c. 'Czy przeżył jakiś świadek ataku strzygi?'"
opcjaWiedzmin1 =    "     c. 'Czy jacyś inni wiedźmini podejmowali się zlecenia?'"
opcjaWiedźmin2 =    "     c. 'Co zrobił ten kolejny wiedźmin?'"
nieVelerad =        ""