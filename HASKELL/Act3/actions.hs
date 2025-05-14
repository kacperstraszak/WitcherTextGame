module Act3.Actions where

import Act3.Combat
import Act3.State
import Commands (Command (..))
import System.IO (hFlush, stdout)
import System.Exit (exitSuccess)

type Stage = Int

action :: GameState3 -> IO ()
action state = case stage state of
  1 -> action1 state
  2 -> action2 state
  3 -> action3 state
  4 -> action4 state
  5 -> action5 state
  6 -> action6 state
  7 -> action7 state
  8 -> action8 state
  9 -> action9 state
  10 -> action10 state
  11 -> action11 state
  12 -> action12 state
  13 -> action13 state
  14 -> action14 state
  15 -> action15 state
  16 -> action16 state
  17 -> action17 state
  18 -> action18 state
  19 -> action19 state
  20 -> action20 state
  21 -> action21 state
  22 -> action22 state
  23 -> action23 state
  90 -> badEnding state
  91 -> badEnding2 state
  92 -> goodEnding state
  _ -> putStrLn "Błąd etapu: nieznany etap"

getCommand3 :: IO Command
getCommand3 = do
  putStr "> "
  hFlush stdout
  input <- getLine
  return $ case input of
    "a" -> A
    "b" -> B
    "c" -> C
    _ -> Invalid

action1 :: GameState3 -> IO ()
action1 state = do
  putStrLn "a) Wstań."
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Wiedźmin zbiegł na dół po schodach."
      action state {stage = 2}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action1 state

action2 :: GameState3 -> IO ()
action2 state = do
  putStrLn "Na dziedzincu bylo jeszcze na tyle jasno, by nadchodzacy czlowiek mógl zobaczyc twarz wiedzmina. Czlowiek - byl to Ostrit - cofnal sie gwaltownie, mimowolny grymas przerazenia i wstretu wykrzywil mu usta."
  putStrLn "a) Przestrasz go."
  putStrLn "b) Przywitaj się."
  putStrLn "c) Wytłumacz dlaczego tak wyglądasz."
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Wiedźmin skradał się, a następnie wydał z siebie głośny krzyk. Ostrit wrzasnął niemal niedostając zawału."
      action state {stage = 3}
    B -> do
      putStrLn "Cześć Ostrit!"
      action state {stage = 3}
    C -> do
      putStrLn "Po wypiciu mieszanki pokrzyku, tojadu i swietlika twarz nabiera koloru kredy, a zrenice zajmuja cale teczówki. Ale mikstura pozwala widziec w najglebszych ciemnosciach, a o mi chodzi."
      action state {stage = 3}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action2 state

action3 :: GameState3 -> IO ()
action3 state = do
  putStrLn "Wygladasz, jakbys juz byl trupem, czarowniku - powiedzial Ostrit. - Pewnie ze strachu. Nie bój sie. Przynosze ci ulaskawienie"
  putStrLn "a) Odpowiedz."
  putStrLn "b) Milcz."
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Ułaskawienie?"
      action state {stage = 4}
    B -> do
      putStrLn "..."
      putStrLn "Nie slyszysz, co powiedzialem, rivski znachorze?"
      action state {stage = 4}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action3 state

action4 :: GameState3 -> IO ()
action4 state = do
  putStrLn "Jestes uratowany. I bogaty - Ostrit zwazyl w reku spora sakwe i rzucil ja pod nogi Geralta. - Tysiac orenów. Bierz to, wsiadaj na konia i wynos sie stad!"
  putStrLn "a) Weź sakwę."
  putStrLn "b) Odpowiedz."
  putStrLn "c) Milcz."
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Przyjąłeś 1000 orenów. Czy spełnisz życzenie Ostrita?"
      action state {stage = 5, gold3 = gold3 state + 1000}
    B -> do
      putStrLn "O co chodzi?"
      action state {stage = 5}
    C -> do
      putStrLn "..."
      putStrLn "Nie wytrzeszczaj na mnie oczu! - Ostrit podniósl glos."
      action state {stage = 5}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action4 state

