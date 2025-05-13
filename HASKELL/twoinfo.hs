module TwoInfo where

import TwoState
import System.IO (hFlush, stdout)

runConvo :: IO ()
runConvo = do
    putStrLn"============================================================================="
    putStr "Piwo, zimne i pieniste, przyniosło Veleradowi trochę ulgi. Wszelki strach, który odczuwał "
    putStrLn "wobec Geralta teraz zniknął, a piwo dodatkowo coraz bardziej rozwiązywało mu język."
    putStr "- Ach Geralt, Geralt.. - mówił, pochylając się lekko nad stołem, bardziej ze smutku i zmęczenia, niż przez piwo uderzające mu do głowy. - "
    putStr "Gdzież to ten świat zmierza? Gdzie się nie obrócisz, z całego królestwa nabiegają wszelakie historie o potworach, klątwach i choróbskach, co szkoda opisywać. "
    putStrLn "No i jeszcze to do kompletu! - postukał w ogłoszenie, wciąż leżące na stole. - Strzyga! U nas w Wyzimie!'"
    putStrLn ""
    putStr "Teraz przyszła pora, abyś zebrał informacje o zleceniu. Każdy detal Geraltowi się przyda, więc upewnij się, że niczego "
    putStrLn "nie przegapiłeś, zanim udasz się walczyć ze strzygą."
    genOpts infoStart

infoLoop ::InfoState -> IO ()
infoLoop info = do
    if aWszystkie info
        then if bWszystkie info
            then if cWszystkie info
                then do
                        putStrLn "============================================================================="
                        putStr "2 dni po rozmowie z Ostritem i Segelinem w końcu przyprowadzono młynarza do pokoju, gdzie zakwaterowano Wiedźmina. "
                        putStr "Rozmowa z nim nic nie dała. Był przerażony, cały czas bełkotał i jąkał się. Więcej powiedziały mu jego blizny. "
                        putStrLn "Strzyga miała naprawdę szeroki rozstaw szczęk i ostre zęby i pazury. Kiedy młynarza wyprowadzono, do pokoju wszedł Foltest."
                        putStrLn "- Siadaj, wizyta nieoficjalna. - rzekł król na wejściu. - No, to jak wygląda sytuacja, mistrzu wiedźminie?"
                        putStrLn "- Do pełni cztery dni. Wtedy będzie można odczynić klątwę, jeśli spędzi się noc w krypcie, a trzeci kur zaskoczy.. królewnę poza sarkofagiem. "
                        putStrLn "- Strzygę, nazywajmy rzeczy po imieniu, królewną to ona będzie. Czyli sprawa wydaje się prosta."
                        putStrLn "- To nie jest proste. Noc trzeba przeżyć, a jeszcze mogą wystąpić inne komplikacje. Są przypadki... beznadziejne."
                        putStr "- Tak, rozumiem. Słysze takie rzeczy od niektórych - to beznadziejne, lepiej na wstępie bez ceregieli skończyć sprawę, "
                        putStr "królowi powiedzieć, że inaczej się nie dało. Król nie zapłaci, ale my zapłacimy. I tanio im to wyjdzie, bo król każe powiesić wiedźmina, "
                        putStrLn "więc nawet grosza nie weźmie. "
                        putStrLn "- Król bezwarunkowo każe ściąć wiedźmina?"
                        putStr "- Król nie wie. To jasne, że zabijesz ją, gdy się zrobi gorąco, czy mi się to podoba, czy nie. Bo inaczej ona ciebie zabije. Nie dopuszczę, jednak, aby zabito ją nie próbując uratować. Nie będę wiedział, co się tam wydarzy, ale"
                        putStrLn "wierzę ci. Jeśli mi obiecasz, że zrobisz wszystko, co w twojej mocy, żeby ją odczarować, puszczę cię wolno, jeżeli ona nie przeżyje. Obiecasz mi?"
                else putStr ""
            else putStr ""
        else do
            genOpts info
            cmd <- getConvoCommand
            putStrLn ""
            newInfo <- infoPolecenie info cmd
            case cmd of
                _       -> infoLoop newInfo


