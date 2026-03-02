module Data.TimeZone where

import Prelude

import Data.Enum (class Enum, class BoundedEnum, Cardinality(..), enumFromTo)
import Data.Maybe (Maybe(..))
import Control.Monad.Except (throwError)
import Foreign (ForeignError(..))
import Yoga.JSON (class ReadForeign, class WriteForeign, readImpl, writeImpl)

data TimeZone
  = Africa__Abidjan
  | Africa__Accra
  | Africa__Addis_Ababa
  | Africa__Algiers
  | Africa__Asmera
  | Africa__Bamako
  | Africa__Bangui
  | Africa__Banjul
  | Africa__Bissau
  | Africa__Blantyre
  | Africa__Brazzaville
  | Africa__Bujumbura
  | Africa__Cairo
  | Africa__Casablanca
  | Africa__Ceuta
  | Africa__Conakry
  | Africa__Dakar
  | Africa__Dar_es_Salaam
  | Africa__Djibouti
  | Africa__Douala
  | Africa__El_Aaiun
  | Africa__Freetown
  | Africa__Gaborone
  | Africa__Harare
  | Africa__Johannesburg
  | Africa__Juba
  | Africa__Kampala
  | Africa__Khartoum
  | Africa__Kigali
  | Africa__Kinshasa
  | Africa__Lagos
  | Africa__Libreville
  | Africa__Lome
  | Africa__Luanda
  | Africa__Lubumbashi
  | Africa__Lusaka
  | Africa__Malabo
  | Africa__Maputo
  | Africa__Maseru
  | Africa__Mbabane
  | Africa__Mogadishu
  | Africa__Monrovia
  | Africa__Nairobi
  | Africa__Ndjamena
  | Africa__Niamey
  | Africa__Nouakchott
  | Africa__Ouagadougou
  | Africa__Porto_Novo
  | Africa__Sao_Tome
  | Africa__Tripoli
  | Africa__Tunis
  | Africa__Windhoek
  | America__Adak
  | America__Anchorage
  | America__Anguilla
  | America__Antigua
  | America__Araguaina
  | America__Argentina__La_Rioja
  | America__Argentina__Rio_Gallegos
  | America__Argentina__Salta
  | America__Argentina__San_Juan
  | America__Argentina__San_Luis
  | America__Argentina__Tucuman
  | America__Argentina__Ushuaia
  | America__Aruba
  | America__Asuncion
  | America__Bahia
  | America__Bahia_Banderas
  | America__Barbados
  | America__Belem
  | America__Belize
  | America__Blanc_Sablon
  | America__Boa_Vista
  | America__Bogota
  | America__Boise
  | America__Buenos_Aires
  | America__Cambridge_Bay
  | America__Campo_Grande
  | America__Cancun
  | America__Caracas
  | America__Catamarca
  | America__Cayenne
  | America__Cayman
  | America__Chicago
  | America__Chihuahua
  | America__Ciudad_Juarez
  | America__Coral_Harbour
  | America__Cordoba
  | America__Costa_Rica
  | America__Coyhaique
  | America__Creston
  | America__Cuiaba
  | America__Curacao
  | America__Danmarkshavn
  | America__Dawson
  | America__Dawson_Creek
  | America__Denver
  | America__Detroit
  | America__Dominica
  | America__Edmonton
  | America__Eirunepe
  | America__El_Salvador
  | America__Fort_Nelson
  | America__Fortaleza
  | America__Glace_Bay
  | America__Godthab
  | America__Goose_Bay
  | America__Grand_Turk
  | America__Grenada
  | America__Guadeloupe
  | America__Guatemala
  | America__Guayaquil
  | America__Guyana
  | America__Halifax
  | America__Havana
  | America__Hermosillo
  | America__Indiana__Knox
  | America__Indiana__Marengo
  | America__Indiana__Petersburg
  | America__Indiana__Tell_City
  | America__Indiana__Vevay
  | America__Indiana__Vincennes
  | America__Indiana__Winamac
  | America__Indianapolis
  | America__Inuvik
  | America__Iqaluit
  | America__Jamaica
  | America__Jujuy
  | America__Juneau
  | America__Kentucky__Monticello
  | America__Kralendijk
  | America__La_Paz
  | America__Lima
  | America__Los_Angeles
  | America__Louisville
  | America__Lower_Princes
  | America__Maceio
  | America__Managua
  | America__Manaus
  | America__Marigot
  | America__Martinique
  | America__Matamoros
  | America__Mazatlan
  | America__Mendoza
  | America__Menominee
  | America__Merida
  | America__Metlakatla
  | America__Mexico_City
  | America__Miquelon
  | America__Moncton
  | America__Monterrey
  | America__Montevideo
  | America__Montserrat
  | America__Nassau
  | America__New_York
  | America__Nome
  | America__Noronha
  | America__North_Dakota__Beulah
  | America__North_Dakota__Center
  | America__North_Dakota__New_Salem
  | America__Ojinaga
  | America__Panama
  | America__Paramaribo
  | America__Phoenix
  | America__Port_au_Prince
  | America__Port_of_Spain
  | America__Porto_Velho
  | America__Puerto_Rico
  | America__Punta_Arenas
  | America__Rankin_Inlet
  | America__Recife
  | America__Regina
  | America__Resolute
  | America__Rio_Branco
  | America__Santarem
  | America__Santiago
  | America__Santo_Domingo
  | America__Sao_Paulo
  | America__Scoresbysund
  | America__Sitka
  | America__St_Barthelemy
  | America__St_Johns
  | America__St_Kitts
  | America__St_Lucia
  | America__St_Thomas
  | America__St_Vincent
  | America__Swift_Current
  | America__Tegucigalpa
  | America__Thule
  | America__Tijuana
  | America__Toronto
  | America__Tortola
  | America__Vancouver
  | America__Whitehorse
  | America__Winnipeg
  | America__Yakutat
  | Antarctica__Casey
  | Antarctica__Davis
  | Antarctica__DumontDUrville
  | Antarctica__Macquarie
  | Antarctica__Mawson
  | Antarctica__McMurdo
  | Antarctica__Palmer
  | Antarctica__Rothera
  | Antarctica__Syowa
  | Antarctica__Troll
  | Antarctica__Vostok
  | Arctic__Longyearbyen
  | Asia__Aden
  | Asia__Almaty
  | Asia__Amman
  | Asia__Anadyr
  | Asia__Aqtau
  | Asia__Aqtobe
  | Asia__Ashgabat
  | Asia__Atyrau
  | Asia__Baghdad
  | Asia__Bahrain
  | Asia__Baku
  | Asia__Bangkok
  | Asia__Barnaul
  | Asia__Beirut
  | Asia__Bishkek
  | Asia__Brunei
  | Asia__Calcutta
  | Asia__Chita
  | Asia__Colombo
  | Asia__Damascus
  | Asia__Dhaka
  | Asia__Dili
  | Asia__Dubai
  | Asia__Dushanbe
  | Asia__Famagusta
  | Asia__Gaza
  | Asia__Hebron
  | Asia__Hong_Kong
  | Asia__Hovd
  | Asia__Irkutsk
  | Asia__Jakarta
  | Asia__Jayapura
  | Asia__Jerusalem
  | Asia__Kabul
  | Asia__Kamchatka
  | Asia__Karachi
  | Asia__Katmandu
  | Asia__Khandyga
  | Asia__Krasnoyarsk
  | Asia__Kuala_Lumpur
  | Asia__Kuching
  | Asia__Kuwait
  | Asia__Macau
  | Asia__Magadan
  | Asia__Makassar
  | Asia__Manila
  | Asia__Muscat
  | Asia__Nicosia
  | Asia__Novokuznetsk
  | Asia__Novosibirsk
  | Asia__Omsk
  | Asia__Oral
  | Asia__Phnom_Penh
  | Asia__Pontianak
  | Asia__Pyongyang
  | Asia__Qatar
  | Asia__Qostanay
  | Asia__Qyzylorda
  | Asia__Rangoon
  | Asia__Riyadh
  | Asia__Saigon
  | Asia__Sakhalin
  | Asia__Samarkand
  | Asia__Seoul
  | Asia__Shanghai
  | Asia__Singapore
  | Asia__Srednekolymsk
  | Asia__Taipei
  | Asia__Tashkent
  | Asia__Tbilisi
  | Asia__Tehran
  | Asia__Thimphu
  | Asia__Tokyo
  | Asia__Tomsk
  | Asia__Ulaanbaatar
  | Asia__Urumqi
  | Asia__Ust_Nera
  | Asia__Vientiane
  | Asia__Vladivostok
  | Asia__Yakutsk
  | Asia__Yekaterinburg
  | Asia__Yerevan
  | Atlantic__Azores
  | Atlantic__Bermuda
  | Atlantic__Canary
  | Atlantic__Cape_Verde
  | Atlantic__Faeroe
  | Atlantic__Madeira
  | Atlantic__Reykjavik
  | Atlantic__South_Georgia
  | Atlantic__St_Helena
  | Atlantic__Stanley
  | Australia__Adelaide
  | Australia__Brisbane
  | Australia__Broken_Hill
  | Australia__Darwin
  | Australia__Eucla
  | Australia__Hobart
  | Australia__Lindeman
  | Australia__Lord_Howe
  | Australia__Melbourne
  | Australia__Perth
  | Australia__Sydney
  | Europe__Amsterdam
  | Europe__Andorra
  | Europe__Astrakhan
  | Europe__Athens
  | Europe__Belgrade
  | Europe__Berlin
  | Europe__Bratislava
  | Europe__Brussels
  | Europe__Bucharest
  | Europe__Budapest
  | Europe__Busingen
  | Europe__Chisinau
  | Europe__Copenhagen
  | Europe__Dublin
  | Europe__Gibraltar
  | Europe__Guernsey
  | Europe__Helsinki
  | Europe__Isle_of_Man
  | Europe__Istanbul
  | Europe__Jersey
  | Europe__Kaliningrad
  | Europe__Kiev
  | Europe__Kirov
  | Europe__Lisbon
  | Europe__Ljubljana
  | Europe__London
  | Europe__Luxembourg
  | Europe__Madrid
  | Europe__Malta
  | Europe__Mariehamn
  | Europe__Minsk
  | Europe__Monaco
  | Europe__Moscow
  | Europe__Oslo
  | Europe__Paris
  | Europe__Podgorica
  | Europe__Prague
  | Europe__Riga
  | Europe__Rome
  | Europe__Samara
  | Europe__San_Marino
  | Europe__Sarajevo
  | Europe__Saratov
  | Europe__Simferopol
  | Europe__Skopje
  | Europe__Sofia
  | Europe__Stockholm
  | Europe__Tallinn
  | Europe__Tirane
  | Europe__Ulyanovsk
  | Europe__Vaduz
  | Europe__Vatican
  | Europe__Vienna
  | Europe__Vilnius
  | Europe__Volgograd
  | Europe__Warsaw
  | Europe__Zagreb
  | Europe__Zurich
  | Indian__Antananarivo
  | Indian__Chagos
  | Indian__Christmas
  | Indian__Cocos
  | Indian__Comoro
  | Indian__Kerguelen
  | Indian__Mahe
  | Indian__Maldives
  | Indian__Mauritius
  | Indian__Mayotte
  | Indian__Reunion
  | Pacific__Apia
  | Pacific__Auckland
  | Pacific__Bougainville
  | Pacific__Chatham
  | Pacific__Easter
  | Pacific__Efate
  | Pacific__Enderbury
  | Pacific__Fakaofo
  | Pacific__Fiji
  | Pacific__Funafuti
  | Pacific__Galapagos
  | Pacific__Gambier
  | Pacific__Guadalcanal
  | Pacific__Guam
  | Pacific__Honolulu
  | Pacific__Kiritimati
  | Pacific__Kosrae
  | Pacific__Kwajalein
  | Pacific__Majuro
  | Pacific__Marquesas
  | Pacific__Midway
  | Pacific__Nauru
  | Pacific__Niue
  | Pacific__Norfolk
  | Pacific__Noumea
  | Pacific__Pago_Pago
  | Pacific__Palau
  | Pacific__Pitcairn
  | Pacific__Ponape
  | Pacific__Port_Moresby
  | Pacific__Rarotonga
  | Pacific__Saipan
  | Pacific__Tahiti
  | Pacific__Tarawa
  | Pacific__Tongatapu
  | Pacific__Truk
  | Pacific__Wake
  | Pacific__Wallis
  | Etc__UTC
  | Etc__GMT
  | UTC

derive instance Eq TimeZone
derive instance Ord TimeZone

instance Show TimeZone where
  show = toString

instance Bounded TimeZone where
  bottom = Africa__Abidjan
  top = UTC

