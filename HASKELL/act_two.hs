module Main where

import TwoState
import System.IO (hFlush, stdout)

main :: IO ()
main = start_act_two 

wezPolecenie :: TwoState -> TwoCommand -> IO TwoState
wezPolecenie state (TwoCommand Invalid _) = do
    putStrLn "Złe polecenie - spróbuj polecenie 'instrukcje', żeby zobaczyć dostępne polecenia"
    return state
wezPolecenie state (TwoCommand Instrukcje _) = do
    instrukcje
    return state
wezPolecenie state (TwoCommand Usiądź arg) = do
    case arg of
        "bliżej" -> do
            case ja state of
                Blizej -> do
                    putStrLn "Już tutaj siedzisz. Przestań się wiercić i odpowiedz Veleradowi."
                    _ <- loop_dialog (etap state)
                    return state
                Dalej -> do
                    putStrLn "Velerad patrzy na Geralta zdumiony, kiedy wstaje i bez słowa zmienia krzesła. Nie spodobało mu się, że przysiadł się bliżej"
                    if cierpliwosc state == 1
                        then do 
                            gameOver
                            let newState = state {game_over = True}
                            return newState
                        else do
                            let newState = state {ja = Blizej, cierpliwosc = cierpliwosc state - 1}
                            _ <- loop_dialog 1
                            return newState
                Stoje -> do
                    if etap state == 1
                        then do
                            putStrLn "Velerad skrzywił się, ale nic nie powiedział. Podniósł tylko ciężki buzdygan leżący na stole."
                            if cierpliwosc state == 1
                                then do 
                                    gameOver
                                    let newState = state {game_over = True}
                                    return newState
                                else do
                                    let newState = state {etap = 2, ja = Blizej, cierpliwosc = cierpliwosc state - 1}
                                    _ <- dialog 2 newState
                                    return newState
                        else do
                            putStrLn "Decydujesz się jednak usiąść. Zapomniałeś, jednak, które miejsce wskazał ci Velerad."
                            if cierpliwosc state == 1
                                then do 
                                    gameOver
                                    let newState = state {game_over = True}
                                    return newState
                                else do
                                    putStrLn "Kiedy tylko spocząłeś i wziąłeś oddech, Velerad znów cię pyta:"
                                    let newState = state {ja = Blizej, cierpliwosc = cierpliwosc state - 1}
                                    _ <- loop_dialog (etap newState)
                                    return newState
        "dalej" -> do
            case ja state of
                Dalej -> do
                    putStrLn "Już tutaj siedzisz. Przestań się wiercić i odpowiedz Veleradowi."
                    _ <- loop_dialog (etap state)
                    return state
                Blizej -> do
                    putStrLn "Velerad patrzy na Geralta zdumiony, kiedy wstaje i bez słowa zmienia krzesła."
                    let newState = state {ja = Dalej}
                    _ <- loop_dialog (etap state)
                    return newState
                Stoje -> do
                    if etap state == 1
                        then do
                            putStrLn "- Słucham - rzekł Velerad, bawiąc się ciężkim buzdyganem leżącym na stole."
                            let newState = state {etap = 2, ja = Dalej}
                            _ <- dialog 2 newState
                            return newState
                        else do
                            putStrLn "Decydujesz się jednak usiąść. Kiedy tylko spocząłeś i wziąłeś oddech, Velerad znów cię pyta:"
                            _ <- loop_dialog (etap state)
                            let newState = state {ja = Dalej}
                            return newState
        _ -> do
            putStrLn "Możesz usiąść tylko BLIŻEJ lub DALEJ"
            return state