action5 :: GameState3 -> IO ()
action5 state = do
  putStrLn "Latwiej bedzie usunac Foltesta z tronu, jezeli strzyga dokuczy ludziom jeszcze bardziej? Jezeli królewskie szalenstwo do cna obrzydnie i wielmozom, i pospólstwu, prawda? Jechalem do was przez Redanie, przez Novigrad. Wiele sie tam mówi o tym, ze niektórzy w Wyzimie wygladaja króla Vizimira jako wybawiciela i prawdziwego monarche. Ale mnie, panie Ostrit, nie obchodzi ani polityka, ani sukcesje tronów, ani przewroty palacowe. Ja jestem tu, aby wykonac prace. Nie slyszeliscie nigdy o poczuciu obowiazku i zwyklej uczciwosci? O etyce zawodowej"
  putStrLn "Uwazaj, do kogo mówisz, wlóczego! - krzyknal wsciekle Ostrit, kladac dlon na rekojesci miecza. - Dosc juz mam tego, nie przywyklem dyskutowac z byle kim! Patrzcie go, etyka, kodeksy, moralnosc?! Kto to mówi? Zbój, który ledwo przybyl, pomordowal ludzi? Precz stad, zanim plazem przez pysk przejade"
  putStrLn "a) Spróbuj go uspokoić bez broni."
  putStrLn "b) Rzuć znak."
  putStrLn "c) Uderz go mieczem."
  command <- getCommand3
  case command of
    A -> do
      putStrLn "'Uciekaj zanim zmienię zdanie'. Mężczyzna zaczął uciekać, ale nie patrząc pod nogi potknął się o kamień, upadł i stracił przytomność."
      action state {stage = 6}
    B -> do
      putStrLn "Wiedźmin nakreślił w powietrzu znak Aksji. Ostrit wyglądał na zdezorientowanego. Wiedźmin nakazał mu uspokoić się i związać sznurem."
      action state {stage = 6}
    C -> do
      putStrLn "Wiedzmin nie myslal tracic sil na zaklecia, ani tym bardziej narazac srebrnej klingi na zetkniecie sie z brzeszczotem Ostrita. Znurkowal pod mlynkujacym ostrzem i nasada piesci, srebrnymi cwiekami mankietu uderzyl wielmoze w skron."
      action state {stage = 6}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action5 state

action6 :: GameState3 -> IO ()
action6 state = do
  putStrLn "Ostrit oprzytomnial rychlo, wodzil wkolo oczami w zupelnej ciemnosci. Spostrzegl, ze jest zwiazany. Geralta, który stal tuz obok, nie widzial. Ale zorientowal sie, gdzie jest, i zawyl, przeciagle, przerazliwie."
  putStrLn "Milcz - rzekl wiedzmin. - Bo przyciagniesz ja przed czasem."
  putStrLn "Ty przeklety morderco! Gdzie jestes? Rozwiaz mnie natychmiast, lajdaku! Bedziesz za to wisial, suczy synu!"
  putStrLn "Milcz"
  putStrLn "Ostrit dyszal ciezko. 'Zostawisz mnie jej na pozarcie! Zwiazanego?' - spytal juz ciszej, dorzucajac plugawe wyzwisko prawie szeptem"
  putStrLn "a) Powiedz że tak."
  putStrLn "b) Powiedz że nie."
  command <- getCommand3
  case command of
    A -> do
      action state {stage = 7}
    B -> do
      action state {stage = 7}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action6 state

action7 :: GameState3 -> IO ()
action7 state = do
  putStrLn "Wiedzminie?\nTak?\nTo prawda, ze chcialem obalic Foltesta. Nie ja jeden. Ale ja jeden pragnalem jego smierci, chcialem, by umarl w mekach, by oszalal, by zywcem zgnil. Wiesz, dlaczego?"
  putStrLn "a) Powiedz mu żeby zamilkł."
  putStrLn "b) Słuchaj dalej."
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Zamilcz - warknął Geralt. Mężczyzna zignorował jego prośbę."
      action state {stage = 8}
    B -> do
      putStrLn "..."
      action state {stage = 8}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action7 state