instance Enum TimeZone where
  succ = case _ of
    Africa__Abidjan -> Just Africa__Accra
    Africa__Accra -> Just Africa__Addis_Ababa
    Africa__Addis_Ababa -> Just Africa__Algiers
    Africa__Algiers -> Just Africa__Asmera
    Africa__Asmera -> Just Africa__Bamako
    Africa__Bamako -> Just Africa__Bangui
    Africa__Bangui -> Just Africa__Banjul
    Africa__Banjul -> Just Africa__Bissau
    Africa__Bissau -> Just Africa__Blantyre
    Africa__Blantyre -> Just Africa__Brazzaville
    Africa__Brazzaville -> Just Africa__Bujumbura
    Africa__Bujumbura -> Just Africa__Cairo
    Africa__Cairo -> Just Africa__Casablanca
    Africa__Casablanca -> Just Africa__Ceuta
    Africa__Ceuta -> Just Africa__Conakry
    Africa__Conakry -> Just Africa__Dakar
    Africa__Dakar -> Just Africa__Dar_es_Salaam
    Africa__Dar_es_Salaam -> Just Africa__Djibouti
    Africa__Djibouti -> Just Africa__Douala
    Africa__Douala -> Just Africa__El_Aaiun
    Africa__El_Aaiun -> Just Africa__Freetown
    Africa__Freetown -> Just Africa__Gaborone
    Africa__Gaborone -> Just Africa__Harare
    Africa__Harare -> Just Africa__Johannesburg
    Africa__Johannesburg -> Just Africa__Juba
    Africa__Juba -> Just Africa__Kampala
    Africa__Kampala -> Just Africa__Khartoum
    Africa__Khartoum -> Just Africa__Kigali
    Africa__Kigali -> Just Africa__Kinshasa
    Africa__Kinshasa -> Just Africa__Lagos
    Africa__Lagos -> Just Africa__Libreville
    Africa__Libreville -> Just Africa__Lome
    Africa__Lome -> Just Africa__Luanda
    Africa__Luanda -> Just Africa__Lubumbashi
    Africa__Lubumbashi -> Just Africa__Lusaka
    Africa__Lusaka -> Just Africa__Malabo
    Africa__Malabo -> Just Africa__Maputo
    Africa__Maputo -> Just Africa__Maseru
    Africa__Maseru -> Just Africa__Mbabane
    Africa__Mbabane -> Just Africa__Mogadishu
    Africa__Mogadishu -> Just Africa__Monrovia
    Africa__Monrovia -> Just Africa__Nairobi
    Africa__Nairobi -> Just Africa__Ndjamena
    Africa__Ndjamena -> Just Africa__Niamey
    Africa__Niamey -> Just Africa__Nouakchott
    Africa__Nouakchott -> Just Africa__Ouagadougou
    Africa__Ouagadougou -> Just Africa__Porto_Novo
    Africa__Porto_Novo -> Just Africa__Sao_Tome
    Africa__Sao_Tome -> Just Africa__Tripoli
    Africa__Tripoli -> Just Africa__Tunis
    Africa__Tunis -> Just Africa__Windhoek
    Africa__Windhoek -> Just America__Adak
    America__Adak -> Just America__Anchorage
    America__Anchorage -> Just America__Anguilla
    America__Anguilla -> Just America__Antigua
    America__Antigua -> Just America__Araguaina
    America__Araguaina -> Just America__Argentina__La_Rioja
    America__Argentina__La_Rioja -> Just America__Argentina__Rio_Gallegos
    America__Argentina__Rio_Gallegos -> Just America__Argentina__Salta
    America__Argentina__Salta -> Just America__Argentina__San_Juan
    America__Argentina__San_Juan -> Just America__Argentina__San_Luis
    America__Argentina__San_Luis -> Just America__Argentina__Tucuman
    America__Argentina__Tucuman -> Just America__Argentina__Ushuaia
    America__Argentina__Ushuaia -> Just America__Aruba
    America__Aruba -> Just America__Asuncion
    America__Asuncion -> Just America__Bahia
    America__Bahia -> Just America__Bahia_Banderas
    America__Bahia_Banderas -> Just America__Barbados
    America__Barbados -> Just America__Belem
    America__Belem -> Just America__Belize
    America__Belize -> Just America__Blanc_Sablon
    America__Blanc_Sablon -> Just America__Boa_Vista
    America__Boa_Vista -> Just America__Bogota
    America__Bogota -> Just America__Boise
    America__Boise -> Just America__Buenos_Aires
    America__Buenos_Aires -> Just America__Cambridge_Bay
    America__Cambridge_Bay -> Just America__Campo_Grande
    America__Campo_Grande -> Just America__Cancun
    America__Cancun -> Just America__Caracas
    America__Caracas -> Just America__Catamarca
    America__Catamarca -> Just America__Cayenne
    America__Cayenne -> Just America__Cayman
    America__Cayman -> Just America__Chicago
    America__Chicago -> Just America__Chihuahua
    America__Chihuahua -> Just America__Ciudad_Juarez
    America__Ciudad_Juarez -> Just America__Coral_Harbour
    America__Coral_Harbour -> Just America__Cordoba
    America__Cordoba -> Just America__Costa_Rica
    America__Costa_Rica -> Just America__Coyhaique
    America__Coyhaique -> Just America__Creston
    America__Creston -> Just America__Cuiaba
    America__Cuiaba -> Just America__Curacao
    America__Curacao -> Just America__Danmarkshavn
    America__Danmarkshavn -> Just America__Dawson
    America__Dawson -> Just America__Dawson_Creek
    America__Dawson_Creek -> Just America__Denver
    America__Denver -> Just America__Detroit
    America__Detroit -> Just America__Dominica
    America__Dominica -> Just America__Edmonton
    America__Edmonton -> Just America__Eirunepe
    America__Eirunepe -> Just America__El_Salvador
    America__El_Salvador -> Just America__Fort_Nelson
    America__Fort_Nelson -> Just America__Fortaleza
    America__Fortaleza -> Just America__Glace_Bay
    America__Glace_Bay -> Just America__Godthab
    America__Godthab -> Just America__Goose_Bay
    America__Goose_Bay -> Just America__Grand_Turk
    America__Grand_Turk -> Just America__Grenada
    America__Grenada -> Just America__Guadeloupe
    America__Guadeloupe -> Just America__Guatemala
    America__Guatemala -> Just America__Guayaquil
    America__Guayaquil -> Just America__Guyana
    America__Guyana -> Just America__Halifax
    America__Halifax -> Just America__Havana
    America__Havana -> Just America__Hermosillo
    America__Hermosillo -> Just America__Indiana__Knox
    America__Indiana__Knox -> Just America__Indiana__Marengo
    America__Indiana__Marengo -> Just America__Indiana__Petersburg
    America__Indiana__Petersburg -> Just America__Indiana__Tell_City
    America__Indiana__Tell_City -> Just America__Indiana__Vevay
    America__Indiana__Vevay -> Just America__Indiana__Vincennes
    America__Indiana__Vincennes -> Just America__Indiana__Winamac
    America__Indiana__Winamac -> Just America__Indianapolis
    America__Indianapolis -> Just America__Inuvik
    America__Inuvik -> Just America__Iqaluit
    America__Iqaluit -> Just America__Jamaica
    America__Jamaica -> Just America__Jujuy
    America__Jujuy -> Just America__Juneau
    America__Juneau -> Just America__Kentucky__Monticello
    America__Kentucky__Monticello -> Just America__Kralendijk
    America__Kralendijk -> Just America__La_Paz
    America__La_Paz -> Just America__Lima
    America__Lima -> Just America__Los_Angeles
    America__Los_Angeles -> Just America__Louisville
    America__Louisville -> Just America__Lower_Princes
    America__Lower_Princes -> Just America__Maceio
    America__Maceio -> Just America__Managua
    America__Managua -> Just America__Manaus
    America__Manaus -> Just America__Marigot
    America__Marigot -> Just America__Martinique
    America__Martinique -> Just America__Matamoros
    America__Matamoros -> Just America__Mazatlan
    America__Mazatlan -> Just America__Mendoza
    America__Mendoza -> Just America__Menominee
    America__Menominee -> Just America__Merida
    America__Merida -> Just America__Metlakatla
    America__Metlakatla -> Just America__Mexico_City
    America__Mexico_City -> Just America__Miquelon
    America__Miquelon -> Just America__Moncton
    America__Moncton -> Just America__Monterrey
    America__Monterrey -> Just America__Montevideo
    America__Montevideo -> Just America__Montserrat
    America__Montserrat -> Just America__Nassau
    America__Nassau -> Just America__New_York
    America__New_York -> Just America__Nome
    America__Nome -> Just America__Noronha
    America__Noronha -> Just America__North_Dakota__Beulah
    America__North_Dakota__Beulah -> Just America__North_Dakota__Center
    America__North_Dakota__Center -> Just America__North_Dakota__New_Salem
    America__North_Dakota__New_Salem -> Just America__Ojinaga
    America__Ojinaga -> Just America__Panama
    America__Panama -> Just America__Paramaribo
    America__Paramaribo -> Just America__Phoenix
    America__Phoenix -> Just America__Port_au_Prince
    America__Port_au_Prince -> Just America__Port_of_Spain
    America__Port_of_Spain -> Just America__Porto_Velho
    America__Porto_Velho -> Just America__Puerto_Rico
    America__Puerto_Rico -> Just America__Punta_Arenas
    America__Punta_Arenas -> Just America__Rankin_Inlet
    America__Rankin_Inlet -> Just America__Recife
    America__Recife -> Just America__Regina
    America__Regina -> Just America__Resolute
    America__Resolute -> Just America__Rio_Branco
    America__Rio_Branco -> Just America__Santarem
    America__Santarem -> Just America__Santiago
    America__Santiago -> Just America__Santo_Domingo
    America__Santo_Domingo -> Just America__Sao_Paulo
    America__Sao_Paulo -> Just America__Scoresbysund
    America__Scoresbysund -> Just America__Sitka
    America__Sitka -> Just America__St_Barthelemy
    America__St_Barthelemy -> Just America__St_Johns
    America__St_Johns -> Just America__St_Kitts
    America__St_Kitts -> Just America__St_Lucia
    America__St_Lucia -> Just America__St_Thomas
    America__St_Thomas -> Just America__St_Vincent
    America__St_Vincent -> Just America__Swift_Current
    America__Swift_Current -> Just America__Tegucigalpa
    America__Tegucigalpa -> Just America__Thule
    America__Thule -> Just America__Tijuana
    America__Tijuana -> Just America__Toronto
    America__Toronto -> Just America__Tortola
    America__Tortola -> Just America__Vancouver
    America__Vancouver -> Just America__Whitehorse
    America__Whitehorse -> Just America__Winnipeg
    America__Winnipeg -> Just America__Yakutat
    America__Yakutat -> Just Antarctica__Casey
    Antarctica__Casey -> Just Antarctica__Davis
    Antarctica__Davis -> Just Antarctica__DumontDUrville
    Antarctica__DumontDUrville -> Just Antarctica__Macquarie
    Antarctica__Macquarie -> Just Antarctica__Mawson
    Antarctica__Mawson -> Just Antarctica__McMurdo
    Antarctica__McMurdo -> Just Antarctica__Palmer
    Antarctica__Palmer -> Just Antarctica__Rothera
    Antarctica__Rothera -> Just Antarctica__Syowa
    Antarctica__Syowa -> Just Antarctica__Troll
    Antarctica__Troll -> Just Antarctica__Vostok
    Antarctica__Vostok -> Just Arctic__Longyearbyen
    Arctic__Longyearbyen -> Just Asia__Aden
    Asia__Aden -> Just Asia__Almaty
    Asia__Almaty -> Just Asia__Amman
    Asia__Amman -> Just Asia__Anadyr
    Asia__Anadyr -> Just Asia__Aqtau
    Asia__Aqtau -> Just Asia__Aqtobe
    Asia__Aqtobe -> Just Asia__Ashgabat
    Asia__Ashgabat -> Just Asia__Atyrau
    Asia__Atyrau -> Just Asia__Baghdad
    Asia__Baghdad -> Just Asia__Bahrain
    Asia__Bahrain -> Just Asia__Baku
    Asia__Baku -> Just Asia__Bangkok
    Asia__Bangkok -> Just Asia__Barnaul
    Asia__Barnaul -> Just Asia__Beirut
    Asia__Beirut -> Just Asia__Bishkek
    Asia__Bishkek -> Just Asia__Brunei
    Asia__Brunei -> Just Asia__Calcutta
    Asia__Calcutta -> Just Asia__Chita
    Asia__Chita -> Just Asia__Colombo
    Asia__Colombo -> Just Asia__Damascus
    Asia__Damascus -> Just Asia__Dhaka
    Asia__Dhaka -> Just Asia__Dili
    Asia__Dili -> Just Asia__Dubai
    Asia__Dubai -> Just Asia__Dushanbe
    Asia__Dushanbe -> Just Asia__Famagusta
    Asia__Famagusta -> Just Asia__Gaza
    Asia__Gaza -> Just Asia__Hebron
    Asia__Hebron -> Just Asia__Hong_Kong
    Asia__Hong_Kong -> Just Asia__Hovd
    Asia__Hovd -> Just Asia__Irkutsk
    Asia__Irkutsk -> Just Asia__Jakarta
    Asia__Jakarta -> Just Asia__Jayapura
    Asia__Jayapura -> Just Asia__Jerusalem
    Asia__Jerusalem -> Just Asia__Kabul
    Asia__Kabul -> Just Asia__Kamchatka
    Asia__Kamchatka -> Just Asia__Karachi
    Asia__Karachi -> Just Asia__Katmandu
    Asia__Katmandu -> Just Asia__Khandyga
    Asia__Khandyga -> Just Asia__Krasnoyarsk
    Asia__Krasnoyarsk -> Just Asia__Kuala_Lumpur
    Asia__Kuala_Lumpur -> Just Asia__Kuching
    Asia__Kuching -> Just Asia__Kuwait
    Asia__Kuwait -> Just Asia__Macau
    Asia__Macau -> Just Asia__Magadan
    Asia__Magadan -> Just Asia__Makassar
    Asia__Makassar -> Just Asia__Manila
    Asia__Manila -> Just Asia__Muscat
    Asia__Muscat -> Just Asia__Nicosia
    Asia__Nicosia -> Just Asia__Novokuznetsk
    Asia__Novokuznetsk -> Just Asia__Novosibirsk
    Asia__Novosibirsk -> Just Asia__Omsk
    Asia__Omsk -> Just Asia__Oral
    Asia__Oral -> Just Asia__Phnom_Penh
    Asia__Phnom_Penh -> Just Asia__Pontianak
    Asia__Pontianak -> Just Asia__Pyongyang
    Asia__Pyongyang -> Just Asia__Qatar
    Asia__Qatar -> Just Asia__Qostanay
    Asia__Qostanay -> Just Asia__Qyzylorda
    Asia__Qyzylorda -> Just Asia__Rangoon
    Asia__Rangoon -> Just Asia__Riyadh
    Asia__Riyadh -> Just Asia__Saigon
    Asia__Saigon -> Just Asia__Sakhalin
    Asia__Sakhalin -> Just Asia__Samarkand
    Asia__Samarkand -> Just Asia__Seoul
    Asia__Seoul -> Just Asia__Shanghai
    Asia__Shanghai -> Just Asia__Singapore
    Asia__Singapore -> Just Asia__Srednekolymsk
    Asia__Srednekolymsk -> Just Asia__Taipei
    Asia__Taipei -> Just Asia__Tashkent
    Asia__Tashkent -> Just Asia__Tbilisi
    Asia__Tbilisi -> Just Asia__Tehran
    Asia__Tehran -> Just Asia__Thimphu
    Asia__Thimphu -> Just Asia__Tokyo
    Asia__Tokyo -> Just Asia__Tomsk
    Asia__Tomsk -> Just Asia__Ulaanbaatar
    Asia__Ulaanbaatar -> Just Asia__Urumqi
    Asia__Urumqi -> Just Asia__Ust_Nera
    Asia__Ust_Nera -> Just Asia__Vientiane
    Asia__Vientiane -> Just Asia__Vladivostok
    Asia__Vladivostok -> Just Asia__Yakutsk
    Asia__Yakutsk -> Just Asia__Yekaterinburg
    Asia__Yekaterinburg -> Just Asia__Yerevan
    Asia__Yerevan -> Just Atlantic__Azores
    Atlantic__Azores -> Just Atlantic__Bermuda
    Atlantic__Bermuda -> Just Atlantic__Canary
    Atlantic__Canary -> Just Atlantic__Cape_Verde
    Atlantic__Cape_Verde -> Just Atlantic__Faeroe
    Atlantic__Faeroe -> Just Atlantic__Madeira
    Atlantic__Madeira -> Just Atlantic__Reykjavik
    Atlantic__Reykjavik -> Just Atlantic__South_Georgia
    Atlantic__South_Georgia -> Just Atlantic__St_Helena
    Atlantic__St_Helena -> Just Atlantic__Stanley
    Atlantic__Stanley -> Just Australia__Adelaide
    Australia__Adelaide -> Just Australia__Brisbane
    Australia__Brisbane -> Just Australia__Broken_Hill
    Australia__Broken_Hill -> Just Australia__Darwin
    Australia__Darwin -> Just Australia__Eucla
    Australia__Eucla -> Just Australia__Hobart
    Australia__Hobart -> Just Australia__Lindeman
    Australia__Lindeman -> Just Australia__Lord_Howe
    Australia__Lord_Howe -> Just Australia__Melbourne
    Australia__Melbourne -> Just Australia__Perth
    Australia__Perth -> Just Australia__Sydney
    Australia__Sydney -> Just Europe__Amsterdam
    Europe__Amsterdam -> Just Europe__Andorra
    Europe__Andorra -> Just Europe__Astrakhan
    Europe__Astrakhan -> Just Europe__Athens
    Europe__Athens -> Just Europe__Belgrade
    Europe__Belgrade -> Just Europe__Berlin
    Europe__Berlin -> Just Europe__Bratislava
    Europe__Bratislava -> Just Europe__Brussels
    Europe__Brussels -> Just Europe__Bucharest
    Europe__Bucharest -> Just Europe__Budapest
    Europe__Budapest -> Just Europe__Busingen
    Europe__Busingen -> Just Europe__Chisinau
    Europe__Chisinau -> Just Europe__Copenhagen
    Europe__Copenhagen -> Just Europe__Dublin
    Europe__Dublin -> Just Europe__Gibraltar
    Europe__Gibraltar -> Just Europe__Guernsey
    Europe__Guernsey -> Just Europe__Helsinki
    Europe__Helsinki -> Just Europe__Isle_of_Man
    Europe__Isle_of_Man -> Just Europe__Istanbul
    Europe__Istanbul -> Just Europe__Jersey
    Europe__Jersey -> Just Europe__Kaliningrad
    Europe__Kaliningrad -> Just Europe__Kiev
    Europe__Kiev -> Just Europe__Kirov
    Europe__Kirov -> Just Europe__Lisbon
    Europe__Lisbon -> Just Europe__Ljubljana
    Europe__Ljubljana -> Just Europe__London
    Europe__London -> Just Europe__Luxembourg
    Europe__Luxembourg -> Just Europe__Madrid
    Europe__Madrid -> Just Europe__Malta
    Europe__Malta -> Just Europe__Mariehamn
    Europe__Mariehamn -> Just Europe__Minsk
    Europe__Minsk -> Just Europe__Monaco
    Europe__Monaco -> Just Europe__Moscow
    Europe__Moscow -> Just Europe__Oslo
    Europe__Oslo -> Just Europe__Paris
    Europe__Paris -> Just Europe__Podgorica
    Europe__Podgorica -> Just Europe__Prague
    Europe__Prague -> Just Europe__Riga
    Europe__Riga -> Just Europe__Rome
    Europe__Rome -> Just Europe__Samara
    Europe__Samara -> Just Europe__San_Marino
    Europe__San_Marino -> Just Europe__Sarajevo
    Europe__Sarajevo -> Just Europe__Saratov
    Europe__Saratov -> Just Europe__Simferopol
    Europe__Simferopol -> Just Europe__Skopje
    Europe__Skopje -> Just Europe__Sofia
    Europe__Sofia -> Just Europe__Stockholm
    Europe__Stockholm -> Just Europe__Tallinn
    Europe__Tallinn -> Just Europe__Tirane
    Europe__Tirane -> Just Europe__Ulyanovsk
    Europe__Ulyanovsk -> Just Europe__Vaduz
    Europe__Vaduz -> Just Europe__Vatican
    Europe__Vatican -> Just Europe__Vienna
    Europe__Vienna -> Just Europe__Vilnius
    Europe__Vilnius -> Just Europe__Volgograd
    Europe__Volgograd -> Just Europe__Warsaw
    Europe__Warsaw -> Just Europe__Zagreb
    Europe__Zagreb -> Just Europe__Zurich
    Europe__Zurich -> Just Indian__Antananarivo
    Indian__Antananarivo -> Just Indian__Chagos
    Indian__Chagos -> Just Indian__Christmas
    Indian__Christmas -> Just Indian__Cocos
    Indian__Cocos -> Just Indian__Comoro
    Indian__Comoro -> Just Indian__Kerguelen
    Indian__Kerguelen -> Just Indian__Mahe
    Indian__Mahe -> Just Indian__Maldives
    Indian__Maldives -> Just Indian__Mauritius
    Indian__Mauritius -> Just Indian__Mayotte
    Indian__Mayotte -> Just Indian__Reunion
    Indian__Reunion -> Just Pacific__Apia
    Pacific__Apia -> Just Pacific__Auckland
    Pacific__Auckland -> Just Pacific__Bougainville
    Pacific__Bougainville -> Just Pacific__Chatham
    Pacific__Chatham -> Just Pacific__Easter
    Pacific__Easter -> Just Pacific__Efate
    Pacific__Efate -> Just Pacific__Enderbury
    Pacific__Enderbury -> Just Pacific__Fakaofo
    Pacific__Fakaofo -> Just Pacific__Fiji
    Pacific__Fiji -> Just Pacific__Funafuti
    Pacific__Funafuti -> Just Pacific__Galapagos
    Pacific__Galapagos -> Just Pacific__Gambier
    Pacific__Gambier -> Just Pacific__Guadalcanal
    Pacific__Guadalcanal -> Just Pacific__Guam
    Pacific__Guam -> Just Pacific__Honolulu
    Pacific__Honolulu -> Just Pacific__Kiritimati
    Pacific__Kiritimati -> Just Pacific__Kosrae
    Pacific__Kosrae -> Just Pacific__Kwajalein
    Pacific__Kwajalein -> Just Pacific__Majuro
    Pacific__Majuro -> Just Pacific__Marquesas
    Pacific__Marquesas -> Just Pacific__Midway
    Pacific__Midway -> Just Pacific__Nauru
    Pacific__Nauru -> Just Pacific__Niue
    Pacific__Niue -> Just Pacific__Norfolk
    Pacific__Norfolk -> Just Pacific__Noumea
    Pacific__Noumea -> Just Pacific__Pago_Pago
    Pacific__Pago_Pago -> Just Pacific__Palau
    Pacific__Palau -> Just Pacific__Pitcairn
    Pacific__Pitcairn -> Just Pacific__Ponape
    Pacific__Ponape -> Just Pacific__Port_Moresby
    Pacific__Port_Moresby -> Just Pacific__Rarotonga
    Pacific__Rarotonga -> Just Pacific__Saipan
    Pacific__Saipan -> Just Pacific__Tahiti
    Pacific__Tahiti -> Just Pacific__Tarawa
    Pacific__Tarawa -> Just Pacific__Tongatapu
    Pacific__Tongatapu -> Just Pacific__Truk
    Pacific__Truk -> Just Pacific__Wake
    Pacific__Wake -> Just Pacific__Wallis
    Pacific__Wallis -> Just Etc__UTC
    Etc__UTC -> Just Etc__GMT
    Etc__GMT -> Just UTC
    UTC -> Nothing
  pred = case _ of
    Africa__Abidjan -> Nothing
    Africa__Accra -> Just Africa__Abidjan
    Africa__Addis_Ababa -> Just Africa__Accra
    Africa__Algiers -> Just Africa__Addis_Ababa
    Africa__Asmera -> Just Africa__Algiers
    Africa__Bamako -> Just Africa__Asmera
    Africa__Bangui -> Just Africa__Bamako
    Africa__Banjul -> Just Africa__Bangui
    Africa__Bissau -> Just Africa__Banjul
    Africa__Blantyre -> Just Africa__Bissau
    Africa__Brazzaville -> Just Africa__Blantyre
    Africa__Bujumbura -> Just Africa__Brazzaville
    Africa__Cairo -> Just Africa__Bujumbura
    Africa__Casablanca -> Just Africa__Cairo
    Africa__Ceuta -> Just Africa__Casablanca
    Africa__Conakry -> Just Africa__Ceuta
    Africa__Dakar -> Just Africa__Conakry
    Africa__Dar_es_Salaam -> Just Africa__Dakar
    Africa__Djibouti -> Just Africa__Dar_es_Salaam
    Africa__Douala -> Just Africa__Djibouti
    Africa__El_Aaiun -> Just Africa__Douala
    Africa__Freetown -> Just Africa__El_Aaiun
    Africa__Gaborone -> Just Africa__Freetown
    Africa__Harare -> Just Africa__Gaborone
    Africa__Johannesburg -> Just Africa__Harare
    Africa__Juba -> Just Africa__Johannesburg
    Africa__Kampala -> Just Africa__Juba
    Africa__Khartoum -> Just Africa__Kampala
    Africa__Kigali -> Just Africa__Khartoum
    Africa__Kinshasa -> Just Africa__Kigali
    Africa__Lagos -> Just Africa__Kinshasa
    Africa__Libreville -> Just Africa__Lagos
    Africa__Lome -> Just Africa__Libreville
    Africa__Luanda -> Just Africa__Lome
    Africa__Lubumbashi -> Just Africa__Luanda
    Africa__Lusaka -> Just Africa__Lubumbashi
    Africa__Malabo -> Just Africa__Lusaka
    Africa__Maputo -> Just Africa__Malabo
    Africa__Maseru -> Just Africa__Maputo
    Africa__Mbabane -> Just Africa__Maseru
    Africa__Mogadishu -> Just Africa__Mbabane
    Africa__Monrovia -> Just Africa__Mogadishu
    Africa__Nairobi -> Just Africa__Monrovia
    Africa__Ndjamena -> Just Africa__Nairobi
    Africa__Niamey -> Just Africa__Ndjamena
    Africa__Nouakchott -> Just Africa__Niamey
    Africa__Ouagadougou -> Just Africa__Nouakchott
    Africa__Porto_Novo -> Just Africa__Ouagadougou
    Africa__Sao_Tome -> Just Africa__Porto_Novo
    Africa__Tripoli -> Just Africa__Sao_Tome
    Africa__Tunis -> Just Africa__Tripoli
    Africa__Windhoek -> Just Africa__Tunis
    America__Adak -> Just Africa__Windhoek
    America__Anchorage -> Just America__Adak
    America__Anguilla -> Just America__Anchorage
    America__Antigua -> Just America__Anguilla
    America__Araguaina -> Just America__Antigua
    America__Argentina__La_Rioja -> Just America__Araguaina
    America__Argentina__Rio_Gallegos -> Just America__Argentina__La_Rioja
    America__Argentina__Salta -> Just America__Argentina__Rio_Gallegos
    America__Argentina__San_Juan -> Just America__Argentina__Salta
    America__Argentina__San_Luis -> Just America__Argentina__San_Juan
    America__Argentina__Tucuman -> Just America__Argentina__San_Luis
    America__Argentina__Ushuaia -> Just America__Argentina__Tucuman
    America__Aruba -> Just America__Argentina__Ushuaia
    America__Asuncion -> Just America__Aruba
    America__Bahia -> Just America__Asuncion
    America__Bahia_Banderas -> Just America__Bahia
    America__Barbados -> Just America__Bahia_Banderas
    America__Belem -> Just America__Barbados
    America__Belize -> Just America__Belem
    America__Blanc_Sablon -> Just America__Belize
    America__Boa_Vista -> Just America__Blanc_Sablon
    America__Bogota -> Just America__Boa_Vista
    America__Boise -> Just America__Bogota
    America__Buenos_Aires -> Just America__Boise
    America__Cambridge_Bay -> Just America__Buenos_Aires
    America__Campo_Grande -> Just America__Cambridge_Bay
    America__Cancun -> Just America__Campo_Grande
    America__Caracas -> Just America__Cancun
    America__Catamarca -> Just America__Caracas
    America__Cayenne -> Just America__Catamarca
    America__Cayman -> Just America__Cayenne
    America__Chicago -> Just America__Cayman
    America__Chihuahua -> Just America__Chicago
    America__Ciudad_Juarez -> Just America__Chihuahua
    America__Coral_Harbour -> Just America__Ciudad_Juarez
    America__Cordoba -> Just America__Coral_Harbour
    America__Costa_Rica -> Just America__Cordoba
    America__Coyhaique -> Just America__Costa_Rica
    America__Creston -> Just America__Coyhaique
    America__Cuiaba -> Just America__Creston
    America__Curacao -> Just America__Cuiaba
    America__Danmarkshavn -> Just America__Curacao
    America__Dawson -> Just America__Danmarkshavn
    America__Dawson_Creek -> Just America__Dawson
    America__Denver -> Just America__Dawson_Creek
    America__Detroit -> Just America__Denver
    America__Dominica -> Just America__Detroit
    America__Edmonton -> Just America__Dominica
    America__Eirunepe -> Just America__Edmonton
    America__El_Salvador -> Just America__Eirunepe
    America__Fort_Nelson -> Just America__El_Salvador
    America__Fortaleza -> Just America__Fort_Nelson
    America__Glace_Bay -> Just America__Fortaleza
    America__Godthab -> Just America__Glace_Bay
    America__Goose_Bay -> Just America__Godthab
    America__Grand_Turk -> Just America__Goose_Bay
    America__Grenada -> Just America__Grand_Turk
    America__Guadeloupe -> Just America__Grenada
    America__Guatemala -> Just America__Guadeloupe
    America__Guayaquil -> Just America__Guatemala
    America__Guyana -> Just America__Guayaquil
    America__Halifax -> Just America__Guyana
    America__Havana -> Just America__Halifax
    America__Hermosillo -> Just America__Havana
    America__Indiana__Knox -> Just America__Hermosillo
    America__Indiana__Marengo -> Just America__Indiana__Knox
    America__Indiana__Petersburg -> Just America__Indiana__Marengo
    America__Indiana__Tell_City -> Just America__Indiana__Petersburg
    America__Indiana__Vevay -> Just America__Indiana__Tell_City
    America__Indiana__Vincennes -> Just America__Indiana__Vevay
    America__Indiana__Winamac -> Just America__Indiana__Vincennes
    America__Indianapolis -> Just America__Indiana__Winamac
    America__Inuvik -> Just America__Indianapolis
    America__Iqaluit -> Just America__Inuvik
    America__Jamaica -> Just America__Iqaluit
    America__Jujuy -> Just America__Jamaica
    America__Juneau -> Just America__Jujuy
    America__Kentucky__Monticello -> Just America__Juneau
    America__Kralendijk -> Just America__Kentucky__Monticello
    America__La_Paz -> Just America__Kralendijk
    America__Lima -> Just America__La_Paz
    America__Los_Angeles -> Just America__Lima
    America__Louisville -> Just America__Los_Angeles
    America__Lower_Princes -> Just America__Louisville
    America__Maceio -> Just America__Lower_Princes
    America__Managua -> Just America__Maceio
    America__Manaus -> Just America__Managua
    America__Marigot -> Just America__Manaus
    America__Martinique -> Just America__Marigot
    America__Matamoros -> Just America__Martinique
    America__Mazatlan -> Just America__Matamoros
    America__Mendoza -> Just America__Mazatlan
    America__Menominee -> Just America__Mendoza
    America__Merida -> Just America__Menominee
    America__Metlakatla -> Just America__Merida
    America__Mexico_City -> Just America__Metlakatla
    America__Miquelon -> Just America__Mexico_City
    America__Moncton -> Just America__Miquelon
    America__Monterrey -> Just America__Moncton
    America__Montevideo -> Just America__Monterrey
    America__Montserrat -> Just America__Montevideo
    America__Nassau -> Just America__Montserrat
    America__New_York -> Just America__Nassau
    America__Nome -> Just America__New_York
    America__Noronha -> Just America__Nome
    America__North_Dakota__Beulah -> Just America__Noronha
    America__North_Dakota__Center -> Just America__North_Dakota__Beulah
    America__North_Dakota__New_Salem -> Just America__North_Dakota__Center
    America__Ojinaga -> Just America__North_Dakota__New_Salem
    America__Panama -> Just America__Ojinaga
    America__Paramaribo -> Just America__Panama
    America__Phoenix -> Just America__Paramaribo
    America__Port_au_Prince -> Just America__Phoenix
    America__Port_of_Spain -> Just America__Port_au_Prince
    America__Porto_Velho -> Just America__Port_of_Spain
    America__Puerto_Rico -> Just America__Porto_Velho
    America__Punta_Arenas -> Just America__Puerto_Rico
    America__Rankin_Inlet -> Just America__Punta_Arenas
    America__Recife -> Just America__Rankin_Inlet
    America__Regina -> Just America__Recife
    America__Resolute -> Just America__Regina
    America__Rio_Branco -> Just America__Resolute
    America__Santarem -> Just America__Rio_Branco
    America__Santiago -> Just America__Santarem
    America__Santo_Domingo -> Just America__Santiago
    America__Sao_Paulo -> Just America__Santo_Domingo
    America__Scoresbysund -> Just America__Sao_Paulo
    America__Sitka -> Just America__Scoresbysund
    America__St_Barthelemy -> Just America__Sitka
    America__St_Johns -> Just America__St_Barthelemy
    America__St_Kitts -> Just America__St_Johns
    America__St_Lucia -> Just America__St_Kitts
    America__St_Thomas -> Just America__St_Lucia
    America__St_Vincent -> Just America__St_Thomas
    America__Swift_Current -> Just America__St_Vincent
    America__Tegucigalpa -> Just America__Swift_Current
    America__Thule -> Just America__Tegucigalpa
    America__Tijuana -> Just America__Thule
    America__Toronto -> Just America__Tijuana
    America__Tortola -> Just America__Toronto
    America__Vancouver -> Just America__Tortola
    America__Whitehorse -> Just America__Vancouver
    America__Winnipeg -> Just America__Whitehorse
    America__Yakutat -> Just America__Winnipeg
    Antarctica__Casey -> Just America__Yakutat
    Antarctica__Davis -> Just Antarctica__Casey
    Antarctica__DumontDUrville -> Just Antarctica__Davis
    Antarctica__Macquarie -> Just Antarctica__DumontDUrville
    Antarctica__Mawson -> Just Antarctica__Macquarie
    Antarctica__McMurdo -> Just Antarctica__Mawson
    Antarctica__Palmer -> Just Antarctica__McMurdo
    Antarctica__Rothera -> Just Antarctica__Palmer
    Antarctica__Syowa -> Just Antarctica__Rothera
    Antarctica__Troll -> Just Antarctica__Syowa
    Antarctica__Vostok -> Just Antarctica__Troll
    Arctic__Longyearbyen -> Just Antarctica__Vostok
    Asia__Aden -> Just Arctic__Longyearbyen
    Asia__Almaty -> Just Asia__Aden
    Asia__Amman -> Just Asia__Almaty
    Asia__Anadyr -> Just Asia__Amman
    Asia__Aqtau -> Just Asia__Anadyr
    Asia__Aqtobe -> Just Asia__Aqtau
    Asia__Ashgabat -> Just Asia__Aqtobe
    Asia__Atyrau -> Just Asia__Ashgabat
    Asia__Baghdad -> Just Asia__Atyrau
    Asia__Bahrain -> Just Asia__Baghdad
    Asia__Baku -> Just Asia__Bahrain
    Asia__Bangkok -> Just Asia__Baku
    Asia__Barnaul -> Just Asia__Bangkok
    Asia__Beirut -> Just Asia__Barnaul
    Asia__Bishkek -> Just Asia__Beirut
    Asia__Brunei -> Just Asia__Bishkek
    Asia__Calcutta -> Just Asia__Brunei
    Asia__Chita -> Just Asia__Calcutta
    Asia__Colombo -> Just Asia__Chita
    Asia__Damascus -> Just Asia__Colombo
    Asia__Dhaka -> Just Asia__Damascus
    Asia__Dili -> Just Asia__Dhaka
    Asia__Dubai -> Just Asia__Dili
    Asia__Dushanbe -> Just Asia__Dubai
    Asia__Famagusta -> Just Asia__Dushanbe
    Asia__Gaza -> Just Asia__Famagusta
    Asia__Hebron -> Just Asia__Gaza
    Asia__Hong_Kong -> Just Asia__Hebron
    Asia__Hovd -> Just Asia__Hong_Kong
    Asia__Irkutsk -> Just Asia__Hovd
    Asia__Jakarta -> Just Asia__Irkutsk
    Asia__Jayapura -> Just Asia__Jakarta
    Asia__Jerusalem -> Just Asia__Jayapura
    Asia__Kabul -> Just Asia__Jerusalem
    Asia__Kamchatka -> Just Asia__Kabul
    Asia__Karachi -> Just Asia__Kamchatka
    Asia__Katmandu -> Just Asia__Karachi
    Asia__Khandyga -> Just Asia__Katmandu
    Asia__Krasnoyarsk -> Just Asia__Khandyga
    Asia__Kuala_Lumpur -> Just Asia__Krasnoyarsk
    Asia__Kuching -> Just Asia__Kuala_Lumpur
    Asia__Kuwait -> Just Asia__Kuching
    Asia__Macau -> Just Asia__Kuwait
    Asia__Magadan -> Just Asia__Macau
    Asia__Makassar -> Just Asia__Magadan
    Asia__Manila -> Just Asia__Makassar
    Asia__Muscat -> Just Asia__Manila
    Asia__Nicosia -> Just Asia__Muscat
    Asia__Novokuznetsk -> Just Asia__Nicosia
    Asia__Novosibirsk -> Just Asia__Novokuznetsk
    Asia__Omsk -> Just Asia__Novosibirsk
    Asia__Oral -> Just Asia__Omsk
    Asia__Phnom_Penh -> Just Asia__Oral
    Asia__Pontianak -> Just Asia__Phnom_Penh
    Asia__Pyongyang -> Just Asia__Pontianak
    Asia__Qatar -> Just Asia__Pyongyang
    Asia__Qostanay -> Just Asia__Qatar
    Asia__Qyzylorda -> Just Asia__Qostanay
    Asia__Rangoon -> Just Asia__Qyzylorda
    Asia__Riyadh -> Just Asia__Rangoon
    Asia__Saigon -> Just Asia__Riyadh
    Asia__Sakhalin -> Just Asia__Saigon
    Asia__Samarkand -> Just Asia__Sakhalin
    Asia__Seoul -> Just Asia__Samarkand
    Asia__Shanghai -> Just Asia__Seoul
    Asia__Singapore -> Just Asia__Shanghai
    Asia__Srednekolymsk -> Just Asia__Singapore
    Asia__Taipei -> Just Asia__Srednekolymsk
    Asia__Tashkent -> Just Asia__Taipei
    Asia__Tbilisi -> Just Asia__Tashkent
    Asia__Tehran -> Just Asia__Tbilisi
    Asia__Thimphu -> Just Asia__Tehran
    Asia__Tokyo -> Just Asia__Thimphu
    Asia__Tomsk -> Just Asia__Tokyo
    Asia__Ulaanbaatar -> Just Asia__Tomsk
    Asia__Urumqi -> Just Asia__Ulaanbaatar
    Asia__Ust_Nera -> Just Asia__Urumqi
    Asia__Vientiane -> Just Asia__Ust_Nera
    Asia__Vladivostok -> Just Asia__Vientiane
    Asia__Yakutsk -> Just Asia__Vladivostok
    Asia__Yekaterinburg -> Just Asia__Yakutsk
    Asia__Yerevan -> Just Asia__Yekaterinburg
    Atlantic__Azores -> Just Asia__Yerevan
    Atlantic__Bermuda -> Just Atlantic__Azores
    Atlantic__Canary -> Just Atlantic__Bermuda
    Atlantic__Cape_Verde -> Just Atlantic__Canary
    Atlantic__Faeroe -> Just Atlantic__Cape_Verde
    Atlantic__Madeira -> Just Atlantic__Faeroe
    Atlantic__Reykjavik -> Just Atlantic__Madeira
    Atlantic__South_Georgia -> Just Atlantic__Reykjavik
    Atlantic__St_Helena -> Just Atlantic__South_Georgia
    Atlantic__Stanley -> Just Atlantic__St_Helena
    Australia__Adelaide -> Just Atlantic__Stanley
    Australia__Brisbane -> Just Australia__Adelaide
    Australia__Broken_Hill -> Just Australia__Brisbane
    Australia__Darwin -> Just Australia__Broken_Hill
    Australia__Eucla -> Just Australia__Darwin
    Australia__Hobart -> Just Australia__Eucla
    Australia__Lindeman -> Just Australia__Hobart
    Australia__Lord_Howe -> Just Australia__Lindeman
    Australia__Melbourne -> Just Australia__Lord_Howe
    Australia__Perth -> Just Australia__Melbourne
    Australia__Sydney -> Just Australia__Perth
    Europe__Amsterdam -> Just Australia__Sydney
    Europe__Andorra -> Just Europe__Amsterdam
    Europe__Astrakhan -> Just Europe__Andorra
    Europe__Athens -> Just Europe__Astrakhan
    Europe__Belgrade -> Just Europe__Athens
    Europe__Berlin -> Just Europe__Belgrade
    Europe__Bratislava -> Just Europe__Berlin
    Europe__Brussels -> Just Europe__Bratislava
    Europe__Bucharest -> Just Europe__Brussels
    Europe__Budapest -> Just Europe__Bucharest
    Europe__Busingen -> Just Europe__Budapest
    Europe__Chisinau -> Just Europe__Busingen
    Europe__Copenhagen -> Just Europe__Chisinau
    Europe__Dublin -> Just Europe__Copenhagen
    Europe__Gibraltar -> Just Europe__Dublin
    Europe__Guernsey -> Just Europe__Gibraltar
    Europe__Helsinki -> Just Europe__Guernsey
    Europe__Isle_of_Man -> Just Europe__Helsinki
    Europe__Istanbul -> Just Europe__Isle_of_Man
    Europe__Jersey -> Just Europe__Istanbul
    Europe__Kaliningrad -> Just Europe__Jersey
    Europe__Kiev -> Just Europe__Kaliningrad
    Europe__Kirov -> Just Europe__Kiev
    Europe__Lisbon -> Just Europe__Kirov
    Europe__Ljubljana -> Just Europe__Lisbon
    Europe__London -> Just Europe__Ljubljana
    Europe__Luxembourg -> Just Europe__London
    Europe__Madrid -> Just Europe__Luxembourg
    Europe__Malta -> Just Europe__Madrid
    Europe__Mariehamn -> Just Europe__Malta
    Europe__Minsk -> Just Europe__Mariehamn
    Europe__Monaco -> Just Europe__Minsk
    Europe__Moscow -> Just Europe__Monaco
    Europe__Oslo -> Just Europe__Moscow
    Europe__Paris -> Just Europe__Oslo
    Europe__Podgorica -> Just Europe__Paris
    Europe__Prague -> Just Europe__Podgorica
    Europe__Riga -> Just Europe__Prague
    Europe__Rome -> Just Europe__Riga
    Europe__Samara -> Just Europe__Rome
    Europe__San_Marino -> Just Europe__Samara
    Europe__Sarajevo -> Just Europe__San_Marino
    Europe__Saratov -> Just Europe__Sarajevo
    Europe__Simferopol -> Just Europe__Saratov
    Europe__Skopje -> Just Europe__Simferopol
    Europe__Sofia -> Just Europe__Skopje
    Europe__Stockholm -> Just Europe__Sofia
    Europe__Tallinn -> Just Europe__Stockholm
    Europe__Tirane -> Just Europe__Tallinn
    Europe__Ulyanovsk -> Just Europe__Tirane
    Europe__Vaduz -> Just Europe__Ulyanovsk
    Europe__Vatican -> Just Europe__Vaduz
    Europe__Vienna -> Just Europe__Vatican
    Europe__Vilnius -> Just Europe__Vienna
    Europe__Volgograd -> Just Europe__Vilnius
    Europe__Warsaw -> Just Europe__Volgograd
    Europe__Zagreb -> Just Europe__Warsaw
    Europe__Zurich -> Just Europe__Zagreb
    Indian__Antananarivo -> Just Europe__Zurich
    Indian__Chagos -> Just Indian__Antananarivo
    Indian__Christmas -> Just Indian__Chagos
    Indian__Cocos -> Just Indian__Christmas
    Indian__Comoro -> Just Indian__Cocos
    Indian__Kerguelen -> Just Indian__Comoro
    Indian__Mahe -> Just Indian__Kerguelen
    Indian__Maldives -> Just Indian__Mahe
    Indian__Mauritius -> Just Indian__Maldives
    Indian__Mayotte -> Just Indian__Mauritius
    Indian__Reunion -> Just Indian__Mayotte
    Pacific__Apia -> Just Indian__Reunion
    Pacific__Auckland -> Just Pacific__Apia
    Pacific__Bougainville -> Just Pacific__Auckland
    Pacific__Chatham -> Just Pacific__Bougainville
    Pacific__Easter -> Just Pacific__Chatham
    Pacific__Efate -> Just Pacific__Easter
    Pacific__Enderbury -> Just Pacific__Efate
    Pacific__Fakaofo -> Just Pacific__Enderbury
    Pacific__Fiji -> Just Pacific__Fakaofo
    Pacific__Funafuti -> Just Pacific__Fiji
    Pacific__Galapagos -> Just Pacific__Funafuti
    Pacific__Gambier -> Just Pacific__Galapagos
    Pacific__Guadalcanal -> Just Pacific__Gambier
    Pacific__Guam -> Just Pacific__Guadalcanal
    Pacific__Honolulu -> Just Pacific__Guam
    Pacific__Kiritimati -> Just Pacific__Honolulu
    Pacific__Kosrae -> Just Pacific__Kiritimati
    Pacific__Kwajalein -> Just Pacific__Kosrae
    Pacific__Majuro -> Just Pacific__Kwajalein
    Pacific__Marquesas -> Just Pacific__Majuro
    Pacific__Midway -> Just Pacific__Marquesas
    Pacific__Nauru -> Just Pacific__Midway
    Pacific__Niue -> Just Pacific__Nauru
    Pacific__Norfolk -> Just Pacific__Niue
    Pacific__Noumea -> Just Pacific__Norfolk
    Pacific__Pago_Pago -> Just Pacific__Noumea
    Pacific__Palau -> Just Pacific__Pago_Pago
    Pacific__Pitcairn -> Just Pacific__Palau
    Pacific__Ponape -> Just Pacific__Pitcairn
    Pacific__Port_Moresby -> Just Pacific__Ponape
    Pacific__Rarotonga -> Just Pacific__Port_Moresby
    Pacific__Saipan -> Just Pacific__Rarotonga
    Pacific__Tahiti -> Just Pacific__Saipan
    Pacific__Tarawa -> Just Pacific__Tahiti
    Pacific__Tongatapu -> Just Pacific__Tarawa
    Pacific__Truk -> Just Pacific__Tongatapu
    Pacific__Wake -> Just Pacific__Truk
    Pacific__Wallis -> Just Pacific__Wake
    Etc__UTC -> Just Pacific__Wallis
    Etc__GMT -> Just Etc__UTC
    UTC -> Just Etc__GMT