wezPolecenie state (TwoCommand Przedstaw _) = do
    if przedstawiles state
        then do 
            putStrLn "Velerad juz to słyszał. Powiedziałbym mu coś, co chce usłyszeć."
            return state
        else do
            case etap state of
                4 -> do
                    putStrLn "- Nazywam się Geralt."
                    putStrLn "- Z Rivii, jak wnoszę z wymowy?"
                    putStrLn "- Z Rivii. "
                    putStrLn "Velerad westchnął."
                    let newState = state {przedstawiles = True}
                    return newState
                5 -> do
                    putStrLn "- Nazywam się Geralt."
                    putStrLn "- Możę i być Geralt. Z Rivii, jak wnoszę z wymowy?"
                    putStrLn "- Z Rivii. "
                    let newState = state {przedstawiles = True, etap = 6}
                    _ <- dialog 6 newState
                    return newState
                1 -> do
                    putStrLn "- Nazywam się Geralt."
                    putStrLn "Velerad nie chciał tego teraz slyszeć. Na jego twarzy zaczęła malować się złość."
                    if cierpliwosc state == 1
                        then do 
                            gameOver
                            let newState = state {game_over = True}
                            return newState
                        else do
                            putStrLn "- Z Rivii, jak wnoszę z wymowy?"
                            putStrLn "- Z Rivii. "
                            putStrLn "- Może i byc Geralt, a teraz słuchaj. - Powiedział Velerad. "
                            let newState = state {przedstawiles = True, cierpliwosc = cierpliwosc state - 1, etap = 2}
                            _ <- dialog 2 newState
                            return newState
                _ -> do
                    putStrLn "- Nazywam się Geralt."
                    putStrLn "- Z Rivii, jak wnoszę z wymowy? - Velerad zdenerwował się lekko."
                    if cierpliwosc state == 1
                        then do 
                            gameOver
                            let newState = state {game_over = True}
                            return newState
                        else do
                            putStrLn "- Z Rivii. "
                            putStrLn "- Może i byc Geralt, ale nie o to pytam. "
                            let newState = state {przedstawiles = True, cierpliwosc = cierpliwosc state - 1}
                            _ <- loop_dialog (etap newState)
                            return newState
wezPolecenie state (TwoCommand Pokaż obiekt) = do
    case obiekt of
        "medalion" -> do
            if medalion state
                then do
                    case etap state of
                        1 -> do
                            putStr "Geralt rozpinasz kubrak, wydobywając spod niego okrągły medalion na srebrnym łancuszku. "
                            putStrLn "Na medalionie wyobrażony jest łeb wilka z wyszczerzonymi kłami. "
                            putStrLn "- Rozumiem, ze mam być pod wrażeniem. - Powiedział Velerad, niezbyt zachwycony. "
                            if cierpliwosc state == 1
                                then do 
                                    gameOver
                                    let newState = state {game_over = True}
                                    return newState
                                else do
                                    let newState = state {etap = 2, cierpliwosc = cierpliwosc state - 1, medalion = False}
                                    _ <- dialog 2 newState
                                    return newState
                        2 -> do
                            putStr "Geralt rozpina kubrak, wydobywając spod niego okrągły medalion na srebrnym łancuszku. "
                            putStrLn "Na medalionie wyobrażony jest łeb wilka z wyszczerzonymi kłami. "
                            putStrLn "- Ach, a więc to tak - powiedział Velerad coraz bardziej wzburzony. "
                            if cierpliwosc state == 1
                                then do 
                                    gameOver
                                    let newState = state {game_over = True}
                                    return newState
                                else do
                                    putStr "- Łowca potworów nam się znalazł. Chcesz mi może powiedzieć, że ci trzej wilkolakami byli, co? "
                                    putStrLn "Czy może jest jakieś inne wyjaśnienie dla wiedźmina, żeby mordować bywalców karczm miejskich?"
                                    let newState = state {cierpliwosc = cierpliwosc state - 1, medalion = False}
                                    _ <- loop_dialog 2
                                    return newState
                        3 -> do
                            putStr "Sięgasz w rozcięcie kawtana, wygrzebujesz spod niego okrągły medalion na srebrnym łancuszku. "
                            putStrLn "Na medalionie wyobrażony jest łeb wilka z wyszczerzonymi kłami."
                            putStrLn "- Nie wiem jak to ma sie do tego, o co cie pytam, ale niech bedzie, że rozumiesz."
                            if przedstawiles state
                                then do
                                    let newState = state {medalion = False, etap = 6}
                                    _ <- dialog 6 newState
                                    return newState
                                else do
                                    let newState = state {medalion = False, etap = 5}
                                    _ <- dialog 5 newState
                                    return newState
                        4 -> do
                            putStr "Znów sięgasz w rozcięcie kaftana, wygrzebujesz okrągły medalion na srebrnym łancuszku. "
                            putStrLn "Na medalionie wyobrażony jest łeb wilka z wyszczerzonymi kłami."
                            if przedstawiles state
                                then do
                                    let newState = state {medalion = False, etap = 6}
                                    _ <- dialog 6 newState
                                    return newState
                                else do
                                    let newState = state {medalion = False, etap = 5}
                                    _ <- dialog 5 newState
                                    return newState
                        _ -> return state
                else do 
                    putStrLn "Velerad juz wie, kim jest Geralt. Może warto spróbować czegoś innego."
                    return state
        "ogłoszenie" -> do
            if ogloszenie state
                then do 
                    case etap state of
                        1 -> do
                            putStr "Spokojnym krokiem Geralt podchodzi do Velerada, chcac wreczyc mu znalezione ogłoszenie. "
                            putStr "To jak się poruszasz daje Veleradowi poczucie, że nie skrzywdzisz go, jednak "
                            putStrLn "zaciska mocniej dłoń na buzdyganie. "
                            if cierpliwosc state == 1
                                then do 
                                    gameOver
                                    let newState = state {game_over = True}
                                    return newState
                                else do
                                    let newState = state {cierpliwosc = cierpliwosc state - 1, etap = 3, ogloszenie = False}
                                    _ <- dialog 3 newState
                                    return newState
                        2 -> do
                            let newState = state {etap = 3, ogloszenie = False}
                            _ <- dialog 3 newState
                            return newState
                        _ -> return state
                else do 
                    putStrLn "Zmięte ogłoszenie wciąż leży na stole. Chyba nic więcej nie można dodać."
                    return state
        _ -> do 
            putStrLn "Nie masz takiego przedmiotu. Spróbuj polecenie 'ekwipunek', aby zobaczyć dostępne przedmioty."
            return state