action8 :: GameState3 -> IO ()
action8 state = do
  putStrLn "Kochalem Adde. Królewska siostre. Królewska kochanke. Królewska dziewke. Kochalem ja... Uwierz mi, nie rzucalem zadnych uroków. Nie znam sie na zadnych czarach. Tylko raz w zlosci powiedzialem... Tylko raz. To jego matka, stara królowa. To na pewno ona. Nie mogla patrzec, ze on i Adda... To nie ja. Ja tylko raz, wiesz, próbowalem perswadowac, a Adda... Wiedzminie! Zamroczylo mnie i powiedzialem... Wiedzminie? To ja? Ja?"
  putStrLn "a) Tak, to twoja wina."
  putStrLn "b) Nie, to nie twoja wina."
  putStrLn "c) To już nie ma znaczenia."
  command <- getCommand3
  case command of
    A -> action state {stage = 9}
    B -> action state {stage = 9}
    C -> action state {stage = 9}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action8 state

action9 :: GameState3 -> IO ()
action9 state = do
  putStrLn "Wiedzminie? Pólnoc blisko?; Blisko."
  putStrLn "Ostrit nie uslyszal zgrzytu odsuwanej plyty grobowca, ale wiedzmin tak. Pochylil sie i rozcial sztyletem wiezy wielmozy. Ostrit nie czekal na zadne slowa, zerwal sie, niezgrabnie pokustykal zdretwialy, pobiegl. Jego wzrok na tyle juz przyzwyczail sie do ciemnosci, ze widzial droge prowadzaca z glównej sali do wyjscia."
  putStrLn "Z hukiem wyskoczyla z podlogi plyta blokujaca wejscie do krypty. Geralt, przezornie ukryty za balustrada schodów, dostrzegl pokraczna postac strzygi, pedzaca zwinnie, szybko i nieomylnie w slad za oddalajacym sie tupotem butów Ostrita. Strzyga nie wydala z siebie najmniejszego dzwieku."
  putStrLn "a) Krzyknij 'Uważaj!'"
  putStrLn "b) Oglądaj rozwój sytuacji."
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Wiedźmin krzyknął, ale na niewiele się to zdało."
      action state {stage = 10}
    B -> do
      putStrLn "Wiedźmin nie zareagował."
      action state {stage = 10}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action9 state

action10 :: GameState3 -> IO ()
action10 state = do
  putStrLn "Potworny, rozedrgany, opetanczy wrzask rozdarl noc, wstrzasnal starymi murami i trwal, wznoszac sie i opadajac, wibrujac. Wiedzmin nie mógl dokladnie ocenic odleglosci - jego wyczulony sluch mylil - ale wiedzial, ze strzyga dopadla Ostrita szybko."
  putStrLn "Strzyga pożerała Ostrita. Wiedźmin poprawił zbroję i czekał. Uslyszal. Szla powoli, czlapiac po posadzce. A potem zobaczyl ja."
  putStrLn "Nieproporcjonalnie duza glowa osadzona na krótkiej szyi okolona byla splatana, wijaca sie aureola czerwonawych wlosów. Oczy swiecily w mroku jak dwa karbunkuly."
  putStrLn "Strzyga stala nieruchomo, wpatrzona w Geralta. Nagle otworzyla paszcze - jak gdyby chwalac sie rzedami bialych, spiczastych zebisk, po czym klapnela zuchwa z trzaskiem przypominajacym zamykanie skrzyni."
  putStrLn "a) Dobądź miecza"
  putStrLn "b) Odskocz"
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Zanim Geralt zdążył sięgnąć po miecz, strzyga skoczyla, z miejsca, bez rozbiegu, godzac w wiedzmina okrwawionymi pazurami.."
      action state {stage = 11}
    B -> do
      putStrLn "Geralt odskoczyl w bok, zawirowal w blyskawicznym piruecie, strzyga otarla sie o niego, tez zawirowala, tnac powietrze szponami."
      action state {stage = 11}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action10 state