infoPolecenie :: info -> command -> IO ()
infoPolecenie info A = do
    if aWszystkie info
        then do
            putStrLn "Ten wątek jest skończony. Zbadaj pozostałe"
            return info
        else case a info of
            opcjaKról -> do
                if canPalace info
                    then do
                        let newInfo = info {a = opcjaStrzyga2, b = opcjaCzarodzieje2, c = opcjaMłynarz}
                        putStrLn "- Do pałacu tego nowego, którędy?"
                        putStr "- Spokojnie, zaprowadzę cię. "
                        putStr "Tylko Geralt: ostrożnie w tym pałacu, bacz na słowa, zwłaszcza przy królu. Segelin może ci poradzić,"
                        putStrLn "abyś nie używał słowa "strzyga", tylko "królewna". Podobno kiedyś spotkał go za to gniew króla."
                        putStrLn ""
                        putStrLn "============================================================================="
                        putStr "Foltest był szczupły, miał ładną - za ładną - twarz. Nie miał jeszcze czterdziestki. Siedział przy "
                        putStrLn "kominku, po obu stronach mając swoich zaufanych doradców - OSTRITA, oraz SEGELINA"
                        putStr "- Ach, a więc to jest ten wiedźmin. - Powiedział król, kiedy Geralt zbliżył się do światła. - Włosy "
                        putStrLn "siwe jak twoje, Segelin, a jednak wygląda na młodszego niż my wszyscy. Mam nadzieję, że jednak masz jakieś doświadczenie."
                        putStrLn "- Trochę mam. - odpowiadaż sucho."
                        putStrLn "- Ze strzygami też?"
                        putStrLn "- Też."
                        putStrLn "- A więc dobrze. Zostawię cię teraz z moimi doradcami, poinformują cię o tym, o czym Velerad nie był w stanie. Mnie wzywają inne sprawy"
                        putStrLn "Król wychodzi, a wy siadacie do przedyskutowania sprawy."
                        return newInfo
                    else do
                        putStrLn "Poczekaj, może jeszcze Velerad ci coś powie tutaj, niepilnowany przez dwór króla."
                        return info
            opcjaStrzyga2 -> do
                let newInfo = info {aWszystkie = True, a = nieVelerad}
                putStrLn "- Czy ataki na ludzi zdarzają sie tylko podczas pełni?"
                putStr "- Tak - odrzekł Segelin. - Jeżeli napada poza starym pałacem. W pałacu, niezaleznie od fazy "
                putStrLn "ksieżyca, ludzie ginęli zawsze. Ale wychodzi tylko podczas pełni, a i to nie kazdej. "
                putStrLn "- Czy był chociaż jeden wypadek ataku za dnia?"
                putStrLn "- Nie. Za dnia nie. "
                return newInfo
            nieVelerad -> do
                putStrLn "Zostały ci do zbadania pozostałe wątki"
                return info
            _ -> return info