wezPolecenie state (TwoCommand Potwierdź _) = do
    case etap state of
        1 -> do
            putStrLn "Po długim spacerze ze strazą do tego pokoju warto odpocząć. Wybierz gdzie chcesz usiąść."
            return state
        2 -> do
            _ <- loop_dialog 2
            return state
        3 -> do
            putStrLn "Kiwa głową na znak, że zrozumiał. Velerad sapnął gniewnie."
            if medalion state
                then do 
                    let newState = state {etap = 4}
                    _ <- dialog 4 newState
                    return newState
                else do
                    if przedstawiles state 
                        then do
                            let newState = state {etap = 6}
                            _ <- dialog 6 newState
                            return newState
                        else do
                            let newState = state {etap = 5}
                            _ <- dialog 5 newState
                            return newState
        4 -> do
            putStrLn "- Mam - odpowiada krótko."
            if cierpliwosc state == 1
                then do 
                    gameOver
                    let newState = state {game_over = True}
                    return newState
                else do
                    let newState = state {cierpliwosc = cierpliwosc state - 1}
                    _ <- loop_dialog 4
                    return newState
        5 -> do
            putStrLn "- Mam - odpowiada krótko."
            if cierpliwosc state == 1
                then do 
                    gameOver
                    let newState = state {game_over = True}
                    return newState
                else do
                    let newState = state {cierpliwosc = cierpliwosc state - 1}
                    _ <- loop_dialog 5
                    return newState
        _ -> do
            putStrLn "- Pewnie"
            let newState = state {game_over = True}
            _ <- dialog 7 newState
            return newState
