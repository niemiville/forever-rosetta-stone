# Forever Rosetta Stonen suomennosohje

Suomennamme kaiken pelaajalle näkyvän tekstin, jonka Forever Rosetta Stone pystyy näyttämään omissa näkymissään. Tähän kuuluvat tehtävät, dialogit, kirjat, kartan ja minikartan tuetut tekstit, esineet, loitsut, kyvyt, hahmojen nimet ja addonin omat pelaajalle näkyvät tekstit. Pelin alkuperäisteksti jää rinnalle vertailtavaksi. Jos käännös tai luotettava lähde puuttuu, lisäosa käyttää nykyistä alkuperäistekstin näyttötapaa ja puute kirjataan kattavuuteen.

## Nimet ja sanasto

- Suomennamme tehtävien, esineiden, loitsujen, kykyjen, ryhmittymien, rotujen ja luokkien nimet, kun niille löytyy luonteva suomenkielinen vastine. Kuvailevat vihollisnimet, lajit ja tittelit suomennetaan samalla periaatteella.
- Säilytämme yksilöllisten hahmojen erisnimet, kuten Kel'Thuzad, Hogger ja Onyxia. Suomennamme nimen yhteydessä olevan tittelin tai tehtävän ja taivutamme nimen suomen lauseeseen sopivaksi. Pelaajien nimet ja pelaajan omat lemmikkinimet säilyvät sellaisinaan.
- Suomennamme kuvailevat paikannimet. Säilytämme nimen erisnimiosan, kun yleissanan kääntäminen riittää, kuten *Elwynn Forest* → *Elwynnin metsä*. Alueen, kartan, tehtävien ja dialogin tulee käyttää paikasta samaa suomenkielistä nimeä.
- Käytä hyväksyttyä termiä kaikissa yhteyksissä ja taivuta sitä tarpeen mukaan. Jos sama englanninkielinen sana tarkoittaa eri asioita, kirjaa suomenkielinen vastine erikseen kullekin merkitykselle. Lisää uudet toistuvat termit alla olevaan sanastoon ja tarkista niiden käyttö ennen termin vaihtamista.

| Englanti | Suomi | Huomio |
| --- | --- | --- |
| Strength | Voima | Hahmon ominaisuus |
| Elwynn Forest | Elwynnin metsä | Kartta ja alue |
| Stormwind | Myrskytuuli | Paikannimiehdotus |
| Frostbolt | Jääsalama | Loitsun nimiehdotus |
| Kel'Thuzad | Kel'Thuzad | Taivutetaan esimerkiksi Kel'Thuzadin |
| Tauren | tauren | Rodun nimi. Taivutus esimerkiksi taurenin ja taurenit. |
| Druid | druidi | Hahmoluokka |
| Camp Narache | Narachen leiri | Mulgoren aloitusleiri |
| Red Cloud Mesa | Punapilven ylätasanko | Narachen leirin ympäristö |
| Thunder Bluff | Ukkosjyrkänne | Taurenien kaupunki |

Paikannimi- ja loitsuehdotukset tarkistetaan ensimmäisissä pelissä nähtävissä käännöksissä.

## Sävy ja kieli

Kirjoita luontevaa suomea ja säilytä puhujan ääni, huumori sekä Warcraftin fantasiatyyli. Tehtävädialogissa sinuttelu on luonteva oletus, ellei puhujan tyyli edellytä muuta. Pidä painikkeet, otsikot ja tavoitteet lyhyinä. Säilytä kaikki toimintaohjeet, pelimekaniikka, palkintoehdot ja lukuarvot. Käytä suomen mukaista alkukirjainta, yhdyssanoja ja välimerkkejä.

Suunnittele lause niin, että vaihtuva hahmon, rodun tai luokan nimi sopii siihen myös silloin, kun sitä ei voi taivuttaa. Tarkista ääkköset, pitkät nimet ja rivittyminen pelissä. Testaa erityisesti yksikkö ja partitiivi määrillä 0, 1 ja 2 sekä arvoilla, joita kyseinen pelitilanne tuottaa.

## Lähteet ja tekniset säännöt

1. Noudata [katalogien muokkausohjetta](catalogs/AGENTS.md) ja [lähdepolitiikkaa](docs/import-resync.md). Suunniteltu kohdekieli on `fiFI`, addonin yhteisökieli. Käytä varmennettua Foreverin lähdetekstiä, ensisijaisesti katalogin `enUS`-tekstiä sen soveltuvuuden varmistamisen jälkeen. Käytä muita kieliä tulkinnan tukena ja kirjaa käytetyn lähteen kieli kenttäkohtaisesti.
2. Tallenna käännökset olemassa oleviin tietueisiin kohtaan `locales.fiFI`. Lisää tekstin yhteyteen `translationMetadata.fields`. Tekoälyn kirjoittaman tai muokkaaman tekstin alkuperäksi jää `ai` myös ihmisen tarkastuksen jälkeen. Dialogin lähde kuuluu samalle NPC:lle, tehtävälle ja vaiheelle kuin käännös.
3. Säilytä paikkamerkit kuten `{name}`, `{current}` ja `{required}`, muotoiluargumentit kuten `%s`, `%d` ja `%%`, pelin kaavat kuten `$s1` ja `$d`, linkit, värit, kuvakkeet sekä kappalejako. Käännä valintarakenteiden näkyvät sanat ja säilytä niiden syntaksi ja haarajärjestys. Jos suomen taivutus vaatii toisen rakenteen, ratkaise se yhteisessä muotoilussa ja testaa koko tekstirivi.
4. Säilytä tunnisteet, pelistä saadun tehtävätavoitteen indeksi ja tyyppi sekä pelin laskemat arvot. Loitsun kuvauksella ja auran kuvauksella on omat kenttänsä. Kieliopillista korjausta ei tehdä muuttamalla lukuarvoa, tunnistetta tai tehtävätavoitteen sidontaa.
5. Tarkista käännöserä lähdettä vasten, validoi muuttujat ja JSON ja kokoa kielipaketit normaalilla rakennustyökalulla. Ota erä mukaan kattavuuslukuihin vasta, kun suomenkielinen teksti ja sen käyttöyhteys on tarkistettu. Merkitse kopioitu varateksti, puuttuva lähde ja tarkoituksella säilytetty erisnimi omiksi tapauksikseen.

Katso tekninen kartoitus ja ensimmäinen pelitesti [suomennoksen kehityssuunnitelmasta](docs/finnish-localization.md).
