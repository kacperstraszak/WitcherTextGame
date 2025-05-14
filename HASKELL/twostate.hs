module TwoState where
 
data TwoLocation = Stoje | Blizej | Dalej deriving (Eq, Show)

data Cmd = Instrukcje | Usiądź | Pokaż | Potwierdź | Zaprzecz | Przedstaw | Cierpliwość | Ekwipunek | Halt | InvalidTwo deriving (Eq, Show)
data InfoCommand = A | B | C | InfoHold | InvalidInfo deriving (Eq, Show)
data InfoOpcja = OpcjaKról | OpcjaStrzyga2 | OpcjaCzarodzieje2 | OpcjaStrzyga | OpcjaCzarodzieje1 | OpcjaDrugaNagroda | OpcjaMłynarz | OpcjaWiedźmin1 | OpcjaWiedźmin2 | NieVelerad deriving (Eq, Show)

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
    { a :: InfoOpcja
    , b :: InfoOpcja
    , c :: InfoOpcja
    , aWszystkie :: Bool
    , bWszystkie :: Bool
    , cWszystkie :: Bool
    } deriving (Show)

infoStart :: InfoState
infoStart = InfoState
    { a = OpcjaKról
    , b = OpcjaStrzyga
    , c = OpcjaWiedźmin1
    , aWszystkie = False
    , bWszystkie = False
    , cWszystkie = False
    } 

showOpcja :: InfoOpcja -> IO ()
showOpcja OpcjaKról =         putStrLn "     a. 'To król wydał to zlecenie. Więcej dowiem się od niego.'"
showOpcja OpcjaStrzyga2 =     putStrLn "     a. 'Czy strzyga zawsze poluje w nocy?'"
showOpcja OpcjaCzarodzieje2 = putStrLn "     b. 'Czy czarodzieje byli zgodni co do zdjęcia klątwy?'"
showOpcja OpcjaStrzyga =      putStrLn "     b. 'Szczegóły, Velerad.'"
showOpcja OpcjaCzarodzieje1 = putStrLn "     b. 'Nikt nie próbował wezwać jakiegoś czarodzieja?'"
showOpcja OpcjaDrugaNagroda = putStrLn "     c. 'Ktoś oferował pieniądze za zabicie strzygi wbrew woli króla?'"
showOpcja OpcjaMłynarz =      putStrLn "     c. 'Czy przeżył jakiś świadek ataku strzygi?'"
showOpcja OpcjaWiedźmin1 =    putStrLn "     c. 'Czy jacyś inni wiedźmini podejmowali się zlecenia?'"
showOpcja OpcjaWiedźmin2 =    putStrLn "     c. 'Co zrobił ten kolejny wiedźmin?'"
showOpcja NieVelerad =        putStrLn ""