wezPolecenie state (TwoCommand Zaprzecz _) = do
    case etap state of
        1 -> do
           putStrLn " Wiedźmin nie siada. "
           putStr "- Dobrze, więc. Nie chcesz usiąść, możesz tam stać. Nie ruszaj się tylko. - Powiedział Velerad, "
           putStr "kładąc rękę na buzdyganie, bedąc gotowym się obronić, jeśli mu zagrozisz."
           if cierpliwosc state == 1
                then do 
                    gameOver
                    let newState = state {game_over = True}
                    return newState
                else do
                    let newState = state {etap = 2, cierpliwosc = cierpliwosc state - 1}
                    _ <- dialog 2 newState
                    return newState
        2 -> do
            if cierpliwosc state == 1
                then do 
                    gameOver
                    let newState = state {game_over = True}
                    return newState
                else do
                    putStrLn "- Bardzo śmieszne, ale jeśli nie chcesz skończyć na palu, radzę, zebyś stał się bardziej rozmowny."
                    let newState = state {cierpliwosc = cierpliwosc state - 1}
                    _ <- loop_dialog 2
                    return newState
        3 -> do
            if cierpliwosc state == 1
                then do 
                    gameOver
                    let newState = state {game_over = True}
                    return newState
                else do
                    putStrLn "- Bardzo śmieszne, ale jeśli nie chcesz skończyć na palu, radzę, zebyś stał się bardziej rozmowny."
                    let newState = state {cierpliwosc = cierpliwosc state - 1}
                    _ <- loop_dialog 3
                    return newState
        4 -> do
            putStrLn "- Nie mam. - Wiedźmin odpowiada chłodno."
            putStrLn "To nie była mądra decyzja."
            putStr "- A wiec to tak. Zabijasz dwie osoby w karczmie i liczysz, ze mozesz uciec kiedy "
            putStrLn "zostawimy cie z bestią. "
            gameOver
            let newState = state {game_over = True}
            return newState
        5 -> do 
            putStrLn "- Nie mam. - Wiedźmin odpowiada krótko."
            if cierpliwosc state == 1
                then do
                    gameOver
                    let newState = state {game_over = True}
                    return newState
                else do
                    let newState = state {cierpliwosc = cierpliwosc state - 1}
                    _ <- loop_dialog 5
                    return newState
        _ -> do
            putStrLn "- Nie bardzo, ale tobie nie zabronię."
            let newState = state {game_over = True}
            _ <- dialog 7 newState
            return newState

wezPolecenie state (TwoCommand Cierpliwość _) = do
    putStrLn ("Velerad daruje ci jeszcze " ++ show (cierpliwosc state) ++ " razy" )
    return state
wezPolecenie state (TwoCommand Ekwipunek _) = do
    if medalion state
        then putStrLn "Medalion"
        else putStr ""
    if ogloszenie state
        then putStrLn "Ogłoszenie"
        else putStr ""
    return state
wezPolecenie state (TwoCommand Halt _) = return state

dialog :: Int -> TwoState -> IO ()
dialog 2 _ = do
    putStr "- Ja jestem Velerad, grododzierżca Wyzimy. Co mi masz do powiedzenia, "
    putStr "mości rozbójniku, zanim pojdziesz do lochu? Dwóch zabitych, proba rzucenia "
    putStr "uroku, niezle, calkiem niezle. Za takie rzeczy u nas w Wyzimie wbija się na pal. "
    putStrLn "Ale ze mnie sprawiedliwy człek, wyslucham cie przedtem. Mów."
    putStrLn "To dobry moment, żeby pokazać to ogłoszenie"
dialog 3 state = do
    if medalion state == True
        then putStrLn "Wiedźmin rozpina kubrak, wydobywasz spod niego zwitek białej koziej skóry. "
        else putStrLn "Wiedźmin sięga w rozcięcie kawtana, wygrzebujesz z niego zwitek białej koziej skóry. "
    putStrLn "Dobyte ogłoszenie kładzie na stole przed Veleradem"
    putStrLn "- Na rozstajach, po karczmach przybijacie - mówi cicho. - Prawda to, co napisane?"
    putStr "- A - mruknął Velerad, patrząc na wytrawione na skórze runy. - To taka "
    putStr "sprawa. Że też od razu się nie domyślilem. Ano, prawda, najprawdziwsza. "
    putStr "Podpisane jest: Foltest, król, pan Temerii, Pontaru i Mahakamu. Znaczy, "
    putStr "prawda. Ale orędzie orędziem, a prawo prawem. Ja tu, w Wyzimie, prawa "
    putStrLn "pilnuje i porządku! Ludzi mordować nie pozwolę! Zrozumiałeś?"
dialog 4 _ = putStrLn "- Medalion wiedźmiński masz?"
dialog 5 _ = putStrLn "- Imię jakies masz? Może być byle jakie, nie pytam z ciekawości, tylko dla ułatwienia rozmowy. "
dialog 6 _ = do
    putStrLn ""
    putStr "- Tak. Wiesz co, Geralt? Z tym - Velerad klepnął w orędzie otwartą dłonią - "
    putStr "z tym daj sobie spokój. To poważna sprawa. Wielu już próbowało. To, bracie, nie "
    putStrLn "to samo, co paru obwiesiów pochlastać."
    putStrLn "- Wiem. To mój fach, grododzierżco. Napisane jest: trzy tysiace orenów nagrody."
    putStr "- Trzy tysiące - Velerad wydał wargi. Z królestwem w tym stanie nagroda wydawała "
    putStrLn "się za duża, nawet na krolewską sakwę."
    putStr "- Co za czasy - westchnął grododzierżca. - Co za parszywe czasy! Jeszcze dwadzieścia "
    putStr "lat temu, kto by pomyślał, nawet po pijanemu, że takie profesje bedą? Wiedzmini! "
    putStr "Wędrowni zabójcy bazyliszków! Domokrążni pogromcy smoków i utopców! Geralt? W twoim "
    putStrLn "cechu piwo wolno pić?"