action11 :: GameState3 -> IO ()
action11 state = do
  putStrLn "Strzyga zaatakowala, natychmiast, z pólobrotu, klapiac zebami tuz przed piersia Geralta."
  putStrLn "a) Odskocz"
  putStrLn "b) Zamachnij mieczem"
  command <- getCommand3
  case command of
    A -> do
      newState <- chanceJump state
      action newState {stage = 12}
    B -> do
      newState <- chanceAttack state
      action newState {stage = 12}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action11 state

action12 :: GameState3 -> IO ()
action12 state = do
  putStrLn "Strzyga zaatakowala ponownie, natychmiast, z pólobrotu, klapiac zebami tuz przed piersia Geralta."
  putStrLn "a) Odskocz"
  putStrLn "b) Zamachnij mieczem"
  command <- getCommand3
  case command of
    A -> do
      newState <- chanceJump state
      action newState {stage = 13}
    B -> do
      newState <- chanceAttack state
      action newState {stage = 13}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action12 state

action13 :: GameState3 -> IO ()
action13 state = do
  putStrLn "Wiedźmin próbuje uderzyc ja w bok glowy srebrnymi kolcami osadzonymi na wierzchniej stronie rekawicy, na knykciach."
  putStrLn "a) Spróbuj uderzyć"
  command <- getCommand3
  case command of
    A -> do
      newState <- chanceAttack2 state
      action newState {stage = 14}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action13 state

action14 :: GameState3 -> IO ()
action14 state = do
  putStrLn "Strzyga nie spieszyla sie z nastepnym atakiem. Tym razem zblizala sie wolno, szczerzac kly, śliniac sie obrzydliwie."
  putStrLn "a) Ostrożnie obejdź strzygę"
  putStrLn "b) Skocz do ataku"
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Geralt cofnal sie, szedl pólkolem, ostroznie stawiajac kroki, zwalniajac i przyspieszajac ruchy dekoncentrowal strzyge, utrudnil jej spiecie sie do skoku. Idac wiedzmin rozwijal dlugi, cienki, mocny lancuch, obciazony na koncu. Lancuch byl ze srebra."
      action state {stage = 15}
    B -> do
      putStrLn "Głupi ruch. Strzyga rzuca się na ciebie."
      action state {playerDead = True, stage = 90}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action14 state

action15 :: GameState3 -> IO ()
action15 state = do
  putStrLn "W momencie gdy strzyga sprezyla sie i skoczyla, lancuch swisnal w powietrzu i zwijajac sie jak wąż, w okamgnieniu oplótl ramiona, szyje i glowe potwora. Strzyga zwalila sie w skoku, wydajac przeszywajacy uszy wizg. Miotala sie po posadzce, ryczac okropnie, nie wiadomo bylo, z wscieklosci czy z palacego bólu, jaki zadawal jej nienawistny metal."
  putStrLn "a) Dobądź miecza i zabij strzygę"
  putStrLn "b) Odsuń się od spętanej strzygi"
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Źle, miałeś nie zabijać strzygi."
      action state {strigaDead = True, stage = 91}
    B -> do
      putStrLn "Wiedzmin nie dobywal miecza. Jak do tej pory nic w zachowaniu strzygi nie dawalo powodów przypuszczac, ze móglby to byc przypadek nieuleczalny. Geralt cofnal sie na odpowiednia odleglosc i nie spuszczajac wzroku z kotlujacego sie na posadzce ksztaltu, oddychal gleboko, koncentrowal sie."
      action state {stage = 16}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action15 state