instance BoundedEnum TimeZone where
  cardinality = Cardinality 421
  toEnum = case _ of
    0 -> Just Africa__Abidjan
    1 -> Just Africa__Accra
    2 -> Just Africa__Addis_Ababa
    3 -> Just Africa__Algiers
    4 -> Just Africa__Asmera
    5 -> Just Africa__Bamako
    6 -> Just Africa__Bangui
    7 -> Just Africa__Banjul
    8 -> Just Africa__Bissau
    9 -> Just Africa__Blantyre
    10 -> Just Africa__Brazzaville
    11 -> Just Africa__Bujumbura
    12 -> Just Africa__Cairo
    13 -> Just Africa__Casablanca
    14 -> Just Africa__Ceuta
    15 -> Just Africa__Conakry
    16 -> Just Africa__Dakar
    17 -> Just Africa__Dar_es_Salaam
    18 -> Just Africa__Djibouti
    19 -> Just Africa__Douala
    20 -> Just Africa__El_Aaiun
    21 -> Just Africa__Freetown
    22 -> Just Africa__Gaborone
    23 -> Just Africa__Harare
    24 -> Just Africa__Johannesburg
    25 -> Just Africa__Juba
    26 -> Just Africa__Kampala
    27 -> Just Africa__Khartoum
    28 -> Just Africa__Kigali
    29 -> Just Africa__Kinshasa
    30 -> Just Africa__Lagos
    31 -> Just Africa__Libreville
    32 -> Just Africa__Lome
    33 -> Just Africa__Luanda
    34 -> Just Africa__Lubumbashi
    35 -> Just Africa__Lusaka
    36 -> Just Africa__Malabo
    37 -> Just Africa__Maputo
    38 -> Just Africa__Maseru
    39 -> Just Africa__Mbabane
    40 -> Just Africa__Mogadishu
    41 -> Just Africa__Monrovia
    42 -> Just Africa__Nairobi
    43 -> Just Africa__Ndjamena
    44 -> Just Africa__Niamey
    45 -> Just Africa__Nouakchott
    46 -> Just Africa__Ouagadougou
    47 -> Just Africa__Porto_Novo
    48 -> Just Africa__Sao_Tome
    49 -> Just Africa__Tripoli
    50 -> Just Africa__Tunis
    51 -> Just Africa__Windhoek
    52 -> Just America__Adak
    53 -> Just America__Anchorage
    54 -> Just America__Anguilla
    55 -> Just America__Antigua
    56 -> Just America__Araguaina
    57 -> Just America__Argentina__La_Rioja
    58 -> Just America__Argentina__Rio_Gallegos
    59 -> Just America__Argentina__Salta
    60 -> Just America__Argentina__San_Juan
    61 -> Just America__Argentina__San_Luis
    62 -> Just America__Argentina__Tucuman
    63 -> Just America__Argentina__Ushuaia
    64 -> Just America__Aruba
    65 -> Just America__Asuncion
    66 -> Just America__Bahia
    67 -> Just America__Bahia_Banderas
    68 -> Just America__Barbados
    69 -> Just America__Belem
    70 -> Just America__Belize
    71 -> Just America__Blanc_Sablon
    72 -> Just America__Boa_Vista
    73 -> Just America__Bogota
    74 -> Just America__Boise
    75 -> Just America__Buenos_Aires
    76 -> Just America__Cambridge_Bay
    77 -> Just America__Campo_Grande
    78 -> Just America__Cancun
    79 -> Just America__Caracas
    80 -> Just America__Catamarca
    81 -> Just America__Cayenne
    82 -> Just America__Cayman
    83 -> Just America__Chicago
    84 -> Just America__Chihuahua
    85 -> Just America__Ciudad_Juarez
    86 -> Just America__Coral_Harbour
    87 -> Just America__Cordoba
    88 -> Just America__Costa_Rica
    89 -> Just America__Coyhaique
    90 -> Just America__Creston
    91 -> Just America__Cuiaba
    92 -> Just America__Curacao
    93 -> Just America__Danmarkshavn
    94 -> Just America__Dawson
    95 -> Just America__Dawson_Creek
    96 -> Just America__Denver
    97 -> Just America__Detroit
    98 -> Just America__Dominica
    99 -> Just America__Edmonton
    100 -> Just America__Eirunepe
    101 -> Just America__El_Salvador
    102 -> Just America__Fort_Nelson
    103 -> Just America__Fortaleza
    104 -> Just America__Glace_Bay
    105 -> Just America__Godthab
    106 -> Just America__Goose_Bay
    107 -> Just America__Grand_Turk
    108 -> Just America__Grenada
    109 -> Just America__Guadeloupe
    110 -> Just America__Guatemala
    111 -> Just America__Guayaquil
    112 -> Just America__Guyana
    113 -> Just America__Halifax
    114 -> Just America__Havana
    115 -> Just America__Hermosillo
    116 -> Just America__Indiana__Knox
    117 -> Just America__Indiana__Marengo
    118 -> Just America__Indiana__Petersburg
    119 -> Just America__Indiana__Tell_City
    120 -> Just America__Indiana__Vevay
    121 -> Just America__Indiana__Vincennes
    122 -> Just America__Indiana__Winamac
    123 -> Just America__Indianapolis
    124 -> Just America__Inuvik
    125 -> Just America__Iqaluit
    126 -> Just America__Jamaica
    127 -> Just America__Jujuy
    128 -> Just America__Juneau
    129 -> Just America__Kentucky__Monticello
    130 -> Just America__Kralendijk
    131 -> Just America__La_Paz
    132 -> Just America__Lima
    133 -> Just America__Los_Angeles
    134 -> Just America__Louisville
    135 -> Just America__Lower_Princes
    136 -> Just America__Maceio
    137 -> Just America__Managua
    138 -> Just America__Manaus
    139 -> Just America__Marigot
    140 -> Just America__Martinique
    141 -> Just America__Matamoros
    142 -> Just America__Mazatlan
    143 -> Just America__Mendoza
    144 -> Just America__Menominee
    145 -> Just America__Merida
    146 -> Just America__Metlakatla
    147 -> Just America__Mexico_City
    148 -> Just America__Miquelon
    149 -> Just America__Moncton
    150 -> Just America__Monterrey
    151 -> Just America__Montevideo
    152 -> Just America__Montserrat
    153 -> Just America__Nassau
    154 -> Just America__New_York
    155 -> Just America__Nome
    156 -> Just America__Noronha
    157 -> Just America__North_Dakota__Beulah
    158 -> Just America__North_Dakota__Center
    159 -> Just America__North_Dakota__New_Salem
    160 -> Just America__Ojinaga
    161 -> Just America__Panama
    162 -> Just America__Paramaribo
    163 -> Just America__Phoenix
    164 -> Just America__Port_au_Prince
    165 -> Just America__Port_of_Spain
    166 -> Just America__Porto_Velho
    167 -> Just America__Puerto_Rico
    168 -> Just America__Punta_Arenas
    169 -> Just America__Rankin_Inlet
    170 -> Just America__Recife
    171 -> Just America__Regina
    172 -> Just America__Resolute
    173 -> Just America__Rio_Branco
    174 -> Just America__Santarem
    175 -> Just America__Santiago
    176 -> Just America__Santo_Domingo
    177 -> Just America__Sao_Paulo
    178 -> Just America__Scoresbysund
    179 -> Just America__Sitka
    180 -> Just America__St_Barthelemy
    181 -> Just America__St_Johns
    182 -> Just America__St_Kitts
    183 -> Just America__St_Lucia
    184 -> Just America__St_Thomas
    185 -> Just America__St_Vincent
    186 -> Just America__Swift_Current
    187 -> Just America__Tegucigalpa
    188 -> Just America__Thule
    189 -> Just America__Tijuana
    190 -> Just America__Toronto
    191 -> Just America__Tortola
    192 -> Just America__Vancouver
    193 -> Just America__Whitehorse
    194 -> Just America__Winnipeg
    195 -> Just America__Yakutat
    196 -> Just Antarctica__Casey
    197 -> Just Antarctica__Davis
    198 -> Just Antarctica__DumontDUrville
    199 -> Just Antarctica__Macquarie
    200 -> Just Antarctica__Mawson
    201 -> Just Antarctica__McMurdo
    202 -> Just Antarctica__Palmer
    203 -> Just Antarctica__Rothera
    204 -> Just Antarctica__Syowa
    205 -> Just Antarctica__Troll
    206 -> Just Antarctica__Vostok
    207 -> Just Arctic__Longyearbyen
    208 -> Just Asia__Aden
    209 -> Just Asia__Almaty
    210 -> Just Asia__Amman
    211 -> Just Asia__Anadyr
    212 -> Just Asia__Aqtau
    213 -> Just Asia__Aqtobe
    214 -> Just Asia__Ashgabat
    215 -> Just Asia__Atyrau
    216 -> Just Asia__Baghdad
    217 -> Just Asia__Bahrain
    218 -> Just Asia__Baku
    219 -> Just Asia__Bangkok
    220 -> Just Asia__Barnaul
    221 -> Just Asia__Beirut
    222 -> Just Asia__Bishkek
    223 -> Just Asia__Brunei
    224 -> Just Asia__Calcutta
    225 -> Just Asia__Chita
    226 -> Just Asia__Colombo
    227 -> Just Asia__Damascus
    228 -> Just Asia__Dhaka
    229 -> Just Asia__Dili
    230 -> Just Asia__Dubai
    231 -> Just Asia__Dushanbe
    232 -> Just Asia__Famagusta
    233 -> Just Asia__Gaza
    234 -> Just Asia__Hebron
    235 -> Just Asia__Hong_Kong
    236 -> Just Asia__Hovd
    237 -> Just Asia__Irkutsk
    238 -> Just Asia__Jakarta
    239 -> Just Asia__Jayapura
    240 -> Just Asia__Jerusalem
    241 -> Just Asia__Kabul
    242 -> Just Asia__Kamchatka
    243 -> Just Asia__Karachi
    244 -> Just Asia__Katmandu
    245 -> Just Asia__Khandyga
    246 -> Just Asia__Krasnoyarsk
    247 -> Just Asia__Kuala_Lumpur
    248 -> Just Asia__Kuching
    249 -> Just Asia__Kuwait
    250 -> Just Asia__Macau
    251 -> Just Asia__Magadan
    252 -> Just Asia__Makassar
    253 -> Just Asia__Manila
    254 -> Just Asia__Muscat
    255 -> Just Asia__Nicosia
    256 -> Just Asia__Novokuznetsk
    257 -> Just Asia__Novosibirsk
    258 -> Just Asia__Omsk
    259 -> Just Asia__Oral
    260 -> Just Asia__Phnom_Penh
    261 -> Just Asia__Pontianak
    262 -> Just Asia__Pyongyang
    263 -> Just Asia__Qatar
    264 -> Just Asia__Qostanay
    265 -> Just Asia__Qyzylorda
    266 -> Just Asia__Rangoon
    267 -> Just Asia__Riyadh
    268 -> Just Asia__Saigon
    269 -> Just Asia__Sakhalin
    270 -> Just Asia__Samarkand
    271 -> Just Asia__Seoul
    272 -> Just Asia__Shanghai
    273 -> Just Asia__Singapore
    274 -> Just Asia__Srednekolymsk
    275 -> Just Asia__Taipei
    276 -> Just Asia__Tashkent
    277 -> Just Asia__Tbilisi
    278 -> Just Asia__Tehran
    279 -> Just Asia__Thimphu
    280 -> Just Asia__Tokyo
    281 -> Just Asia__Tomsk
    282 -> Just Asia__Ulaanbaatar
    283 -> Just Asia__Urumqi
    284 -> Just Asia__Ust_Nera
    285 -> Just Asia__Vientiane
    286 -> Just Asia__Vladivostok
    287 -> Just Asia__Yakutsk
    288 -> Just Asia__Yekaterinburg
    289 -> Just Asia__Yerevan
    290 -> Just Atlantic__Azores
    291 -> Just Atlantic__Bermuda
    292 -> Just Atlantic__Canary
    293 -> Just Atlantic__Cape_Verde
    294 -> Just Atlantic__Faeroe
    295 -> Just Atlantic__Madeira
    296 -> Just Atlantic__Reykjavik
    297 -> Just Atlantic__South_Georgia
    298 -> Just Atlantic__St_Helena
    299 -> Just Atlantic__Stanley
    300 -> Just Australia__Adelaide
    301 -> Just Australia__Brisbane
    302 -> Just Australia__Broken_Hill
    303 -> Just Australia__Darwin
    304 -> Just Australia__Eucla
    305 -> Just Australia__Hobart
    306 -> Just Australia__Lindeman
    307 -> Just Australia__Lord_Howe
    308 -> Just Australia__Melbourne
    309 -> Just Australia__Perth
    310 -> Just Australia__Sydney
    311 -> Just Europe__Amsterdam
    312 -> Just Europe__Andorra
    313 -> Just Europe__Astrakhan
    314 -> Just Europe__Athens
    315 -> Just Europe__Belgrade
    316 -> Just Europe__Berlin
    317 -> Just Europe__Bratislava
    318 -> Just Europe__Brussels
    319 -> Just Europe__Bucharest
    320 -> Just Europe__Budapest
    321 -> Just Europe__Busingen
    322 -> Just Europe__Chisinau
    323 -> Just Europe__Copenhagen
    324 -> Just Europe__Dublin
    325 -> Just Europe__Gibraltar
    326 -> Just Europe__Guernsey
    327 -> Just Europe__Helsinki
    328 -> Just Europe__Isle_of_Man
    329 -> Just Europe__Istanbul
    330 -> Just Europe__Jersey
    331 -> Just Europe__Kaliningrad
    332 -> Just Europe__Kiev
    333 -> Just Europe__Kirov
    334 -> Just Europe__Lisbon
    335 -> Just Europe__Ljubljana
    336 -> Just Europe__London
    337 -> Just Europe__Luxembourg
    338 -> Just Europe__Madrid
    339 -> Just Europe__Malta
    340 -> Just Europe__Mariehamn
    341 -> Just Europe__Minsk
    342 -> Just Europe__Monaco
    343 -> Just Europe__Moscow
    344 -> Just Europe__Oslo
    345 -> Just Europe__Paris
    346 -> Just Europe__Podgorica
    347 -> Just Europe__Prague
    348 -> Just Europe__Riga
    349 -> Just Europe__Rome
    350 -> Just Europe__Samara
    351 -> Just Europe__San_Marino
    352 -> Just Europe__Sarajevo
    353 -> Just Europe__Saratov
    354 -> Just Europe__Simferopol
    355 -> Just Europe__Skopje
    356 -> Just Europe__Sofia
    357 -> Just Europe__Stockholm
    358 -> Just Europe__Tallinn
    359 -> Just Europe__Tirane
    360 -> Just Europe__Ulyanovsk
    361 -> Just Europe__Vaduz
    362 -> Just Europe__Vatican
    363 -> Just Europe__Vienna
    364 -> Just Europe__Vilnius
    365 -> Just Europe__Volgograd
    366 -> Just Europe__Warsaw
    367 -> Just Europe__Zagreb
    368 -> Just Europe__Zurich
    369 -> Just Indian__Antananarivo
    370 -> Just Indian__Chagos
    371 -> Just Indian__Christmas
    372 -> Just Indian__Cocos
    373 -> Just Indian__Comoro
    374 -> Just Indian__Kerguelen
    375 -> Just Indian__Mahe
    376 -> Just Indian__Maldives
    377 -> Just Indian__Mauritius
    378 -> Just Indian__Mayotte
    379 -> Just Indian__Reunion
    380 -> Just Pacific__Apia
    381 -> Just Pacific__Auckland
    382 -> Just Pacific__Bougainville
    383 -> Just Pacific__Chatham
    384 -> Just Pacific__Easter
    385 -> Just Pacific__Efate
    386 -> Just Pacific__Enderbury
    387 -> Just Pacific__Fakaofo
    388 -> Just Pacific__Fiji
    389 -> Just Pacific__Funafuti
    390 -> Just Pacific__Galapagos
    391 -> Just Pacific__Gambier
    392 -> Just Pacific__Guadalcanal
    393 -> Just Pacific__Guam
    394 -> Just Pacific__Honolulu
    395 -> Just Pacific__Kiritimati
    396 -> Just Pacific__Kosrae
    397 -> Just Pacific__Kwajalein
    398 -> Just Pacific__Majuro
    399 -> Just Pacific__Marquesas
    400 -> Just Pacific__Midway
    401 -> Just Pacific__Nauru
    402 -> Just Pacific__Niue
    403 -> Just Pacific__Norfolk
    404 -> Just Pacific__Noumea
    405 -> Just Pacific__Pago_Pago
    406 -> Just Pacific__Palau
    407 -> Just Pacific__Pitcairn
    408 -> Just Pacific__Ponape
    409 -> Just Pacific__Port_Moresby
    410 -> Just Pacific__Rarotonga
    411 -> Just Pacific__Saipan
    412 -> Just Pacific__Tahiti
    413 -> Just Pacific__Tarawa
    414 -> Just Pacific__Tongatapu
    415 -> Just Pacific__Truk
    416 -> Just Pacific__Wake
    417 -> Just Pacific__Wallis
    418 -> Just Etc__UTC
    419 -> Just Etc__GMT
    420 -> Just UTC
    _ -> Nothing
  fromEnum = case _ of
    Africa__Abidjan -> 0
    Africa__Accra -> 1
    Africa__Addis_Ababa -> 2
    Africa__Algiers -> 3
    Africa__Asmera -> 4
    Africa__Bamako -> 5
    Africa__Bangui -> 6
    Africa__Banjul -> 7
    Africa__Bissau -> 8
    Africa__Blantyre -> 9
    Africa__Brazzaville -> 10
    Africa__Bujumbura -> 11
    Africa__Cairo -> 12
    Africa__Casablanca -> 13
    Africa__Ceuta -> 14
    Africa__Conakry -> 15
    Africa__Dakar -> 16
    Africa__Dar_es_Salaam -> 17
    Africa__Djibouti -> 18
    Africa__Douala -> 19
    Africa__El_Aaiun -> 20
    Africa__Freetown -> 21
    Africa__Gaborone -> 22
    Africa__Harare -> 23
    Africa__Johannesburg -> 24
    Africa__Juba -> 25
    Africa__Kampala -> 26
    Africa__Khartoum -> 27
    Africa__Kigali -> 28
    Africa__Kinshasa -> 29
    Africa__Lagos -> 30
    Africa__Libreville -> 31
    Africa__Lome -> 32
    Africa__Luanda -> 33
    Africa__Lubumbashi -> 34
    Africa__Lusaka -> 35
    Africa__Malabo -> 36
    Africa__Maputo -> 37
    Africa__Maseru -> 38
    Africa__Mbabane -> 39
    Africa__Mogadishu -> 40
    Africa__Monrovia -> 41
    Africa__Nairobi -> 42
    Africa__Ndjamena -> 43
    Africa__Niamey -> 44
    Africa__Nouakchott -> 45
    Africa__Ouagadougou -> 46
    Africa__Porto_Novo -> 47
    Africa__Sao_Tome -> 48
    Africa__Tripoli -> 49
    Africa__Tunis -> 50
    Africa__Windhoek -> 51
    America__Adak -> 52
    America__Anchorage -> 53
    America__Anguilla -> 54
    America__Antigua -> 55
    America__Araguaina -> 56
    America__Argentina__La_Rioja -> 57
    America__Argentina__Rio_Gallegos -> 58
    America__Argentina__Salta -> 59
    America__Argentina__San_Juan -> 60
    America__Argentina__San_Luis -> 61
    America__Argentina__Tucuman -> 62
    America__Argentina__Ushuaia -> 63
    America__Aruba -> 64
    America__Asuncion -> 65
    America__Bahia -> 66
    America__Bahia_Banderas -> 67
    America__Barbados -> 68
    America__Belem -> 69
    America__Belize -> 70
    America__Blanc_Sablon -> 71
    America__Boa_Vista -> 72
    America__Bogota -> 73
    America__Boise -> 74
    America__Buenos_Aires -> 75
    America__Cambridge_Bay -> 76
    America__Campo_Grande -> 77
    America__Cancun -> 78
    America__Caracas -> 79
    America__Catamarca -> 80
    America__Cayenne -> 81
    America__Cayman -> 82
    America__Chicago -> 83
    America__Chihuahua -> 84
    America__Ciudad_Juarez -> 85
    America__Coral_Harbour -> 86
    America__Cordoba -> 87
    America__Costa_Rica -> 88
    America__Coyhaique -> 89
    America__Creston -> 90
    America__Cuiaba -> 91
    America__Curacao -> 92
    America__Danmarkshavn -> 93
    America__Dawson -> 94
    America__Dawson_Creek -> 95
    America__Denver -> 96
    America__Detroit -> 97
    America__Dominica -> 98
    America__Edmonton -> 99
    America__Eirunepe -> 100
    America__El_Salvador -> 101
    America__Fort_Nelson -> 102
    America__Fortaleza -> 103
    America__Glace_Bay -> 104
    America__Godthab -> 105
    America__Goose_Bay -> 106
    America__Grand_Turk -> 107
    America__Grenada -> 108
    America__Guadeloupe -> 109
    America__Guatemala -> 110
    America__Guayaquil -> 111
    America__Guyana -> 112
    America__Halifax -> 113
    America__Havana -> 114
    America__Hermosillo -> 115
    America__Indiana__Knox -> 116
    America__Indiana__Marengo -> 117
    America__Indiana__Petersburg -> 118
    America__Indiana__Tell_City -> 119
    America__Indiana__Vevay -> 120
    America__Indiana__Vincennes -> 121
    America__Indiana__Winamac -> 122
    America__Indianapolis -> 123
    America__Inuvik -> 124
    America__Iqaluit -> 125
    America__Jamaica -> 126
    America__Jujuy -> 127
    America__Juneau -> 128
    America__Kentucky__Monticello -> 129
    America__Kralendijk -> 130
    America__La_Paz -> 131
    America__Lima -> 132
    America__Los_Angeles -> 133
    America__Louisville -> 134
    America__Lower_Princes -> 135
    America__Maceio -> 136
    America__Managua -> 137
    America__Manaus -> 138
    America__Marigot -> 139
    America__Martinique -> 140
    America__Matamoros -> 141
    America__Mazatlan -> 142
    America__Mendoza -> 143
    America__Menominee -> 144
    America__Merida -> 145
    America__Metlakatla -> 146
    America__Mexico_City -> 147
    America__Miquelon -> 148
    America__Moncton -> 149
    America__Monterrey -> 150
    America__Montevideo -> 151
    America__Montserrat -> 152
    America__Nassau -> 153
    America__New_York -> 154
    America__Nome -> 155
    America__Noronha -> 156
    America__North_Dakota__Beulah -> 157
    America__North_Dakota__Center -> 158
    America__North_Dakota__New_Salem -> 159
    America__Ojinaga -> 160
    America__Panama -> 161
    America__Paramaribo -> 162
    America__Phoenix -> 163
    America__Port_au_Prince -> 164
    America__Port_of_Spain -> 165
    America__Porto_Velho -> 166
    America__Puerto_Rico -> 167
    America__Punta_Arenas -> 168
    America__Rankin_Inlet -> 169
    America__Recife -> 170
    America__Regina -> 171
    America__Resolute -> 172
    America__Rio_Branco -> 173
    America__Santarem -> 174
    America__Santiago -> 175
    America__Santo_Domingo -> 176
    America__Sao_Paulo -> 177
    America__Scoresbysund -> 178
    America__Sitka -> 179
    America__St_Barthelemy -> 180
    America__St_Johns -> 181
    America__St_Kitts -> 182
    America__St_Lucia -> 183
    America__St_Thomas -> 184
    America__St_Vincent -> 185
    America__Swift_Current -> 186
    America__Tegucigalpa -> 187
    America__Thule -> 188
    America__Tijuana -> 189
    America__Toronto -> 190
    America__Tortola -> 191
    America__Vancouver -> 192
    America__Whitehorse -> 193
    America__Winnipeg -> 194
    America__Yakutat -> 195
    Antarctica__Casey -> 196
    Antarctica__Davis -> 197
    Antarctica__DumontDUrville -> 198
    Antarctica__Macquarie -> 199
    Antarctica__Mawson -> 200
    Antarctica__McMurdo -> 201
    Antarctica__Palmer -> 202
    Antarctica__Rothera -> 203
    Antarctica__Syowa -> 204
    Antarctica__Troll -> 205
    Antarctica__Vostok -> 206
    Arctic__Longyearbyen -> 207
    Asia__Aden -> 208
    Asia__Almaty -> 209
    Asia__Amman -> 210
    Asia__Anadyr -> 211
    Asia__Aqtau -> 212
    Asia__Aqtobe -> 213
    Asia__Ashgabat -> 214
    Asia__Atyrau -> 215
    Asia__Baghdad -> 216
    Asia__Bahrain -> 217
    Asia__Baku -> 218
    Asia__Bangkok -> 219
    Asia__Barnaul -> 220
    Asia__Beirut -> 221
    Asia__Bishkek -> 222
    Asia__Brunei -> 223
    Asia__Calcutta -> 224
    Asia__Chita -> 225
    Asia__Colombo -> 226
    Asia__Damascus -> 227
    Asia__Dhaka -> 228
    Asia__Dili -> 229
    Asia__Dubai -> 230
    Asia__Dushanbe -> 231
    Asia__Famagusta -> 232
    Asia__Gaza -> 233
    Asia__Hebron -> 234
    Asia__Hong_Kong -> 235
    Asia__Hovd -> 236
    Asia__Irkutsk -> 237
    Asia__Jakarta -> 238
    Asia__Jayapura -> 239
    Asia__Jerusalem -> 240
    Asia__Kabul -> 241
    Asia__Kamchatka -> 242
    Asia__Karachi -> 243
    Asia__Katmandu -> 244
    Asia__Khandyga -> 245
    Asia__Krasnoyarsk -> 246
    Asia__Kuala_Lumpur -> 247
    Asia__Kuching -> 248
    Asia__Kuwait -> 249
    Asia__Macau -> 250
    Asia__Magadan -> 251
    Asia__Makassar -> 252
    Asia__Manila -> 253
    Asia__Muscat -> 254
    Asia__Nicosia -> 255
    Asia__Novokuznetsk -> 256
    Asia__Novosibirsk -> 257
    Asia__Omsk -> 258
    Asia__Oral -> 259
    Asia__Phnom_Penh -> 260
    Asia__Pontianak -> 261
    Asia__Pyongyang -> 262
    Asia__Qatar -> 263
    Asia__Qostanay -> 264
    Asia__Qyzylorda -> 265
    Asia__Rangoon -> 266
    Asia__Riyadh -> 267
    Asia__Saigon -> 268
    Asia__Sakhalin -> 269
    Asia__Samarkand -> 270
    Asia__Seoul -> 271
    Asia__Shanghai -> 272
    Asia__Singapore -> 273
    Asia__Srednekolymsk -> 274
    Asia__Taipei -> 275
    Asia__Tashkent -> 276
    Asia__Tbilisi -> 277
    Asia__Tehran -> 278
    Asia__Thimphu -> 279
    Asia__Tokyo -> 280
    Asia__Tomsk -> 281
    Asia__Ulaanbaatar -> 282
    Asia__Urumqi -> 283
    Asia__Ust_Nera -> 284
    Asia__Vientiane -> 285
    Asia__Vladivostok -> 286
    Asia__Yakutsk -> 287
    Asia__Yekaterinburg -> 288
    Asia__Yerevan -> 289
    Atlantic__Azores -> 290
    Atlantic__Bermuda -> 291
    Atlantic__Canary -> 292
    Atlantic__Cape_Verde -> 293
    Atlantic__Faeroe -> 294
    Atlantic__Madeira -> 295
    Atlantic__Reykjavik -> 296
    Atlantic__South_Georgia -> 297
    Atlantic__St_Helena -> 298
    Atlantic__Stanley -> 299
    Australia__Adelaide -> 300
    Australia__Brisbane -> 301
    Australia__Broken_Hill -> 302
    Australia__Darwin -> 303
    Australia__Eucla -> 304
    Australia__Hobart -> 305
    Australia__Lindeman -> 306
    Australia__Lord_Howe -> 307
    Australia__Melbourne -> 308
    Australia__Perth -> 309
    Australia__Sydney -> 310
    Europe__Amsterdam -> 311
    Europe__Andorra -> 312
    Europe__Astrakhan -> 313
    Europe__Athens -> 314
    Europe__Belgrade -> 315
    Europe__Berlin -> 316
    Europe__Bratislava -> 317
    Europe__Brussels -> 318
    Europe__Bucharest -> 319
    Europe__Budapest -> 320
    Europe__Busingen -> 321
    Europe__Chisinau -> 322
    Europe__Copenhagen -> 323
    Europe__Dublin -> 324
    Europe__Gibraltar -> 325
    Europe__Guernsey -> 326
    Europe__Helsinki -> 327
    Europe__Isle_of_Man -> 328
    Europe__Istanbul -> 329
    Europe__Jersey -> 330
    Europe__Kaliningrad -> 331
    Europe__Kiev -> 332
    Europe__Kirov -> 333
    Europe__Lisbon -> 334
    Europe__Ljubljana -> 335
    Europe__London -> 336
    Europe__Luxembourg -> 337
    Europe__Madrid -> 338
    Europe__Malta -> 339
    Europe__Mariehamn -> 340
    Europe__Minsk -> 341
    Europe__Monaco -> 342
    Europe__Moscow -> 343
    Europe__Oslo -> 344
    Europe__Paris -> 345
    Europe__Podgorica -> 346
    Europe__Prague -> 347
    Europe__Riga -> 348
    Europe__Rome -> 349
    Europe__Samara -> 350
    Europe__San_Marino -> 351
    Europe__Sarajevo -> 352
    Europe__Saratov -> 353
    Europe__Simferopol -> 354
    Europe__Skopje -> 355
    Europe__Sofia -> 356
    Europe__Stockholm -> 357
    Europe__Tallinn -> 358
    Europe__Tirane -> 359
    Europe__Ulyanovsk -> 360
    Europe__Vaduz -> 361
    Europe__Vatican -> 362
    Europe__Vienna -> 363
    Europe__Vilnius -> 364
    Europe__Volgograd -> 365
    Europe__Warsaw -> 366
    Europe__Zagreb -> 367
    Europe__Zurich -> 368
    Indian__Antananarivo -> 369
    Indian__Chagos -> 370
    Indian__Christmas -> 371
    Indian__Cocos -> 372
    Indian__Comoro -> 373
    Indian__Kerguelen -> 374
    Indian__Mahe -> 375
    Indian__Maldives -> 376
    Indian__Mauritius -> 377
    Indian__Mayotte -> 378
    Indian__Reunion -> 379
    Pacific__Apia -> 380
    Pacific__Auckland -> 381
    Pacific__Bougainville -> 382
    Pacific__Chatham -> 383
    Pacific__Easter -> 384
    Pacific__Efate -> 385
    Pacific__Enderbury -> 386
    Pacific__Fakaofo -> 387
    Pacific__Fiji -> 388
    Pacific__Funafuti -> 389
    Pacific__Galapagos -> 390
    Pacific__Gambier -> 391
    Pacific__Guadalcanal -> 392
    Pacific__Guam -> 393
    Pacific__Honolulu -> 394
    Pacific__Kiritimati -> 395
    Pacific__Kosrae -> 396
    Pacific__Kwajalein -> 397
    Pacific__Majuro -> 398
    Pacific__Marquesas -> 399
    Pacific__Midway -> 400
    Pacific__Nauru -> 401
    Pacific__Niue -> 402
    Pacific__Norfolk -> 403
    Pacific__Noumea -> 404
    Pacific__Pago_Pago -> 405
    Pacific__Palau -> 406
    Pacific__Pitcairn -> 407
    Pacific__Ponape -> 408
    Pacific__Port_Moresby -> 409
    Pacific__Rarotonga -> 410
    Pacific__Saipan -> 411
    Pacific__Tahiti -> 412
    Pacific__Tarawa -> 413
    Pacific__Tongatapu -> 414
    Pacific__Truk -> 415
    Pacific__Wake -> 416
    Pacific__Wallis -> 417
    Etc__UTC -> 418
    Etc__GMT -> 419
    UTC -> 420

