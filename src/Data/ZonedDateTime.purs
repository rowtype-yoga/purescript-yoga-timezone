module Data.ZonedDateTime
  ( ZonedDateTime(..)
  , zonedDateTime
  , fromString
  , toString
  , getOffsetMinutes
  ) where

import Prelude

import Control.Monad.Except (throwError)
import Data.Date (Date, Year, Day)
import Data.Date as Date
import Data.DateTime (DateTime(..))
import Data.Enum (fromEnum, toEnum)
import Data.Int as Int
import Data.Maybe (Maybe(..))
import Data.Time.Duration (Minutes(..))
import Data.Newtype (class Newtype)
import Data.String (Pattern(..), indexOf, split, length, take, drop) as S
import Data.Time (Time(..))
import Data.TimeZone (TimeZone)
import Data.TimeZone as TimeZone
import Foreign (ForeignError(..))
import Yoga.JSON (class ReadForeign, class WriteForeign, readImpl, writeImpl)

newtype ZonedDateTime = ZonedDateTime
  { dateTime :: DateTime
  , timeZone :: TimeZone
  }

derive instance Newtype ZonedDateTime _
derive instance Eq ZonedDateTime
derive instance Ord ZonedDateTime

zonedDateTime :: DateTime -> TimeZone -> ZonedDateTime
zonedDateTime dateTime timeZone = ZonedDateTime { dateTime, timeZone }

-- | Parse ISO 8601 with IANA bracket: `2024-03-15T10:30:00[America/New_York]`
fromString :: String -> Maybe ZonedDateTime
fromString s = do
  i <- S.indexOf (S.Pattern "[") s
  let tPart = S.take i s
  let tzPart = S.drop (i + 1) (S.take (S.length s - 1) s)
  timeZone <- TimeZone.fromString tzPart
  dateTime <- parseDateTime tPart
  Just (ZonedDateTime { dateTime, timeZone })

-- | Render to ISO 8601 with IANA bracket
toString :: ZonedDateTime -> String
toString (ZonedDateTime zdt) =
  printDateTime zdt.dateTime <> "[" <> TimeZone.toString zdt.timeZone <> "]"

instance Show ZonedDateTime where
  show = toString

instance WriteForeign ZonedDateTime where
  writeImpl = toString >>> writeImpl

instance ReadForeign ZonedDateTime where
  readImpl f = do
    s <- readImpl f
    case fromString s of
      Just zdt -> pure zdt
      Nothing -> throwError $ pure $ ForeignError $ "Invalid ZonedDateTime: " <> s

-- | Get UTC offset for a timezone at a given DateTime via Intl API
foreign import getOffsetMinutesImpl :: String -> String -> Number

getOffsetMinutes :: TimeZone -> DateTime -> Minutes
getOffsetMinutes tz dt = Minutes (getOffsetMinutesImpl (TimeZone.toString tz) (printDateTime dt))

-- Parsing

parseDateTime :: String -> Maybe DateTime
parseDateTime s = case S.split (S.Pattern "T") s of
  [datePart, timePart] -> do
    date <- parseDate datePart
    time <- parseTime timePart
    Just (DateTime date time)
  _ -> Nothing

parseDate :: String -> Maybe Date
parseDate s = case S.split (S.Pattern "-") s of
  [y, m, d] -> do
    yi <- Int.fromString y
    mi <- Int.fromString m
    di <- Int.fromString d
    year <- toEnum yi :: Maybe Year
    month <- toEnum mi
    day <- toEnum di :: Maybe Day
    Date.exactDate year month day
  _ -> Nothing

parseTime :: String -> Maybe Time
parseTime s = case S.split (S.Pattern ":") s of
  [h, m, sec] -> do
    hi <- Int.fromString h
    mi <- Int.fromString m
    si <- Int.fromString sec
    hour <- toEnum hi
    minute <- toEnum mi
    second <- toEnum si
    ms <- toEnum 0
    Just (Time hour minute second ms)
  _ -> Nothing

-- Printing

printDateTime :: DateTime -> String
printDateTime (DateTime date time) =
  printDate date <> "T" <> printTime time

printDate :: Date -> String
printDate d =
  padYear (Date.year d) <> "-" <> pad2 (fromEnum (Date.month d)) <> "-" <> pad2 (fromEnum (Date.day d))

padYear :: Year -> String
padYear y = do
  let n = fromEnum y
  let s = show n
  case S.length s of
    1 -> "000" <> s
    2 -> "00" <> s
    3 -> "0" <> s
    _ -> s

printTime :: Time -> String
printTime (Time h m s _) =
  pad2 (fromEnum h) <> ":" <> pad2 (fromEnum m) <> ":" <> pad2 (fromEnum s)

pad2 :: Int -> String
pad2 n
  | n < 10 = "0" <> show n
  | otherwise = show n
