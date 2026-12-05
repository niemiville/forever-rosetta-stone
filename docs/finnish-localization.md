# Suomen kielen tuki Forever Rosetta Stonessa

Tavoitteena on kattava suomennos kaikille addonin tukemille teksteille sekä addonin omalle käyttöliittymälle. Alkuperäinen peliteksti näkyy addonin tukemalla rinnakkaisella esitystavalla. [Suomennosohje](../TRANSLATION_GUIDELINES.md) määrittelee kielen ja sanaston.

## Repositoryn rakenne

Kartoitus perustuu commitiin `cb74f872` (Forever Rosetta Stone 1.11.0). Gitissä on 115 673 numeroitua katalogitietuetta 26 tietuetyypissä. Yksi tietue voi sisältää monta kenttää, useita kieliä ja pelin käsittelysääntöjä. Tietueiden määrä kuvaa aineiston kokoa. Käännettävien kenttien ja yksilöllisten lähtötekstien määrät selviävät erikseen kattavuusraportista.

| Kohde | Omistaja repossa | Merkitys suomennokselle |
| --- | --- | --- |
| Tehtävät ja NPC-dialogi | [Tehtävät](../catalogs/quests), [NPC:t](../catalogs/npcs), [tehtäväpaneelit](../ForeverRosettaStone/quests) | Otsikot, tiivistelmät, kuvaukset, tuetut tavoitteet ja dialogi. Jokaisella dialogivaiheella on oma lähdekontekstinsa. |
| Esineet, loitsut, kyvyt ja muu pelisisältö | [Katalogit](../catalogs), [vihjetekstit](../ForeverRosettaStone/tooltips) | Katalogit omistavat nimet ja tekstimallit. Addon yhdistää mallin pelin ajantasaisiin arvoihin. |
| Kartta ja paikat | [Alueet](../catalogs/areas), [kartat](../catalogs/maps), [tehtävä- ja sijaintitiedot](../ForeverRosettaStone/quests/quest-data.lua) | Alue- ja UI-karttatunnisteet ovat eri tunnisteavaruuksia. Addon näyttää tunnettuja paikannimiä ja tuettuja merkintöjä kartalla ja minikartassa. Karttakuvan osaksi piirretyille teksteille ei ole tässä työnkulussa käännöspintaa. |
| Pelaajalle näkyvä addonin käyttöliittymä | [Kielitiedostot](../ForeverRosettaStone/locales), [tehtäväotsikot](../ForeverRosettaStone/quests/quest-data.lua), [asetukset](../ForeverRosettaStone/settings) | Omia otsikoita, ohjeita ja muotoja tulee sekä asiakas- että kohdekielestä. Esimerkiksi tehtäväpaneelin otsikot seuraavat kohdekieltä, asetusten tekstit pelin asiakaskieltä. |
| Kielivalinta ja toimitettava kielipaketti | [Kielimääritys](../catalogs/quests/metadata.json), [käännöstyökalujen kieliryhmät](../tools/catalogs/official_text.py), [rakennustyökalu](../tools/build/build-lua-database.py) | Katalogin määrityksestä syntyvät kielivalikkoon näkyvä nimi ja peliin ladattavat paketit. |

## Suomen kielen käyttöönotto

1. Lisää `fiFI` yhteisökieleksi ja nimeä se kielivalikossa *Suomi*. Tarkista katalogin kielimääritys, käännöstyökalujen kieliryhmät ja rakennustyökalun tuottama kielipaketti. Käytä ruotsia (`svSE`) mallina siitä, miten lisäkieli kytketään addoniin.
2. Lisää pilottiin tarvittavat kohdekieliset otsikot ja tekstimuodot niiden omiin lähdetiedostoihin. Tarkista erikseen vihjetekstien muodot, taivutus, lukumäärät ja otsikoiden pituus. Kattavaan käyttöliittymäsuomennokseen kuuluu myös asetusten kielivalinta, koska ne valitsevat tekstin tällä hetkellä pelin asiakaskielen perusteella.
3. Käännä rajattu pilotti, kokoa paketit, aja yksikkötestit ja tarkista käyttö pelissä. Kirjaa puuttuvat lähteet ja pinnat, joilla suomennos ei vielä näy. Laajenna erissä kohti kaikkia tuettuja sisältöjä. Käytä kattavuusraporttia puuttuvien kenttien etsimiseen ja kielentarkistusta sanaston sekä käännösten laadun arviointiin.