toString :: TimeZone -> String
toString = case _ of
  Africa__Abidjan -> "Africa/Abidjan"
  Africa__Accra -> "Africa/Accra"
  Africa__Addis_Ababa -> "Africa/Addis_Ababa"
  Africa__Algiers -> "Africa/Algiers"
  Africa__Asmera -> "Africa/Asmera"
  Africa__Bamako -> "Africa/Bamako"
  Africa__Bangui -> "Africa/Bangui"
  Africa__Banjul -> "Africa/Banjul"
  Africa__Bissau -> "Africa/Bissau"
  Africa__Blantyre -> "Africa/Blantyre"
  Africa__Brazzaville -> "Africa/Brazzaville"
  Africa__Bujumbura -> "Africa/Bujumbura"
  Africa__Cairo -> "Africa/Cairo"
  Africa__Casablanca -> "Africa/Casablanca"
  Africa__Ceuta -> "Africa/Ceuta"
  Africa__Conakry -> "Africa/Conakry"
  Africa__Dakar -> "Africa/Dakar"
  Africa__Dar_es_Salaam -> "Africa/Dar_es_Salaam"
  Africa__Djibouti -> "Africa/Djibouti"
  Africa__Douala -> "Africa/Douala"
  Africa__El_Aaiun -> "Africa/El_Aaiun"
  Africa__Freetown -> "Africa/Freetown"
  Africa__Gaborone -> "Africa/Gaborone"
  Africa__Harare -> "Africa/Harare"
  Africa__Johannesburg -> "Africa/Johannesburg"
  Africa__Juba -> "Africa/Juba"
  Africa__Kampala -> "Africa/Kampala"
  Africa__Khartoum -> "Africa/Khartoum"
  Africa__Kigali -> "Africa/Kigali"
  Africa__Kinshasa -> "Africa/Kinshasa"
  Africa__Lagos -> "Africa/Lagos"
  Africa__Libreville -> "Africa/Libreville"
  Africa__Lome -> "Africa/Lome"
  Africa__Luanda -> "Africa/Luanda"
  Africa__Lubumbashi -> "Africa/Lubumbashi"
  Africa__Lusaka -> "Africa/Lusaka"
  Africa__Malabo -> "Africa/Malabo"
  Africa__Maputo -> "Africa/Maputo"
  Africa__Maseru -> "Africa/Maseru"
  Africa__Mbabane -> "Africa/Mbabane"
  Africa__Mogadishu -> "Africa/Mogadishu"
  Africa__Monrovia -> "Africa/Monrovia"
  Africa__Nairobi -> "Africa/Nairobi"
  Africa__Ndjamena -> "Africa/Ndjamena"
  Africa__Niamey -> "Africa/Niamey"
  Africa__Nouakchott -> "Africa/Nouakchott"
  Africa__Ouagadougou -> "Africa/Ouagadougou"
  Africa__Porto_Novo -> "Africa/Porto-Novo"
  Africa__Sao_Tome -> "Africa/Sao_Tome"
  Africa__Tripoli -> "Africa/Tripoli"
  Africa__Tunis -> "Africa/Tunis"
  Africa__Windhoek -> "Africa/Windhoek"
  America__Adak -> "America/Adak"
  America__Anchorage -> "America/Anchorage"
  America__Anguilla -> "America/Anguilla"
  America__Antigua -> "America/Antigua"
  America__Araguaina -> "America/Araguaina"
  America__Argentina__La_Rioja -> "America/Argentina/La_Rioja"
  America__Argentina__Rio_Gallegos -> "America/Argentina/Rio_Gallegos"
  America__Argentina__Salta -> "America/Argentina/Salta"
  America__Argentina__San_Juan -> "America/Argentina/San_Juan"
  America__Argentina__San_Luis -> "America/Argentina/San_Luis"
  America__Argentina__Tucuman -> "America/Argentina/Tucuman"
  America__Argentina__Ushuaia -> "America/Argentina/Ushuaia"
  America__Aruba -> "America/Aruba"
  America__Asuncion -> "America/Asuncion"
  America__Bahia -> "America/Bahia"
  America__Bahia_Banderas -> "America/Bahia_Banderas"
  America__Barbados -> "America/Barbados"
  America__Belem -> "America/Belem"
  America__Belize -> "America/Belize"
  America__Blanc_Sablon -> "America/Blanc-Sablon"
  America__Boa_Vista -> "America/Boa_Vista"
  America__Bogota -> "America/Bogota"
  America__Boise -> "America/Boise"
  America__Buenos_Aires -> "America/Buenos_Aires"
  America__Cambridge_Bay -> "America/Cambridge_Bay"
  America__Campo_Grande -> "America/Campo_Grande"
  America__Cancun -> "America/Cancun"
  America__Caracas -> "America/Caracas"
  America__Catamarca -> "America/Catamarca"
  America__Cayenne -> "America/Cayenne"
  America__Cayman -> "America/Cayman"
  America__Chicago -> "America/Chicago"
  America__Chihuahua -> "America/Chihuahua"
  America__Ciudad_Juarez -> "America/Ciudad_Juarez"
  America__Coral_Harbour -> "America/Coral_Harbour"
  America__Cordoba -> "America/Cordoba"
  America__Costa_Rica -> "America/Costa_Rica"
  America__Coyhaique -> "America/Coyhaique"
  America__Creston -> "America/Creston"
  America__Cuiaba -> "America/Cuiaba"
  America__Curacao -> "America/Curacao"
  America__Danmarkshavn -> "America/Danmarkshavn"
  America__Dawson -> "America/Dawson"
  America__Dawson_Creek -> "America/Dawson_Creek"
  America__Denver -> "America/Denver"
  America__Detroit -> "America/Detroit"
  America__Dominica -> "America/Dominica"
  America__Edmonton -> "America/Edmonton"
  America__Eirunepe -> "America/Eirunepe"
  America__El_Salvador -> "America/El_Salvador"
  America__Fort_Nelson -> "America/Fort_Nelson"
  America__Fortaleza -> "America/Fortaleza"
  America__Glace_Bay -> "America/Glace_Bay"
  America__Godthab -> "America/Godthab"
  America__Goose_Bay -> "America/Goose_Bay"
  America__Grand_Turk -> "America/Grand_Turk"
  America__Grenada -> "America/Grenada"
  America__Guadeloupe -> "America/Guadeloupe"
  America__Guatemala -> "America/Guatemala"
  America__Guayaquil -> "America/Guayaquil"
  America__Guyana -> "America/Guyana"
  America__Halifax -> "America/Halifax"
  America__Havana -> "America/Havana"
  America__Hermosillo -> "America/Hermosillo"
  America__Indiana__Knox -> "America/Indiana/Knox"
  America__Indiana__Marengo -> "America/Indiana/Marengo"
  America__Indiana__Petersburg -> "America/Indiana/Petersburg"
  America__Indiana__Tell_City -> "America/Indiana/Tell_City"
  America__Indiana__Vevay -> "America/Indiana/Vevay"
  America__Indiana__Vincennes -> "America/Indiana/Vincennes"
  America__Indiana__Winamac -> "America/Indiana/Winamac"
  America__Indianapolis -> "America/Indianapolis"
  America__Inuvik -> "America/Inuvik"
  America__Iqaluit -> "America/Iqaluit"
  America__Jamaica -> "America/Jamaica"
  America__Jujuy -> "America/Jujuy"
  America__Juneau -> "America/Juneau"
  America__Kentucky__Monticello -> "America/Kentucky/Monticello"
  America__Kralendijk -> "America/Kralendijk"
  America__La_Paz -> "America/La_Paz"
  America__Lima -> "America/Lima"
  America__Los_Angeles -> "America/Los_Angeles"
  America__Louisville -> "America/Louisville"
  America__Lower_Princes -> "America/Lower_Princes"
  America__Maceio -> "America/Maceio"
  America__Managua -> "America/Managua"
  America__Manaus -> "America/Manaus"
  America__Marigot -> "America/Marigot"
  America__Martinique -> "America/Martinique"
  America__Matamoros -> "America/Matamoros"
  America__Mazatlan -> "America/Mazatlan"
  America__Mendoza -> "America/Mendoza"
  America__Menominee -> "America/Menominee"
  America__Merida -> "America/Merida"
  America__Metlakatla -> "America/Metlakatla"
  America__Mexico_City -> "America/Mexico_City"
  America__Miquelon -> "America/Miquelon"
  America__Moncton -> "America/Moncton"
  America__Monterrey -> "America/Monterrey"
  America__Montevideo -> "America/Montevideo"
  America__Montserrat -> "America/Montserrat"
  America__Nassau -> "America/Nassau"
  America__New_York -> "America/New_York"
  America__Nome -> "America/Nome"
  America__Noronha -> "America/Noronha"
  America__North_Dakota__Beulah -> "America/North_Dakota/Beulah"
  America__North_Dakota__Center -> "America/North_Dakota/Center"
  America__North_Dakota__New_Salem -> "America/North_Dakota/New_Salem"
  America__Ojinaga -> "America/Ojinaga"
  America__Panama -> "America/Panama"
  America__Paramaribo -> "America/Paramaribo"
  America__Phoenix -> "America/Phoenix"
  America__Port_au_Prince -> "America/Port-au-Prince"
  America__Port_of_Spain -> "America/Port_of_Spain"
  America__Porto_Velho -> "America/Porto_Velho"
  America__Puerto_Rico -> "America/Puerto_Rico"
  America__Punta_Arenas -> "America/Punta_Arenas"
  America__Rankin_Inlet -> "America/Rankin_Inlet"
  America__Recife -> "America/Recife"
  America__Regina -> "America/Regina"
  America__Resolute -> "America/Resolute"
  America__Rio_Branco -> "America/Rio_Branco"
  America__Santarem -> "America/Santarem"
  America__Santiago -> "America/Santiago"
  America__Santo_Domingo -> "America/Santo_Domingo"
  America__Sao_Paulo -> "America/Sao_Paulo"
  America__Scoresbysund -> "America/Scoresbysund"
  America__Sitka -> "America/Sitka"
  America__St_Barthelemy -> "America/St_Barthelemy"
  America__St_Johns -> "America/St_Johns"
  America__St_Kitts -> "America/St_Kitts"
  America__St_Lucia -> "America/St_Lucia"
  America__St_Thomas -> "America/St_Thomas"
  America__St_Vincent -> "America/St_Vincent"
  America__Swift_Current -> "America/Swift_Current"
  America__Tegucigalpa -> "America/Tegucigalpa"
  America__Thule -> "America/Thule"
  America__Tijuana -> "America/Tijuana"
  America__Toronto -> "America/Toronto"
  America__Tortola -> "America/Tortola"
  America__Vancouver -> "America/Vancouver"
  America__Whitehorse -> "America/Whitehorse"
  America__Winnipeg -> "America/Winnipeg"
  America__Yakutat -> "America/Yakutat"
  Antarctica__Casey -> "Antarctica/Casey"
  Antarctica__Davis -> "Antarctica/Davis"
  Antarctica__DumontDUrville -> "Antarctica/DumontDUrville"
  Antarctica__Macquarie -> "Antarctica/Macquarie"
  Antarctica__Mawson -> "Antarctica/Mawson"
  Antarctica__McMurdo -> "Antarctica/McMurdo"
  Antarctica__Palmer -> "Antarctica/Palmer"
  Antarctica__Rothera -> "Antarctica/Rothera"
  Antarctica__Syowa -> "Antarctica/Syowa"
  Antarctica__Troll -> "Antarctica/Troll"
  Antarctica__Vostok -> "Antarctica/Vostok"
  Arctic__Longyearbyen -> "Arctic/Longyearbyen"
  Asia__Aden -> "Asia/Aden"
  Asia__Almaty -> "Asia/Almaty"
  Asia__Amman -> "Asia/Amman"
  Asia__Anadyr -> "Asia/Anadyr"
  Asia__Aqtau -> "Asia/Aqtau"
  Asia__Aqtobe -> "Asia/Aqtobe"
  Asia__Ashgabat -> "Asia/Ashgabat"
  Asia__Atyrau -> "Asia/Atyrau"
  Asia__Baghdad -> "Asia/Baghdad"
  Asia__Bahrain -> "Asia/Bahrain"
  Asia__Baku -> "Asia/Baku"
  Asia__Bangkok -> "Asia/Bangkok"
  Asia__Barnaul -> "Asia/Barnaul"
  Asia__Beirut -> "Asia/Beirut"
  Asia__Bishkek -> "Asia/Bishkek"
  Asia__Brunei -> "Asia/Brunei"
  Asia__Calcutta -> "Asia/Calcutta"
  Asia__Chita -> "Asia/Chita"
  Asia__Colombo -> "Asia/Colombo"
  Asia__Damascus -> "Asia/Damascus"
  Asia__Dhaka -> "Asia/Dhaka"
  Asia__Dili -> "Asia/Dili"
  Asia__Dubai -> "Asia/Dubai"
  Asia__Dushanbe -> "Asia/Dushanbe"
  Asia__Famagusta -> "Asia/Famagusta"
  Asia__Gaza -> "Asia/Gaza"
  Asia__Hebron -> "Asia/Hebron"
  Asia__Hong_Kong -> "Asia/Hong_Kong"
  Asia__Hovd -> "Asia/Hovd"
  Asia__Irkutsk -> "Asia/Irkutsk"
  Asia__Jakarta -> "Asia/Jakarta"
  Asia__Jayapura -> "Asia/Jayapura"
  Asia__Jerusalem -> "Asia/Jerusalem"
  Asia__Kabul -> "Asia/Kabul"
  Asia__Kamchatka -> "Asia/Kamchatka"
  Asia__Karachi -> "Asia/Karachi"
  Asia__Katmandu -> "Asia/Katmandu"
  Asia__Khandyga -> "Asia/Khandyga"
  Asia__Krasnoyarsk -> "Asia/Krasnoyarsk"
  Asia__Kuala_Lumpur -> "Asia/Kuala_Lumpur"
  Asia__Kuching -> "Asia/Kuching"
  Asia__Kuwait -> "Asia/Kuwait"
  Asia__Macau -> "Asia/Macau"
  Asia__Magadan -> "Asia/Magadan"
  Asia__Makassar -> "Asia/Makassar"
  Asia__Manila -> "Asia/Manila"
  Asia__Muscat -> "Asia/Muscat"
  Asia__Nicosia -> "Asia/Nicosia"
  Asia__Novokuznetsk -> "Asia/Novokuznetsk"
  Asia__Novosibirsk -> "Asia/Novosibirsk"
  Asia__Omsk -> "Asia/Omsk"
  Asia__Oral -> "Asia/Oral"
  Asia__Phnom_Penh -> "Asia/Phnom_Penh"
  Asia__Pontianak -> "Asia/Pontianak"
  Asia__Pyongyang -> "Asia/Pyongyang"
  Asia__Qatar -> "Asia/Qatar"
  Asia__Qostanay -> "Asia/Qostanay"
  Asia__Qyzylorda -> "Asia/Qyzylorda"
  Asia__Rangoon -> "Asia/Rangoon"
  Asia__Riyadh -> "Asia/Riyadh"
  Asia__Saigon -> "Asia/Saigon"
  Asia__Sakhalin -> "Asia/Sakhalin"
  Asia__Samarkand -> "Asia/Samarkand"
  Asia__Seoul -> "Asia/Seoul"
  Asia__Shanghai -> "Asia/Shanghai"
  Asia__Singapore -> "Asia/Singapore"
  Asia__Srednekolymsk -> "Asia/Srednekolymsk"
  Asia__Taipei -> "Asia/Taipei"
  Asia__Tashkent -> "Asia/Tashkent"
  Asia__Tbilisi -> "Asia/Tbilisi"
  Asia__Tehran -> "Asia/Tehran"
  Asia__Thimphu -> "Asia/Thimphu"
  Asia__Tokyo -> "Asia/Tokyo"
  Asia__Tomsk -> "Asia/Tomsk"
  Asia__Ulaanbaatar -> "Asia/Ulaanbaatar"
  Asia__Urumqi -> "Asia/Urumqi"
  Asia__Ust_Nera -> "Asia/Ust-Nera"
  Asia__Vientiane -> "Asia/Vientiane"
  Asia__Vladivostok -> "Asia/Vladivostok"
  Asia__Yakutsk -> "Asia/Yakutsk"
  Asia__Yekaterinburg -> "Asia/Yekaterinburg"
  Asia__Yerevan -> "Asia/Yerevan"
  Atlantic__Azores -> "Atlantic/Azores"
  Atlantic__Bermuda -> "Atlantic/Bermuda"
  Atlantic__Canary -> "Atlantic/Canary"
  Atlantic__Cape_Verde -> "Atlantic/Cape_Verde"
  Atlantic__Faeroe -> "Atlantic/Faeroe"
  Atlantic__Madeira -> "Atlantic/Madeira"
  Atlantic__Reykjavik -> "Atlantic/Reykjavik"
  Atlantic__South_Georgia -> "Atlantic/South_Georgia"
  Atlantic__St_Helena -> "Atlantic/St_Helena"
  Atlantic__Stanley -> "Atlantic/Stanley"
  Australia__Adelaide -> "Australia/Adelaide"
  Australia__Brisbane -> "Australia/Brisbane"
  Australia__Broken_Hill -> "Australia/Broken_Hill"
  Australia__Darwin -> "Australia/Darwin"
  Australia__Eucla -> "Australia/Eucla"
  Australia__Hobart -> "Australia/Hobart"
  Australia__Lindeman -> "Australia/Lindeman"
  Australia__Lord_Howe -> "Australia/Lord_Howe"
  Australia__Melbourne -> "Australia/Melbourne"
  Australia__Perth -> "Australia/Perth"
  Australia__Sydney -> "Australia/Sydney"
  Europe__Amsterdam -> "Europe/Amsterdam"
  Europe__Andorra -> "Europe/Andorra"
  Europe__Astrakhan -> "Europe/Astrakhan"
  Europe__Athens -> "Europe/Athens"
  Europe__Belgrade -> "Europe/Belgrade"
  Europe__Berlin -> "Europe/Berlin"
  Europe__Bratislava -> "Europe/Bratislava"
  Europe__Brussels -> "Europe/Brussels"
  Europe__Bucharest -> "Europe/Bucharest"
  Europe__Budapest -> "Europe/Budapest"
  Europe__Busingen -> "Europe/Busingen"
  Europe__Chisinau -> "Europe/Chisinau"
  Europe__Copenhagen -> "Europe/Copenhagen"
  Europe__Dublin -> "Europe/Dublin"
  Europe__Gibraltar -> "Europe/Gibraltar"
  Europe__Guernsey -> "Europe/Guernsey"
  Europe__Helsinki -> "Europe/Helsinki"
  Europe__Isle_of_Man -> "Europe/Isle_of_Man"
  Europe__Istanbul -> "Europe/Istanbul"
  Europe__Jersey -> "Europe/Jersey"
  Europe__Kaliningrad -> "Europe/Kaliningrad"
  Europe__Kiev -> "Europe/Kiev"
  Europe__Kirov -> "Europe/Kirov"
  Europe__Lisbon -> "Europe/Lisbon"
  Europe__Ljubljana -> "Europe/Ljubljana"
  Europe__London -> "Europe/London"
  Europe__Luxembourg -> "Europe/Luxembourg"
  Europe__Madrid -> "Europe/Madrid"
  Europe__Malta -> "Europe/Malta"
  Europe__Mariehamn -> "Europe/Mariehamn"
  Europe__Minsk -> "Europe/Minsk"
  Europe__Monaco -> "Europe/Monaco"
  Europe__Moscow -> "Europe/Moscow"
  Europe__Oslo -> "Europe/Oslo"
  Europe__Paris -> "Europe/Paris"
  Europe__Podgorica -> "Europe/Podgorica"
  Europe__Prague -> "Europe/Prague"
  Europe__Riga -> "Europe/Riga"
  Europe__Rome -> "Europe/Rome"
  Europe__Samara -> "Europe/Samara"
  Europe__San_Marino -> "Europe/San_Marino"
  Europe__Sarajevo -> "Europe/Sarajevo"
  Europe__Saratov -> "Europe/Saratov"
  Europe__Simferopol -> "Europe/Simferopol"
  Europe__Skopje -> "Europe/Skopje"
  Europe__Sofia -> "Europe/Sofia"
  Europe__Stockholm -> "Europe/Stockholm"
  Europe__Tallinn -> "Europe/Tallinn"
  Europe__Tirane -> "Europe/Tirane"
  Europe__Ulyanovsk -> "Europe/Ulyanovsk"
  Europe__Vaduz -> "Europe/Vaduz"
  Europe__Vatican -> "Europe/Vatican"
  Europe__Vienna -> "Europe/Vienna"
  Europe__Vilnius -> "Europe/Vilnius"
  Europe__Volgograd -> "Europe/Volgograd"
  Europe__Warsaw -> "Europe/Warsaw"
  Europe__Zagreb -> "Europe/Zagreb"
  Europe__Zurich -> "Europe/Zurich"
  Indian__Antananarivo -> "Indian/Antananarivo"
  Indian__Chagos -> "Indian/Chagos"
  Indian__Christmas -> "Indian/Christmas"
  Indian__Cocos -> "Indian/Cocos"
  Indian__Comoro -> "Indian/Comoro"
  Indian__Kerguelen -> "Indian/Kerguelen"
  Indian__Mahe -> "Indian/Mahe"
  Indian__Maldives -> "Indian/Maldives"
  Indian__Mauritius -> "Indian/Mauritius"
  Indian__Mayotte -> "Indian/Mayotte"
  Indian__Reunion -> "Indian/Reunion"
  Pacific__Apia -> "Pacific/Apia"
  Pacific__Auckland -> "Pacific/Auckland"
  Pacific__Bougainville -> "Pacific/Bougainville"
  Pacific__Chatham -> "Pacific/Chatham"
  Pacific__Easter -> "Pacific/Easter"
  Pacific__Efate -> "Pacific/Efate"
  Pacific__Enderbury -> "Pacific/Enderbury"
  Pacific__Fakaofo -> "Pacific/Fakaofo"
  Pacific__Fiji -> "Pacific/Fiji"
  Pacific__Funafuti -> "Pacific/Funafuti"
  Pacific__Galapagos -> "Pacific/Galapagos"
  Pacific__Gambier -> "Pacific/Gambier"
  Pacific__Guadalcanal -> "Pacific/Guadalcanal"
  Pacific__Guam -> "Pacific/Guam"
  Pacific__Honolulu -> "Pacific/Honolulu"
  Pacific__Kiritimati -> "Pacific/Kiritimati"
  Pacific__Kosrae -> "Pacific/Kosrae"
  Pacific__Kwajalein -> "Pacific/Kwajalein"
  Pacific__Majuro -> "Pacific/Majuro"
  Pacific__Marquesas -> "Pacific/Marquesas"
  Pacific__Midway -> "Pacific/Midway"
  Pacific__Nauru -> "Pacific/Nauru"
  Pacific__Niue -> "Pacific/Niue"
  Pacific__Norfolk -> "Pacific/Norfolk"
  Pacific__Noumea -> "Pacific/Noumea"
  Pacific__Pago_Pago -> "Pacific/Pago_Pago"
  Pacific__Palau -> "Pacific/Palau"
  Pacific__Pitcairn -> "Pacific/Pitcairn"
  Pacific__Ponape -> "Pacific/Ponape"
  Pacific__Port_Moresby -> "Pacific/Port_Moresby"
  Pacific__Rarotonga -> "Pacific/Rarotonga"
  Pacific__Saipan -> "Pacific/Saipan"
  Pacific__Tahiti -> "Pacific/Tahiti"
  Pacific__Tarawa -> "Pacific/Tarawa"
  Pacific__Tongatapu -> "Pacific/Tongatapu"
  Pacific__Truk -> "Pacific/Truk"
  Pacific__Wake -> "Pacific/Wake"
  Pacific__Wallis -> "Pacific/Wallis"
  Etc__UTC -> "Etc/UTC"
  Etc__GMT -> "Etc/GMT"
  UTC -> "UTC"

