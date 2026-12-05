# Mulgoren ensimmäinen suomennoserä

Pilotti alkaa Narachen leiristä ja seuraa taurendruidia ensimmäisten metsästystehtävien ja druidikouluttajan luo. Alla olevat käännökset ovat katselmointiversio. Käännökset perustuvat paikallisen katalogin englanninkieliseen tekstiin. Loitsujen ja paikannimien osalta sanamuoto on tarkistettu WoW Foreverin buildin `1.60.1.71309` englanninkielisestä viennistä.

## Aloitusalueen tehtävät

Otsikot ovat nimiehdotuksia. Tiivistelmät ja dialogi on tarkistettu omista lähdekentistään. Vastaanottodialogi ja tehtäväpäiväkirjan kuvaus ovat addonissa erillisiä kenttiä. Katalogiin vietäessä Verdant Noten vastaanottotekstin lopun rivinvaihto säilytetään.

### The Hunt Begins (747) — Metsästys alkaa

**Tiivistelmä.** Grull Hawkwind pyytää tuomaan Narachen leiriin 7 tasankojuoksijan sulkaa ja 7 palaa tasankojuoksijan lihaa.

**Kesken** · `2b3df2008d6ce3d49881`

```text
Kun tuot heimolle lihaa ja sulkia, otat ensimmäisen askeleen kohti sitä, että päällikkö tunnustaa sinut metsästäjäksi.
```

**Vastaanotto** · `9b9e8e23731b6990bd93`

```text
Sinussa on ainesta. Vielä näytät heimolle, mihin pystyt. Ehkä jo pian sinut toivotetaan tervetulleeksi Ukkosjyrkänteen suureen kaupunkiin. Sitä ennen sinun on kuitenkin näytettävä taitosi isälleni, päällikkö Hawkwindille.$b$bTäällä Punapilven ylätasangolla olemme ylpeitä metsästystaidoistamme. Me taurenit metsästämme sekä tarpeeseen että huviksemme. Lihavarastomme ovat käyneet vähiin, ja tarvitsemme sulkia vaatteisiin. Metsästä lähistön tasankojuoksijoita ja näytä taitosi täydentämällä kylän varastoja.
```

**Palautus** · `9e7e8aea4ed5e3f6329e`

```text
Narachen taurenit kiittävät sinua, $n. Sinussa on paljon ainesta.
```

### The Hunt Continues (750) — Metsästys jatkuu

**Tiivistelmä.** Grull Hawkwind pyytää tuomaan Narachen leiriin 10 vuoripuuman taljaa.

**Palautus** · `052bfcd86ab4be257913`

```text
Narachen taurenit kiittävät sinua näistä tarvikkeista, $n. Metsästystaidoillasi saat vielä varmasti osaksesi kunnioitusta Ukkosjyrkänteellä.
```

**Vastaanotto** · `423da588ee2072917527`

```text
Taitava taurenmetsästäjä tietää, ettei saalis ole pelkkä voitonmerkki. Tasankojen eläimet auttavat meitä selviytymään. Teet varmasti vaikutuksen vanhimpiin, jos tuot heille arvokkaita vuoripuuman taljoja. Puumia väijyy etelän kukkuloilla.$b$bLapsemme tarvitsevat vaatteita, ja telttamme kaipaavat paikkausta.
```

**Kesken** · `98708b998a5d1a33d035`

```text
Jos tuot heimolle taljoja, kerron anteliaisuudestasi isälleni, päällikkö Hawkwindille.
```

### Verdant Note (3094) — Vihreä viesti

**Tiivistelmä.** Lue Vihreä viesti ja puhu Gart Mistrunnerille Narachen leirissä.

**Kesken** · `0b68f9efb9f5e0b29029`

```text
Hyvä, että tulit. Esi-isiemme henget ovat käyneet levottomiksi kautta Mulgoren ja sen rajojen tuolla puolen. En osaa sanoa, miksi. Sinun tehtäväsi on aina oppia kuuntelemaan luonnon henkiä ja toimia niiden edustajana. Pidä se mielessäsi.
```

**Palautus** · `45a09bcff0d3cfb28a96`