action16 :: GameState3 -> IO ()
action16 state = do
  putStrLn "Lancuch pekl, srebrne ogniwa, jak deszcz, sypnely sie na wszystkie strony, dzwoniac po kamieniu. Zaslepiona wsciekloscia strzyga runela do ataku wyjac."
  putStrLn "a) Odskocz"
  putStrLn "b) Zamachnij mieczem"
  putStrLn "c) Znak"
  command <- getCommand3
  case command of
    A -> do
      newState <- chanceJump state
      action newState {stage = 17}
    B -> do
      newState <- chanceAttack state
      action newState {stage = 17}
    C -> do
      putStrLn "Geralt czekal spokojnie, uniesiona prawa dlonia kreslil przed soba Znak Aard. Strzyga poleciala w tyl kilka kroków jak uderzona mlotem, ale utrzymala sie na nogach, wyciagnela szpony, obnazyla kly. Jej wlosy uniosly sie i zalopotaly, jak gdyby szla pod gwaltowny wiatr. Z trudem, charczac, krok po kroku, powoli szla. Jednak szla. Geralt zaniepokoil sie. Nie oczekiwal, ze tak prosty Znak zupelnie sparalizuje strzyge, ale i nie spodziewal sie, ze bestia pokona opór tak latwo."
      action state {stage = 17}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action16 state

action17 :: GameState3 -> IO ()
action17 state = do
  putStrLn "Strzyga skulila sie, zrejterowala zygzakiem, Geralt byl znowu blisko, klinga migotala mu w dloni. Oczy wiedzmina rozpalily sie zlowrogim blaskiem, zza zacisnietych zebów rwal sie chrapliwy ryk. Strzyga znów cofnela sie pchnieta do tylu moca skoncentrowanej nienawisci, zlosci i przemocy emanujacych z atakujacego ja czlowieka, bijacych w nia falami, wdzierajacych sie do mózgu i trzewi. Przerazona az do bólu nie znanym jej dotychczas uczuciem wydala z siebie roztrzesiony, cienki kwik, zakrecila sie w miejscu i rzucila do oblakanczej ucieczki w mroczna platanine korytarzy dworzyszcza."
  putStrLn "a) Goń strzygę aby ją zabić"
  putStrLn "b) Przygotuj się do odczarowania strzygi"
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Źle, miałeś nie zabijać strzygi."
      action state {strigaDead = True, stage = 91}
    B -> do
      putStrLn "Geralt, wstrzasany dreszczem, stal posrodku sali. Sam. Zadygotal na wspomnienie momentu, w którym wchlonal w siebie ten ladunek zla, by skierowac go, jak zwierciadlem, na potwora. Nigdy jeszcze nie spotkal sie z taka koncentracja nienawisci i morderczego szalu, nawet u bazyliszków cieszacych sie pod tym wzgledem najgorsza slawa. Tym lepiej, tym mocniejsze uderzenie odebrala sama strzyga. To mu da troche wiecej czasu na dalsze dzialanie, zanim bestia otrzasnie sie z szoku.Strzyga nie moze dostac sie do krypty przed jutrzenka, inaczej caly dotychczasowy trud zda sie na nic."
      putStrLn "Zszedl po schodach."
      action state {stage = 18}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action17 state

action18 :: GameState3 -> IO ()
action18 state = do
  putStrLn "Krypta byla nieduza, miescila trzy kamienne sarkofagi."
  putStrLn "a) Spójrz na pierwszy sarkofag"
  putStrLn "b) Spójrz na drugi sarkofag"
  putStrLn "c) Zacznij przygotowania"
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Pierwszy sarkofag, stojący w najciemniejszym kącie krypty, był masywny i nienaruszony. Jego pokrywa została dokładnie uszczelniona - widać było ślady starej zaprawy, która z czasem stwardniała niczym skała. W przeciwieństwie do pozostałych grobowców ten wydawał się nietknięty przez wieki. Nie było na nim żadnych śladów prób otwarcia, żadnych pęknięć ani przesunięć."
      action18 state
    B -> do
      putStrLn "Drugi sarkofag, stojący po lewej stronie krypty, był otwarty i pusty. Pokrywa leżała obok, przesunięta niedbale, jakby ktoś - lub coś - wyszło z niego w pośpiechu. Wewnątrz, na kamiennej płycie, wciąż widniały resztki zbutwiałego materiału, być może dawnego całunu pogrzebowego."
      action18 state
    C -> do
      action state {stage = 19}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action18 state