fromString :: String -> Maybe TimeZone
fromString = case _ of
  "Africa/Abidjan" -> Just Africa__Abidjan
  "Africa/Accra" -> Just Africa__Accra
  "Africa/Addis_Ababa" -> Just Africa__Addis_Ababa
  "Africa/Algiers" -> Just Africa__Algiers
  "Africa/Asmera" -> Just Africa__Asmera
  "Africa/Bamako" -> Just Africa__Bamako
  "Africa/Bangui" -> Just Africa__Bangui
  "Africa/Banjul" -> Just Africa__Banjul
  "Africa/Bissau" -> Just Africa__Bissau
  "Africa/Blantyre" -> Just Africa__Blantyre
  "Africa/Brazzaville" -> Just Africa__Brazzaville
  "Africa/Bujumbura" -> Just Africa__Bujumbura
  "Africa/Cairo" -> Just Africa__Cairo
  "Africa/Casablanca" -> Just Africa__Casablanca
  "Africa/Ceuta" -> Just Africa__Ceuta
  "Africa/Conakry" -> Just Africa__Conakry
  "Africa/Dakar" -> Just Africa__Dakar
  "Africa/Dar_es_Salaam" -> Just Africa__Dar_es_Salaam
  "Africa/Djibouti" -> Just Africa__Djibouti
  "Africa/Douala" -> Just Africa__Douala
  "Africa/El_Aaiun" -> Just Africa__El_Aaiun
  "Africa/Freetown" -> Just Africa__Freetown
  "Africa/Gaborone" -> Just Africa__Gaborone
  "Africa/Harare" -> Just Africa__Harare
  "Africa/Johannesburg" -> Just Africa__Johannesburg
  "Africa/Juba" -> Just Africa__Juba
  "Africa/Kampala" -> Just Africa__Kampala
  "Africa/Khartoum" -> Just Africa__Khartoum
  "Africa/Kigali" -> Just Africa__Kigali
  "Africa/Kinshasa" -> Just Africa__Kinshasa
  "Africa/Lagos" -> Just Africa__Lagos
  "Africa/Libreville" -> Just Africa__Libreville
  "Africa/Lome" -> Just Africa__Lome
  "Africa/Luanda" -> Just Africa__Luanda
  "Africa/Lubumbashi" -> Just Africa__Lubumbashi
  "Africa/Lusaka" -> Just Africa__Lusaka
  "Africa/Malabo" -> Just Africa__Malabo
  "Africa/Maputo" -> Just Africa__Maputo
  "Africa/Maseru" -> Just Africa__Maseru
  "Africa/Mbabane" -> Just Africa__Mbabane
  "Africa/Mogadishu" -> Just Africa__Mogadishu
  "Africa/Monrovia" -> Just Africa__Monrovia
  "Africa/Nairobi" -> Just Africa__Nairobi
  "Africa/Ndjamena" -> Just Africa__Ndjamena
  "Africa/Niamey" -> Just Africa__Niamey
  "Africa/Nouakchott" -> Just Africa__Nouakchott
  "Africa/Ouagadougou" -> Just Africa__Ouagadougou
  "Africa/Porto-Novo" -> Just Africa__Porto_Novo
  "Africa/Sao_Tome" -> Just Africa__Sao_Tome
  "Africa/Tripoli" -> Just Africa__Tripoli
  "Africa/Tunis" -> Just Africa__Tunis
  "Africa/Windhoek" -> Just Africa__Windhoek
  "America/Adak" -> Just America__Adak
  "America/Anchorage" -> Just America__Anchorage
  "America/Anguilla" -> Just America__Anguilla
  "America/Antigua" -> Just America__Antigua
  "America/Araguaina" -> Just America__Araguaina
  "America/Argentina/La_Rioja" -> Just America__Argentina__La_Rioja
  "America/Argentina/Rio_Gallegos" -> Just America__Argentina__Rio_Gallegos
  "America/Argentina/Salta" -> Just America__Argentina__Salta
  "America/Argentina/San_Juan" -> Just America__Argentina__San_Juan
  "America/Argentina/San_Luis" -> Just America__Argentina__San_Luis
  "America/Argentina/Tucuman" -> Just America__Argentina__Tucuman
  "America/Argentina/Ushuaia" -> Just America__Argentina__Ushuaia
  "America/Aruba" -> Just America__Aruba
  "America/Asuncion" -> Just America__Asuncion
  "America/Bahia" -> Just America__Bahia
  "America/Bahia_Banderas" -> Just America__Bahia_Banderas
  "America/Barbados" -> Just America__Barbados
  "America/Belem" -> Just America__Belem
  "America/Belize" -> Just America__Belize
  "America/Blanc-Sablon" -> Just America__Blanc_Sablon
  "America/Boa_Vista" -> Just America__Boa_Vista
  "America/Bogota" -> Just America__Bogota
  "America/Boise" -> Just America__Boise
  "America/Buenos_Aires" -> Just America__Buenos_Aires
  "America/Cambridge_Bay" -> Just America__Cambridge_Bay
  "America/Campo_Grande" -> Just America__Campo_Grande
  "America/Cancun" -> Just America__Cancun
  "America/Caracas" -> Just America__Caracas
  "America/Catamarca" -> Just America__Catamarca
  "America/Cayenne" -> Just America__Cayenne
  "America/Cayman" -> Just America__Cayman
  "America/Chicago" -> Just America__Chicago
  "America/Chihuahua" -> Just America__Chihuahua
  "America/Ciudad_Juarez" -> Just America__Ciudad_Juarez
  "America/Coral_Harbour" -> Just America__Coral_Harbour
  "America/Cordoba" -> Just America__Cordoba
  "America/Costa_Rica" -> Just America__Costa_Rica
  "America/Coyhaique" -> Just America__Coyhaique
  "America/Creston" -> Just America__Creston
  "America/Cuiaba" -> Just America__Cuiaba
  "America/Curacao" -> Just America__Curacao
  "America/Danmarkshavn" -> Just America__Danmarkshavn
  "America/Dawson" -> Just America__Dawson
  "America/Dawson_Creek" -> Just America__Dawson_Creek
  "America/Denver" -> Just America__Denver
  "America/Detroit" -> Just America__Detroit
  "America/Dominica" -> Just America__Dominica
  "America/Edmonton" -> Just America__Edmonton
  "America/Eirunepe" -> Just America__Eirunepe
  "America/El_Salvador" -> Just America__El_Salvador
  "America/Fort_Nelson" -> Just America__Fort_Nelson
  "America/Fortaleza" -> Just America__Fortaleza
  "America/Glace_Bay" -> Just America__Glace_Bay
  "America/Godthab" -> Just America__Godthab
  "America/Goose_Bay" -> Just America__Goose_Bay
  "America/Grand_Turk" -> Just America__Grand_Turk
  "America/Grenada" -> Just America__Grenada
  "America/Guadeloupe" -> Just America__Guadeloupe
  "America/Guatemala" -> Just America__Guatemala
  "America/Guayaquil" -> Just America__Guayaquil
  "America/Guyana" -> Just America__Guyana
  "America/Halifax" -> Just America__Halifax
  "America/Havana" -> Just America__Havana
  "America/Hermosillo" -> Just America__Hermosillo
  "America/Indiana/Knox" -> Just America__Indiana__Knox
  "America/Indiana/Marengo" -> Just America__Indiana__Marengo
  "America/Indiana/Petersburg" -> Just America__Indiana__Petersburg
  "America/Indiana/Tell_City" -> Just America__Indiana__Tell_City
  "America/Indiana/Vevay" -> Just America__Indiana__Vevay
  "America/Indiana/Vincennes" -> Just America__Indiana__Vincennes
  "America/Indiana/Winamac" -> Just America__Indiana__Winamac
  "America/Indianapolis" -> Just America__Indianapolis
  "America/Inuvik" -> Just America__Inuvik
  "America/Iqaluit" -> Just America__Iqaluit
  "America/Jamaica" -> Just America__Jamaica
  "America/Jujuy" -> Just America__Jujuy
  "America/Juneau" -> Just America__Juneau
  "America/Kentucky/Monticello" -> Just America__Kentucky__Monticello
  "America/Kralendijk" -> Just America__Kralendijk
  "America/La_Paz" -> Just America__La_Paz
  "America/Lima" -> Just America__Lima
  "America/Los_Angeles" -> Just America__Los_Angeles
  "America/Louisville" -> Just America__Louisville
  "America/Lower_Princes" -> Just America__Lower_Princes
  "America/Maceio" -> Just America__Maceio
  "America/Managua" -> Just America__Managua
  "America/Manaus" -> Just America__Manaus
  "America/Marigot" -> Just America__Marigot
  "America/Martinique" -> Just America__Martinique
  "America/Matamoros" -> Just America__Matamoros
  "America/Mazatlan" -> Just America__Mazatlan
  "America/Mendoza" -> Just America__Mendoza
  "America/Menominee" -> Just America__Menominee
  "America/Merida" -> Just America__Merida
  "America/Metlakatla" -> Just America__Metlakatla
  "America/Mexico_City" -> Just America__Mexico_City
  "America/Miquelon" -> Just America__Miquelon
  "America/Moncton" -> Just America__Moncton
  "America/Monterrey" -> Just America__Monterrey
  "America/Montevideo" -> Just America__Montevideo
  "America/Montserrat" -> Just America__Montserrat
  "America/Nassau" -> Just America__Nassau
  "America/New_York" -> Just America__New_York
  "America/Nome" -> Just America__Nome
  "America/Noronha" -> Just America__Noronha
  "America/North_Dakota/Beulah" -> Just America__North_Dakota__Beulah
  "America/North_Dakota/Center" -> Just America__North_Dakota__Center
  "America/North_Dakota/New_Salem" -> Just America__North_Dakota__New_Salem
  "America/Ojinaga" -> Just America__Ojinaga
  "America/Panama" -> Just America__Panama
  "America/Paramaribo" -> Just America__Paramaribo
  "America/Phoenix" -> Just America__Phoenix
  "America/Port-au-Prince" -> Just America__Port_au_Prince
  "America/Port_of_Spain" -> Just America__Port_of_Spain
  "America/Porto_Velho" -> Just America__Porto_Velho
  "America/Puerto_Rico" -> Just America__Puerto_Rico
  "America/Punta_Arenas" -> Just America__Punta_Arenas
  "America/Rankin_Inlet" -> Just America__Rankin_Inlet
  "America/Recife" -> Just America__Recife
  "America/Regina" -> Just America__Regina
  "America/Resolute" -> Just America__Resolute
  "America/Rio_Branco" -> Just America__Rio_Branco
  "America/Santarem" -> Just America__Santarem
  "America/Santiago" -> Just America__Santiago
  "America/Santo_Domingo" -> Just America__Santo_Domingo
  "America/Sao_Paulo" -> Just America__Sao_Paulo
  "America/Scoresbysund" -> Just America__Scoresbysund
  "America/Sitka" -> Just America__Sitka
  "America/St_Barthelemy" -> Just America__St_Barthelemy
  "America/St_Johns" -> Just America__St_Johns
  "America/St_Kitts" -> Just America__St_Kitts
  "America/St_Lucia" -> Just America__St_Lucia
  "America/St_Thomas" -> Just America__St_Thomas
  "America/St_Vincent" -> Just America__St_Vincent
  "America/Swift_Current" -> Just America__Swift_Current
  "America/Tegucigalpa" -> Just America__Tegucigalpa
  "America/Thule" -> Just America__Thule
  "America/Tijuana" -> Just America__Tijuana
  "America/Toronto" -> Just America__Toronto
  "America/Tortola" -> Just America__Tortola
  "America/Vancouver" -> Just America__Vancouver
  "America/Whitehorse" -> Just America__Whitehorse
  "America/Winnipeg" -> Just America__Winnipeg
  "America/Yakutat" -> Just America__Yakutat
  "Antarctica/Casey" -> Just Antarctica__Casey
  "Antarctica/Davis" -> Just Antarctica__Davis
  "Antarctica/DumontDUrville" -> Just Antarctica__DumontDUrville
  "Antarctica/Macquarie" -> Just Antarctica__Macquarie
  "Antarctica/Mawson" -> Just Antarctica__Mawson
  "Antarctica/McMurdo" -> Just Antarctica__McMurdo
  "Antarctica/Palmer" -> Just Antarctica__Palmer
  "Antarctica/Rothera" -> Just Antarctica__Rothera
  "Antarctica/Syowa" -> Just Antarctica__Syowa
  "Antarctica/Troll" -> Just Antarctica__Troll
  "Antarctica/Vostok" -> Just Antarctica__Vostok
  "Arctic/Longyearbyen" -> Just Arctic__Longyearbyen
  "Asia/Aden" -> Just Asia__Aden
  "Asia/Almaty" -> Just Asia__Almaty
  "Asia/Amman" -> Just Asia__Amman
  "Asia/Anadyr" -> Just Asia__Anadyr
  "Asia/Aqtau" -> Just Asia__Aqtau
  "Asia/Aqtobe" -> Just Asia__Aqtobe
  "Asia/Ashgabat" -> Just Asia__Ashgabat
  "Asia/Atyrau" -> Just Asia__Atyrau
  "Asia/Baghdad" -> Just Asia__Baghdad
  "Asia/Bahrain" -> Just Asia__Bahrain
  "Asia/Baku" -> Just Asia__Baku
  "Asia/Bangkok" -> Just Asia__Bangkok
  "Asia/Barnaul" -> Just Asia__Barnaul
  "Asia/Beirut" -> Just Asia__Beirut
  "Asia/Bishkek" -> Just Asia__Bishkek
  "Asia/Brunei" -> Just Asia__Brunei
  "Asia/Calcutta" -> Just Asia__Calcutta
  "Asia/Chita" -> Just Asia__Chita
  "Asia/Colombo" -> Just Asia__Colombo
  "Asia/Damascus" -> Just Asia__Damascus
  "Asia/Dhaka" -> Just Asia__Dhaka
  "Asia/Dili" -> Just Asia__Dili
  "Asia/Dubai" -> Just Asia__Dubai
  "Asia/Dushanbe" -> Just Asia__Dushanbe
  "Asia/Famagusta" -> Just Asia__Famagusta
  "Asia/Gaza" -> Just Asia__Gaza
  "Asia/Hebron" -> Just Asia__Hebron
  "Asia/Hong_Kong" -> Just Asia__Hong_Kong
  "Asia/Hovd" -> Just Asia__Hovd
  "Asia/Irkutsk" -> Just Asia__Irkutsk
  "Asia/Jakarta" -> Just Asia__Jakarta
  "Asia/Jayapura" -> Just Asia__Jayapura
  "Asia/Jerusalem" -> Just Asia__Jerusalem
  "Asia/Kabul" -> Just Asia__Kabul
  "Asia/Kamchatka" -> Just Asia__Kamchatka
  "Asia/Karachi" -> Just Asia__Karachi
  "Asia/Katmandu" -> Just Asia__Katmandu
  "Asia/Khandyga" -> Just Asia__Khandyga
  "Asia/Krasnoyarsk" -> Just Asia__Krasnoyarsk
  "Asia/Kuala_Lumpur" -> Just Asia__Kuala_Lumpur
  "Asia/Kuching" -> Just Asia__Kuching
  "Asia/Kuwait" -> Just Asia__Kuwait
  "Asia/Macau" -> Just Asia__Macau
  "Asia/Magadan" -> Just Asia__Magadan
  "Asia/Makassar" -> Just Asia__Makassar
  "Asia/Manila" -> Just Asia__Manila
  "Asia/Muscat" -> Just Asia__Muscat
  "Asia/Nicosia" -> Just Asia__Nicosia
  "Asia/Novokuznetsk" -> Just Asia__Novokuznetsk
  "Asia/Novosibirsk" -> Just Asia__Novosibirsk
  "Asia/Omsk" -> Just Asia__Omsk
  "Asia/Oral" -> Just Asia__Oral
  "Asia/Phnom_Penh" -> Just Asia__Phnom_Penh
  "Asia/Pontianak" -> Just Asia__Pontianak
  "Asia/Pyongyang" -> Just Asia__Pyongyang
  "Asia/Qatar" -> Just Asia__Qatar
  "Asia/Qostanay" -> Just Asia__Qostanay
  "Asia/Qyzylorda" -> Just Asia__Qyzylorda
  "Asia/Rangoon" -> Just Asia__Rangoon
  "Asia/Riyadh" -> Just Asia__Riyadh
  "Asia/Saigon" -> Just Asia__Saigon
  "Asia/Sakhalin" -> Just Asia__Sakhalin
  "Asia/Samarkand" -> Just Asia__Samarkand
  "Asia/Seoul" -> Just Asia__Seoul
  "Asia/Shanghai" -> Just Asia__Shanghai
  "Asia/Singapore" -> Just Asia__Singapore
  "Asia/Srednekolymsk" -> Just Asia__Srednekolymsk
  "Asia/Taipei" -> Just Asia__Taipei
  "Asia/Tashkent" -> Just Asia__Tashkent
  "Asia/Tbilisi" -> Just Asia__Tbilisi
  "Asia/Tehran" -> Just Asia__Tehran
  "Asia/Thimphu" -> Just Asia__Thimphu
  "Asia/Tokyo" -> Just Asia__Tokyo
  "Asia/Tomsk" -> Just Asia__Tomsk
  "Asia/Ulaanbaatar" -> Just Asia__Ulaanbaatar
  "Asia/Urumqi" -> Just Asia__Urumqi
  "Asia/Ust-Nera" -> Just Asia__Ust_Nera
  "Asia/Vientiane" -> Just Asia__Vientiane
  "Asia/Vladivostok" -> Just Asia__Vladivostok
  "Asia/Yakutsk" -> Just Asia__Yakutsk
  "Asia/Yekaterinburg" -> Just Asia__Yekaterinburg
  "Asia/Yerevan" -> Just Asia__Yerevan
  "Atlantic/Azores" -> Just Atlantic__Azores
  "Atlantic/Bermuda" -> Just Atlantic__Bermuda
  "Atlantic/Canary" -> Just Atlantic__Canary
  "Atlantic/Cape_Verde" -> Just Atlantic__Cape_Verde
  "Atlantic/Faeroe" -> Just Atlantic__Faeroe
  "Atlantic/Madeira" -> Just Atlantic__Madeira
  "Atlantic/Reykjavik" -> Just Atlantic__Reykjavik
  "Atlantic/South_Georgia" -> Just Atlantic__South_Georgia
  "Atlantic/St_Helena" -> Just Atlantic__St_Helena
  "Atlantic/Stanley" -> Just Atlantic__Stanley
  "Australia/Adelaide" -> Just Australia__Adelaide
  "Australia/Brisbane" -> Just Australia__Brisbane
  "Australia/Broken_Hill" -> Just Australia__Broken_Hill
  "Australia/Darwin" -> Just Australia__Darwin
  "Australia/Eucla" -> Just Australia__Eucla
  "Australia/Hobart" -> Just Australia__Hobart
  "Australia/Lindeman" -> Just Australia__Lindeman
  "Australia/Lord_Howe" -> Just Australia__Lord_Howe
  "Australia/Melbourne" -> Just Australia__Melbourne
  "Australia/Perth" -> Just Australia__Perth
  "Australia/Sydney" -> Just Australia__Sydney
  "Europe/Amsterdam" -> Just Europe__Amsterdam
  "Europe/Andorra" -> Just Europe__Andorra
  "Europe/Astrakhan" -> Just Europe__Astrakhan
  "Europe/Athens" -> Just Europe__Athens
  "Europe/Belgrade" -> Just Europe__Belgrade
  "Europe/Berlin" -> Just Europe__Berlin
  "Europe/Bratislava" -> Just Europe__Bratislava
  "Europe/Brussels" -> Just Europe__Brussels
  "Europe/Bucharest" -> Just Europe__Bucharest
  "Europe/Budapest" -> Just Europe__Budapest
  "Europe/Busingen" -> Just Europe__Busingen
  "Europe/Chisinau" -> Just Europe__Chisinau
  "Europe/Copenhagen" -> Just Europe__Copenhagen
  "Europe/Dublin" -> Just Europe__Dublin
  "Europe/Gibraltar" -> Just Europe__Gibraltar
  "Europe/Guernsey" -> Just Europe__Guernsey
  "Europe/Helsinki" -> Just Europe__Helsinki
  "Europe/Isle_of_Man" -> Just Europe__Isle_of_Man
  "Europe/Istanbul" -> Just Europe__Istanbul
  "Europe/Jersey" -> Just Europe__Jersey
  "Europe/Kaliningrad" -> Just Europe__Kaliningrad
  "Europe/Kiev" -> Just Europe__Kiev
  "Europe/Kirov" -> Just Europe__Kirov
  "Europe/Lisbon" -> Just Europe__Lisbon
  "Europe/Ljubljana" -> Just Europe__Ljubljana
  "Europe/London" -> Just Europe__London
  "Europe/Luxembourg" -> Just Europe__Luxembourg
  "Europe/Madrid" -> Just Europe__Madrid
  "Europe/Malta" -> Just Europe__Malta
  "Europe/Mariehamn" -> Just Europe__Mariehamn
  "Europe/Minsk" -> Just Europe__Minsk
  "Europe/Monaco" -> Just Europe__Monaco
  "Europe/Moscow" -> Just Europe__Moscow
  "Europe/Oslo" -> Just Europe__Oslo
  "Europe/Paris" -> Just Europe__Paris
  "Europe/Podgorica" -> Just Europe__Podgorica
  "Europe/Prague" -> Just Europe__Prague
  "Europe/Riga" -> Just Europe__Riga
  "Europe/Rome" -> Just Europe__Rome
  "Europe/Samara" -> Just Europe__Samara
  "Europe/San_Marino" -> Just Europe__San_Marino
  "Europe/Sarajevo" -> Just Europe__Sarajevo
  "Europe/Saratov" -> Just Europe__Saratov
  "Europe/Simferopol" -> Just Europe__Simferopol
  "Europe/Skopje" -> Just Europe__Skopje
  "Europe/Sofia" -> Just Europe__Sofia
  "Europe/Stockholm" -> Just Europe__Stockholm
  "Europe/Tallinn" -> Just Europe__Tallinn
  "Europe/Tirane" -> Just Europe__Tirane
  "Europe/Ulyanovsk" -> Just Europe__Ulyanovsk
  "Europe/Vaduz" -> Just Europe__Vaduz
  "Europe/Vatican" -> Just Europe__Vatican
  "Europe/Vienna" -> Just Europe__Vienna
  "Europe/Vilnius" -> Just Europe__Vilnius
  "Europe/Volgograd" -> Just Europe__Volgograd
  "Europe/Warsaw" -> Just Europe__Warsaw
  "Europe/Zagreb" -> Just Europe__Zagreb
  "Europe/Zurich" -> Just Europe__Zurich
  "Indian/Antananarivo" -> Just Indian__Antananarivo
  "Indian/Chagos" -> Just Indian__Chagos
  "Indian/Christmas" -> Just Indian__Christmas
  "Indian/Cocos" -> Just Indian__Cocos
  "Indian/Comoro" -> Just Indian__Comoro
  "Indian/Kerguelen" -> Just Indian__Kerguelen
  "Indian/Mahe" -> Just Indian__Mahe
  "Indian/Maldives" -> Just Indian__Maldives
  "Indian/Mauritius" -> Just Indian__Mauritius
  "Indian/Mayotte" -> Just Indian__Mayotte
  "Indian/Reunion" -> Just Indian__Reunion
  "Pacific/Apia" -> Just Pacific__Apia
  "Pacific/Auckland" -> Just Pacific__Auckland
  "Pacific/Bougainville" -> Just Pacific__Bougainville
  "Pacific/Chatham" -> Just Pacific__Chatham
  "Pacific/Easter" -> Just Pacific__Easter
  "Pacific/Efate" -> Just Pacific__Efate
  "Pacific/Enderbury" -> Just Pacific__Enderbury
  "Pacific/Fakaofo" -> Just Pacific__Fakaofo
  "Pacific/Fiji" -> Just Pacific__Fiji
  "Pacific/Funafuti" -> Just Pacific__Funafuti
  "Pacific/Galapagos" -> Just Pacific__Galapagos
  "Pacific/Gambier" -> Just Pacific__Gambier
  "Pacific/Guadalcanal" -> Just Pacific__Guadalcanal
  "Pacific/Guam" -> Just Pacific__Guam
  "Pacific/Honolulu" -> Just Pacific__Honolulu
  "Pacific/Kiritimati" -> Just Pacific__Kiritimati
  "Pacific/Kosrae" -> Just Pacific__Kosrae
  "Pacific/Kwajalein" -> Just Pacific__Kwajalein
  "Pacific/Majuro" -> Just Pacific__Majuro
  "Pacific/Marquesas" -> Just Pacific__Marquesas
  "Pacific/Midway" -> Just Pacific__Midway
  "Pacific/Nauru" -> Just Pacific__Nauru
  "Pacific/Niue" -> Just Pacific__Niue
  "Pacific/Norfolk" -> Just Pacific__Norfolk
  "Pacific/Noumea" -> Just Pacific__Noumea
  "Pacific/Pago_Pago" -> Just Pacific__Pago_Pago
  "Pacific/Palau" -> Just Pacific__Palau
  "Pacific/Pitcairn" -> Just Pacific__Pitcairn
  "Pacific/Ponape" -> Just Pacific__Ponape
  "Pacific/Port_Moresby" -> Just Pacific__Port_Moresby
  "Pacific/Rarotonga" -> Just Pacific__Rarotonga
  "Pacific/Saipan" -> Just Pacific__Saipan
  "Pacific/Tahiti" -> Just Pacific__Tahiti
  "Pacific/Tarawa" -> Just Pacific__Tarawa
  "Pacific/Tongatapu" -> Just Pacific__Tongatapu
  "Pacific/Truk" -> Just Pacific__Truk
  "Pacific/Wake" -> Just Pacific__Wake
  "Pacific/Wallis" -> Just Pacific__Wallis
  "Etc/UTC" -> Just Etc__UTC
  "Etc/GMT" -> Just Etc__GMT
  "UTC" -> Just UTC
  _ -> Nothing

allTimeZones :: Array TimeZone
allTimeZones = enumFromTo bottom top

instance WriteForeign TimeZone where
  writeImpl = toString >>> writeImpl

instance ReadForeign TimeZone where
  readImpl f = do
    let parse s = case fromString s of
          Just tz -> pure tz
          Nothing -> throwError $ pure $ ForeignError $ "Unknown timezone: " <> s
    s <- readImpl f
    parse s