```text
Vaikka meitä yhdistää sama side luontoon, älä odota yöhaltioilta lämmintä vastaanottoa. Ylpeys sumentaa yhä heidän katseensa, mutta se ei ole meidän huolemme. Keskity Maaäidin opetuksiin. Kun viisautesi karttuu, opetan sinulle kaiken, minkä tiedän.$B$BPoikkea luonani usein, $N. Saat nähdä, millaisia kykyjä Maaäiti suo hartaimmille seuraajilleen.
```

**Vastaanotto** · `5567b9a331774b70f991`

```text
Hetki sitten eräs sanansaattaja etsi sinua, $N. Taisi olla druidikouluttaja Gart, joka hänet lähetti. Jos tämä viesti on Gartilta, lukisin sen saman tien.
```

## Keräilytehtävien tavoiterivit

| Lähdenimi ja ID | Suomennos |
| --- | --- |
| Plainstrider Meat (4739) | Tasankojuoksijan liha |
| Plainstrider Feather (4740) | Tasankojuoksijan sulka |
| Mountain Cougar Pelt (4742) | Vuoripuuman talja |

Tavoiterivit käyttävät esineiden nimiä ja pelistä saatavia määriä. Ensimmäisen testin kuvakaappauksessa molemmat metsästystehtävän laskurit toimivat ja näyttivät esineiden englanninkieliset nimet. Toinen testiversio lisää niiden suomennokset ja saman tuen seuraavan metsästystehtävän taljalaskuriin.

## Ensimmäiset loitsut ja rotukyky

| Lähdenimi ja ID | Suomennos | Kuvaus | Aura | Loitsun aste tai tyyppi |
| --- | --- | --- | --- | --- |
| Wrath (5176) | Vihanpurkaus | `Aiheuttaa kohteelle $s1 pistettä luontovahinkoa.` | — | Taso 1 |
| Healing Touch (5185) | Parantava kosketus | `Palauttaa liittolaiselle $s1 terveyspistettä.` | — | Taso 1 |
| Mark of the Wild (1126) | Villin luonnon merkki | `Lisää liittolaisen panssaria $s1 pistettä. Kesto: $d.` | `Lisää panssaria $s1 pistettä.` | Taso 1 |
| Moonfire (8921) | Kuutuli | `Aiheuttaa viholliselle heti $s2 pistettä arkaanista vahinkoa ja lisäksi $o1 pistettä arkaanista vahinkoa. Lisävahingon kesto: $d.` | `$w1 pistettä arkaanista vahinkoa $t1 s välein.` | Taso 1 |
| Rejuvenation (774) | Virkistys | `Palauttaa kohteelle yhteensä $o1 terveyspistettä. Kesto: $d.` | `Palauttaa $s1 terveyspistettä $t1 s välein.` | Taso 1 |
| Entangling Roots (339) | Kietovat juuret | `Sitoo kohteen paikalleen ja aiheuttaa $o2 pistettä luontovahinkoa. Kesto: $d. Vahingon saaminen voi katkaista vaikutuksen. Voit pitää samanaikaisesti sidottuna $?s17245[enintään ${$17245m1+1} $lkohteen:kohdetta;][vain 1 kohteen].` | `Sidottu paikalleen. Aiheuttaa $w2 pistettä luontovahinkoa $t2 s välein.` | Taso 1 |
| War Stomp (20549) | Sotapolkaisu | `Tainnuttaa enintään $i vihollista $a1 jaardin säteellä. Kesto: $d.` | `Tainnutettu.` | Rotukyky |

## Alue, rotu ja luokka

| Lähdetietue | Suomennos |
| --- | --- |
| Mulgore, alue 215 ja kartta 1412 | Mulgore |
| Red Cloud Mesa, alue 220 | Punapilven ylätasanko |
| Camp Narache, alue 221 | Narachen leiri |
| Druid, luokka 11 | Druidi |
| Tauren, rotu 6 | Tauren |

Pelitestissä tarkistetaan, vastaavatko käännökset Narachessa näkyvää dialogia sekä loitsukirjan ja vihjetekstien lukemia. Entangling Rootsin ehdollinen kohderaja tarvitsee testin kummallakin ehdon haaralla.