action19 :: GameState3 -> IO ()
action19 state = do
  putStrLn "Wiedźmin zaczął przygotowania w grobowcu z którego wyszła strzyga."
  putStrLn "a) W pierwszym"
  putStrLn "b) W drugim"
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Źle."
      action state {stage = 91}
    B -> do
      putStrLn "Geralt wydobyl zza pazuchy trzeci flakonik, wypil szybko jego zawartosc, wszedl do grobowca, zanurzyl sie w nim. Zasunal pokrywe dopiero wtedy, gdy z góry uslyszal znów ryk strzygi. Polozyl sie na wznak, na plycie od wewnatrz nakreslil Znak Yrden. Na piersiach polozyl miecz i postawil malenka klepsydre wypelniona fosforyzujacym piaskiem. Skrzyzowal rece. Nie slyszal juz wrzasków strzygi przetrzasajacej dworzyszcze. Przestawal slyszec cokolwiek, bo czworolist i jaskólcze ziele zaczynaly dzialac."
      putStrLn "Kiedy Geralt otworzyl oczy, piasek w klepsydrze przesypal sie juz do konca, co oznaczalo, ze jego letarg byl nawet dluzszy, niz nalezalo. Nadstawil uszu - nie uslyszal nic. Jego zmysly dzialaly juz normalnie. Ujal miecz w dlon, przesunal reka po pokrywie sarkofagu mruczac formule, po czym lekko, na kilka cali, odsunal plyte. Cisza. Odsunal wieko bardziej, usiadl, trzymajac bron w pogotowiu wystawil glowe ponad grobowiec. W krypcie bylo ciemno, ale wiedzmin wiedzial, ze na zewnatrz swita. Skrzesal ognia, zapalil miniaturowy kaganek, uniósl go, slac na sciany krypty dziwaczne cienie."
      action state {stage = 20}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action19 state

action20 :: GameState3 -> IO ()
action20 state = do
  putStrLn "Wygramolil sie z sarkofagu, obolaly, zdretwialy, zziebniety. I wtedy dostrzegl ja. Lezala na wznak przy grobowcu, nieprzytomna. Byla raczej brzydka. Szczuplutka, brudna. Wlosy - ploworude - siegaly jej prawie do pasa. Stawiajac kaganek na plycie uklakl przy niej, pochylil sie. Usta miala blade, na kosci policzkowej duzy krwiak od jego uderzenia"
  putStrLn "a) Oglądaj z oddali"
  putStrLn "b) Sprawdź jej zęby"
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Wiedźmin przyglądał się dziewczynie w bezpiecznej odległości. Nagle otworzyła oczy."
      action state {stage = 21}
    B -> do
      putStrLn "Geralt zdjal rekawice, odlozyl miecz, bezceremonialnie zadarl jej palcem górna warge. Zeby miala normalne. Siegnal po jej reke zagrzebana w splatanych wlosach. Zanim namacal dlon, zobaczyl otwarte oczy. Za pózno. Chlasnela go szponami po szyi, tnac gleboko, krew bryznela jej na twarz. Zawyla, godzac w oczy druga reka."
      action state {stage = 21}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action20 state

action21 :: GameState3 -> IO ()
action21 state = do
  putStrLn "Rzucil sie na nia, lapiac za przeguby obu rak, przygwazdzajac do posadzki. Klapnela zebami - juz za krótkimi - przed jego twarza. Uderzyl ja czolem w twarz, mocniej przydusil. Nie miala juz dawnej sily, wila sie tylko pod nim. Nie bylo czasu. Wiedzmin zaklal i ugryzl ja mocno w szyje tuz pod uchem, wbil zeby i zaciskal je, dopóki nieludzkie wycie nie zmienilo sie w cienki, rozpaczliwy krzyk, a potem dlawiacy sie szloch - placz krzywdzonej czternastoletniej dziewczynki."
  putStrLn "Puscil ja, gdy przestala sie poruszac, uniósl sie na kolana. Namacal lezacy obok miecz, przylozyl nieprzytomnej dziewczynie ostrze do gardla, pochylil sie nad jej dlonia. Paznokcie byly brudne, polamane, zakrwawione, ale... normalne. Najzupelniej normalne."
  putStrLn "a) Wstań"
  putStrLn "b) Tamuj krwawienie"
  command <- getCommand3
  case command of
    A -> do
      action state {stage = 22}
    B -> do
      action state {stage = 22}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action21 state