infoPolecenie info B = do
    if bWszystkie info
        then do
            putStrLn "Ten wątek jest skończony. Zbadaj pozostałe"
            return info
        else case b info of
            opcjaStrzyga -> do
                let newInfo = info {b = opcjaCzarodzieje1}
                putStrLn "- To królewskie orędzie, grododzierżco. Znacie szczegóły?"
                putStr "- Uparłeś się. Jak chcesz. Słuchaj - Velerad popił piwa, sciszył głos"
                putStr " - Nasz miłościwy Foltest jeszcze jako królewicz, za rządów starego Medella, pokazywał nam, co potrafi, a potrafił wiele. "
                putStr "Nas wszystkich jednak zaskoczył, kiedy swojej własnej rodzonej siostrze Addzie zrobił dziecko. Wywołało to niemały "
                putStr "kryzys polityczny, jako iż oboje wcześniej mogli zawrzeć śluby wzmacniające Temerię, jednak Adda była zruinowana, a Foltest, się "
                putStr "okazało, świata za nią nie widział. W końcu Adda urodziła coś tak szpetnego, że jedna położna "
                putStr "wyskoczyła oknem z wieży i zabiła się, a druga dostała pomieszania zmysłów i do dzisiaj jest kołowata. Podobno to była dziewczynka. "
                putStrLn "Na szczęście długo nie pożyła. Adda zresztą też. I tutaj Foltest znów się wykazał, bo zamiast spalić bękarta, razem z jej matką pochował ją w pałacowej krypcie. "
                return newInfo
            opcjaCzarodzieje1 -> do
                let newInfo = info {b = nieVelerad}
                putStrLn "- Należało wezwać kogoś z Wiedzących."
                putStr "- Może i trzeba było. W każdym razie nie odczuwaliśmy potrzeby przez 7 lat, kiedy to pewnej pełni niemowlak "
                putStr "wyszedł z sarkofagu i zaatakował pałac. Bestia podrosła w trumnie, i to nieźle, a i zęby wyrosły jej jak się patrzy. "
                putStr "Szkoda, że nie widziałeś trupów. W każdym razie po tym Foltest zmienił siedzibę na nowy pałac, stary stoi zupełnie "
                putStr "opuszczony, nie licząc strzygi, oraz ściągnął do nas całą gromadę czarodziejów - ile oni jazgotu narobili. "
                putStr "Tyle pomysłów było, żeby spalić strzygę wraz z pałacem, ponadziewać ją osinowymi kołkami kiedy odpoczywała w dzień, "
                putStr "ale był ten jeden błazen, co oświadczył Foltestowi, że to takie czary można odczynić spędzając noc w krypcie i zwrócić królowi córeczkę, "
                putStrLn "a on uczepił się tego pomysłu i już nie było mowy o zabijaniu zębatej królewny."
                return newInfo
            opcjaCzarodzieje2 -> do
                let newInfo = info {bWszystkie = True, b = nieVelerad}
                putStrLn "- Czy wsród Wiedzacych byl ktos znany? Slawny?"
                putStrLn "- Byli tacy i wówczas, i pózniej. Nie pamietam imion... A wy, panie Ostrit?"
                putStrLn "- Nie pamietam - rzekl wielmoza. - Ale wiem, ze niektórzy cieszyli sie slawa i uznaniem. Mówilo sie o tym duzo."
                putStrLn "- Czy byli zgodni co do tego, ze zaklecie mozna zdjac?"
                putStr "- Byli dalecy od zgody - usmiechnal sie Segelin. - W kazdym przedmiocie. Ale takie "
                putStr "stwierdzenie padlo. Mialo to byc proste, wrecz nie wymagajace zdolnosci magicznych, i jak "
                putStr "zrozumialem, wystarczylo, aby ktos spedzil noc, od zachodu slonca do trzecich kurów, w "
                putStrLn "podziemiu, przy sarkofagu. "
                return newInfo
            nieVelerad -> do
                putStrLn "Zostały ci do zbadania pozostałe wątki"
                return info
            _ -> return info