dialog 7 state = do
    putStrLn "Velerad klasnął w dłonie."
    putStr "- Piwa! - zawolal. "
    if ja state == Blizej
        then putStr ""
        else putStrLn "- A ty, Geralt, siadaj bliżej, co mi tam!"
    putStrLn "Velerad już wie, kim jest Geralt, i czego szuka w Wyzimie. Z jakiegoś powodu grododzierżca mu współczuje. "

dialog a _ = putStrLn ("dialog " ++ show (a))

loop_dialog :: Int -> IO ()
loop_dialog 2 = do
    putStrLn "- No słucham. Co masz mi do powiedzenia? - Velerad pyta nerwowo. To dobry moment, żeby pokazać to ogłoszenie."
loop_dialog 3 = do
    putStrLn "- No słucham. Zrozumiałes?"
loop_dialog 4 = do
    putStrLn "-A mogłbys mi pokazać, proszę, ten medalion?"
loop_dialog 5 = do
    putStrLn "- Szkoda ceregieli. Już nieważne o te morderstwa, chcę z tobą normalnie pogadać. Dasz mi jakieś imię, którego mogę użyć?"
loop_dialog a = putStrLn ("Loop dialog " ++ show (a))


instrukcje :: IO ()
instrukcje = do
    putStrLn "==============================================================================================="
    putStrLn "Dostepne komendy:"
    putStrLn "         instrukcje - wyswietla ową wiadomość."
    putStrLn "         usiądź <X> - usiądziesz w wybranym miejscu (DALEJ, albo BLIŻEJ)."
    putStrLn "         pokaż <X>  - pokazujesz przedmiot ze swojego ekwipunku"
    putStrLn "         potwierdź - czasem szkoda słów na wyrażanie, że się rozumie - kiwnięcie głową wystarczy."
    putStrLn "         zaprzecz - nie musisz się zawsze ze wszystkimi zgadzać - czasem możesz wyrazić swoje odmienne zdanie"
    putStrLn "         przedstaw_się - Imię ma moc - warto wiedzieć, kiedy go użyć. Lepiej, żeby twoi wrogowie nie wiedzieli jak się nazywasz. "
    putStrLn "         cierpliwość_velerada - Pokaże ci, ile razy możesz się pomylić, zanim Velerad straci cierpliwość. "
    putStrLn "         ekwipunek - wyświetla przedmioty, które masz przy sobie."
    putStrLn "==============================================================================================="


gameOver :: IO ()
gameOver = do
    putStrLn "- Dalem ci szanse, a ty tylko zmarnowales moj czas. Straz! - "
    putStrLn "Velerad zawolal straznikow czatujacych za drzwiami. - Zabierzcie go do aresztu. I "
    putStrLn "przygotujcie pal na jutrzejszą egzekucje."
    putStrLn "Następnego dnia, kiedy publiczność zebrała się przy rynku, by podziwiać egzekucję, dokonałeś żywota 8 stóp nad ziemią nabity na pal." 
    putStrLn "Jeśli chcesz spróbować jeszcze raz, napisz 'tak.'." 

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
  | game_over state = putStr "KONIEC GRY"
  | otherwise = do
      cmd <- getTwoCommand
      putStrLn ""
      newState <- wezPolecenie state cmd
      case command cmd of
        Halt    -> putStr "KONIEC GRY"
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
      _                     -> TwoCommand Invalid ""
    (cmd:arg:_) -> case cmd of
      "usiądź"              -> TwoCommand Usiądź arg
      "pokaż"               -> TwoCommand Pokaż arg
      _                     -> TwoCommand Invalid ""
    _ -> TwoCommand Invalid ""