## Ensimmäinen pelitesti Mulgoressa

Testaa ensimmäiset Narachen leirin metsästystehtävät ja johdatus druidikouluttajalle. [Ensimmäinen suomennoserä](fi-mulgore-pilot.md) sisältää katselmoitavat käännökset.

| Sisältö | Katalogi ja tunnisteet | Pelissä tarkistettava |
| --- | --- | --- |
| The Hunt Begins, The Hunt Continues ja Verdant Note | `quests` 747, 750, 3094 | Tiivistelmä, NPC-dialogin vaiheet, alkuperäinen otsikko ja ajantasainen eteneminen. |
| Mulgore, Red Cloud Mesa, Camp Narache | `areas` 215, 220, 221 ja `maps` 1412 | Kartan ja minikartan nimien yhdenmukaisuus. |
| Grull Hawkwind ja Gart Mistrunner | `npcs` 2980, 3060 | Hahmon nimi säilyy, kun sen dialogi näytetään suomeksi. |
| Druidin ensimmäiset kyvyt ja War Stomp | `spells` 5176, 5185, 1126, 8921, 774, 339, 20549 | Nimet, kuvaukset, aurat ja muuttuvat arvot addonin tukemissa näkymissä. |

Tehtävien varsinaiset otsikko- ja kuvauskentät edellyttävät soveltuvaa lähdenäyttöä. Säilytä myös ero tiivistelmän ja pelin indeksoidun tavoiterivin välillä. Kun `fiFI` rekisteröidään, yhteiset vihjetekstimuodot ja esineluokkien nimikkeet kuuluvat addoniin lisättävän kohdekielen teknisiin tarkistuksiin.

Pilotti läpäisee pelitestin, kun *Suomi* on valittavissa, rajatut tekstit näkyvät oikeissa paneeleissa alkuperäisen rinnalla ja tavoitteiden lukemat sekä vihjetekstien arvot vastaavat pelitilannetta. Tarkista myös ääkköset, tekstin rivittyminen sekä kielenvaihto takaisin alkuperäiseen kohdekieleen. Käännöspuutteen kohdalla pelin oma teksti pysyy luettavana.

## Mulgoren tasot 1–12

Ensimmäinen laajennus kattaa Red Cloud Mesan ja Mulgoren jatkoreitin sekä taurendruidin tason 10 karhumuotoketjun. Tehtävärajaus perustuu QuestieDB:n Forever-versioon `a444a6418113ae0fce5d30c897674132e756ba1d`. Mukana ovat taurenille ja druidille soveltuvat, tasoille 1–12 sijoittuvat tehtävät sekä luokkaketjun muualle vievät vaiheet. Tason 12 kykyihin kuuluvat myös loitsujen tasoversiot, rotukyvyt ja asiaan liittyvät aura- ja laukaisuversiot.

Ensimmäisessä laajennuksessa on 64 tehtävätiivistelmää. Tehtäväkuvauksista 56 on täsmäytetty saman tehtävän varmennettuun vastaanottodialogiin. Tehtäväotsikot *Metsästys alkaa* ja *Vaatimaton tehtävä* on tarkistettu WoW Foreverin englanninkielisestä asiakasohjelman välimuistista, build 71309. Muut otsikkoehdotukset odottavat vastaavaa lähdevarmennusta. Esineiden, loitsujen ja karttanimien tarkistus käytti Wago-vientiä `1.60.1.71309`.

Suomi-valinta tuo käyttöön suomenkieliset addonin asetukset sekä tehtäväseurannan tekstin niillä riveillä, joille addon pystyy tunnistamaan lähteen ja turvallisesti näyttämään suomennoksen. Alueenvaihdon ilmoitus ja oman loitsun nimi loitsun aikana ovat uusia HUD-koeominaisuuksia. Näytä ne testissä tavallisella pelin käyttöliittymällä, kokeile loitsua myös taistelussa ja tarkista, että puuttuva tai pelin suojaama tieto jättää alkuperäisen näkymän näkyviin.