infoPolecenie info C = do
    if cWszystkie info
        then do
            putStrLn "Ten wątek jest skończony. Zbadaj pozostałe"
            return info
        else case c info of
            opcjaWiedzmin1 -> do
                let newInfo = info {c = opcjaWiedźmin2}
                putStrLn "- A wiedźmini? Próbowali?"
                putStr "- Było kilku, a jakże. Najczęściej, kiedy usłyszeli, że strzyge trzeba odczarować, a nie zabić, "
                putStr "wzruszali ramionami i odjeżdzali. Dlatego tez znacznie wzrósł mój szacunek dla wiedzminów, Geralt. "
                putStrLn "No a potem przyjechał jeden, młodszy był od ciebie, imienia nie pamiętam, o ile je w ogóle podał. Ten spróbował."
                putStrLn "- No i?"
                putStrLn "- Zębata królewna rozwłóczyla jego flaki na sporej odległości. Z pół strzelenia z łuku."
                putStrLn "- To wszyscy?"
                putStrLn "- Był jeszcze jeden.  - Velerad zamilkł, jakby jednak powiedział coś, czego nie powinien."
                return newInfo
            opcjaWiedźmin2 -> do
                let newInfo = info {c = opcjaDrugaNagroda}
                putStrLn "- Jeszcze jeden wiedźmin?"
                putStr "-Eh.. Tak, był jeszcze jeden. Z poczatku, gdy mu Foltest zagrozil "
                putStr "szubienicą, jeżeli zabije lub okaleczy strzyge, roześmiał sie tylko i zaczął sie pakować. No, ale "
                putStr "potem podjął się zadania. Widzisz, Geralt, jest tu w Wyzimie paru rozumnych ludzi, nawet na "
                putStr "wysokich stanowiskach, którym cała ta sprawa obrzydła. Ponoć przekonali wiedźmina, żeby załatwił sprawę bez czarów "
                putStr "i zatłukł strzygę, a całość wytłumaczyłoby się jako wypadek przy pracy. Król odesłałby go z niczym, ale za to możni "
                putStr "panowie podzieliliby się kiesą. Ostatecznie nic takiego się nie stało, wiedźmin zwiał gdy zobaczył pewnej nocy "
                putStrLn "naszą strzygę w akcji."
            opcjaDrugaNagroda -> do
                let newInfo = info {c = nieVelerad}
                putStrLn "- Rozumni ludzie zapewne mają jeszcze te kiesę przy sobie."
                putStrLn "- Ano pewno mają. Plotki mówią że to będzie jakieś tysiąc, choć takie plotki mają swój zwyczaj wyolbrzymiać. "
                putStrLn "- Mało. Zwłaszcza, jak na to, że król daje trzy tysiące."
                return newInfo
            opcjaMłynarz -> do
                let newInfo = info {c = nieVelerad, cWszystkie = True}
                putStrLn "- Zawsze pożera ofiary?"
                putStr "- Niech cię, Geralt, zaraz wieczerza będzie. Tfu! Pożera, nadgryza, zostawia, róznie, zależnie od "
                putStr "humoru zapewne. Jednemu tylko głowe odgryzla, paru wybebeszyła, a paru ogryzła na czysto, do "
                putStrLn "goła, można by rzec. Taka jej mać!"
                putStr "- Uważaj, Velerad - syknął Ostrit. - O strzydze gadaj, co chcesz, ale Addy nie obrażaj przy mnie, "
                putStrLn "bo przy królu się nie odważasz!"
                putStr " - Czy był ktoś, kogo zaatakowala, a przeżył? - pytasz, pozornie nie zwracając uwagi na "
                putStrLn "wybuch wielmoży. "
                putStr "- Tak, na samym początku, 6 lat temu. Rzuciła się na dwóch żołnierzy stojących na warcie przy krypcie. Jeden z nich "
                putStrLn "przeżył. Trudno będzie nam dzisiaj powiedzieć gdzie jest, tak dawno to było."
                putStr "- No i później, dużo później, był jeszcze ten młynarz, którego napadła pod miastem. "
                if (not aWszystkie newInfo) and (not bWszystkie newInfo)
                    then putStrLn "- Jeśli chcesz, może uda nam się załatwić tobie spotkanie z nim."
                    else putStrLn ""
                return newInfo
            nieVelerad -> do
                putStrLn "Zostały ci do zbadania pozostałe wątki"
                return info
            _ -> return info

    


genOpts :: InfoState -> IO ()
genOpts info = do
    if aWszystkie info == False
        then putStrLn (a info)
        else putStr ""
    if bWszystkie info == False
        then putStrLn (b info)
        else putStr ""
    if cWszystkie info == False
        then putStrLn (c info)
        else putStr ""


getConvoCommand :: IO InfoCommand
getConvoCommand = do
  putStr "> "
  hFlush stdout
  input <- getLine
  return $ case input of
    "a" -> A
    "b" -> B
    "c" -> C
    _   -> InvalidInfo