action22 :: GameState3 -> IO ()
action22 state = do
  putStrLn "Wiedzmin wstal z trudem. Przez wejscie do krypty wlewala sie juz lepko-mokra szarosc poranka. Ruszyl ku schodom, ale zachwial sie, usiadl ciezko na posadzce. Przez przesiakniete plótno krew lala mu sie po rece, sciekala do rekawa. Rozpial kaftan, rozdarl koszule, prul, darl szmaty, wiazal je wokól szyi wiedzac, ze nie ma za duzo czasu, ze zaraz zemdleje... Zdazyl. I zemdlal."
  putStrLn "..."
  putStrLn "W Wyzimie, za jeziorem, kogut, stroszac pióra w chlodnej wilgoci, zapial ochryple po raz trzeci. Zobaczyl bielone sciany i belkowany sufit komnatki nad kordegarda. Poruszyl glowa krzywiac sie z bólu, jeknal. Szyje mial obandazowana, grubo, solidnie, fachowo.."
  putStrLn "Lez czarowniku - powiedzial Velerad. - Lez, nie ruszaj sie"
  putStrLn "a) Spytaj o miecz"
  putStrLn "b) Spytaj o królewnę"
  command <- getCommand3
  case command of
    A -> do
      putStrLn "Mój... miecz..."
      putStrLn "Tak, tak. Najwazniejszy jest oczywiscie twój srebrny, wiedzminski miecz. Jest tu, nie obawiaj sie. I miecz, i kuferek. I trzy tysiace orenów. Tak, tak, nic nie mów. To ja jestem stary duren, a ty jestes madry wiedzmin. Foltest powtarza to od dwóch dni"
      putStrLn "Dwóch..."
      putStrLn "Ano, dwóch. Niezle rozplatala ci szyje, widac bylo wszystko, co tam masz w srodku. Straciles mnóstwo krwi. Szczesciem pognalismy do dworzyszcza zaraz po trzecich kurach. W Wyzimie nikt nie spal tamtej nocy. Nie dalo sie. Okropniescie tam halasowali. Nie meczy cie moje gadanie?"
      action23 state {stage = 23}
    B -> do
      putStrLn "Kró... lewna?"
      putStrLn "Królewna jak królewna. Chuda. I glupawa taka jakas. Placze bez ustanku. I sika w lózko. Ale Foltest mówi, ze to sie jej odmieni. Mysle, ze nie na gorsze, co, Geralt?"
      action23 state {stage = 23}
    _ -> do
      putStrLn "Nieprawidłowy wybór."
      action22 state

action23 :: GameState3 -> IO ()
action23 state = do
  putStrLn "Wiedzmin zamknal oczy. Dobrze, ide juz - Velerad wstal. - Odpoczywaj. Geralt? Zanim pójde, powiedz, dlaczego chciales ja zagryzc? He? Geralt? Wiedzmin spal."
  action state {stage = 92}

badEnding :: GameState3 -> IO ()
badEnding state = do
  putStrLn "Umarłeś."
  putStrLn "KONIEC GRY."
  exitSuccess

badEnding2 :: GameState3 -> IO ()
badEnding2 state = do
  putStrLn "Nie udało się odczarować strzygi."
  putStrLn "KONIEC GRY."
  exitSuccess

goodEnding :: GameState3 -> IO ()
goodEnding state = do
  putStrLn "Odczarowałeś strzygę. Dobre zakończenie."
  putStrLn "KONIEC GRY."
  exitSuccess

