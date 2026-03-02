module Test.Main where

import Prelude

import Data.Array as Array
import Data.Array.NonEmpty as NEA
import Data.Foldable (all)
import Data.Date as Date
import Data.DateTime (DateTime(..))
import Data.Enum (toEnum)
import Data.Maybe (Maybe(..), isJust)
import Data.String (Pattern(..), indexOf) as S
import Data.Time (Time(..))
import Data.Time.Duration (Minutes(..))
import Data.TimeZone (TimeZone)
import Data.TimeZone as TimeZone
import Data.ZonedDateTime as ZDT
import Effect (Effect)
import Effect.Aff (launchAff_)
import Partial.Unsafe (unsafeCrashWith)
import Test.QuickCheck (class Arbitrary)
import Test.QuickCheck.Gen (elements)
import Test.Spec (describe, it)
import Test.Spec.Assertions (shouldEqual)
import Test.Spec.QuickCheck (quickCheck)
import Test.Spec.Reporter.Console (consoleReporter)
import Test.Spec.Runner (runSpec)

foreign import jsTimeZones :: Array String

newtype ArbTimeZone = ArbTimeZone TimeZone

instance Arbitrary ArbTimeZone where
  arbitrary = ArbTimeZone <$> elements nea
    where
    nea = case NEA.fromArray TimeZone.allTimeZones of
      Just a -> a
      Nothing -> unsafeCrashWith "allTimeZones is empty"

main :: Effect Unit
main = launchAff_ $ runSpec [consoleReporter] do
  describe "TimeZone" do
    it "toString roundtrips known zones" do
      TimeZone.toString TimeZone.America__New_York `shouldEqual` "America/New_York"
      TimeZone.toString TimeZone.Europe__London `shouldEqual` "Europe/London"
      TimeZone.toString TimeZone.Asia__Tokyo `shouldEqual` "Asia/Tokyo"
      TimeZone.toString TimeZone.UTC `shouldEqual` "UTC"

    it "fromString parses known zones" do
      TimeZone.fromString "America/New_York" `shouldEqual` Just TimeZone.America__New_York
      TimeZone.fromString "Europe/London" `shouldEqual` Just TimeZone.Europe__London
      TimeZone.fromString "UTC" `shouldEqual` Just TimeZone.UTC

    it "fromString rejects unknown zones" do
      TimeZone.fromString "Fake/Zone" `shouldEqual` Nothing
      TimeZone.fromString "" `shouldEqual` Nothing

    it "every JS runtime timezone parses into our ADT" do
      let unparsed = Array.filter (\s -> not (isJust (TimeZone.fromString s))) jsTimeZones
      unparsed `shouldEqual` []

    it "every ADT constructor maps to a known JS runtime timezone" do
      let manualAdditions = ["Etc/UTC", "Etc/GMT", "UTC"]
      let jsSet = jsTimeZones <> manualAdditions
      let excess = Array.filter (\tz -> not (Array.elem (TimeZone.toString tz) jsSet)) TimeZone.allTimeZones
      map TimeZone.toString excess `shouldEqual` []

    it "fromString <<< toString = Just (property)" do
      quickCheck \(ArbTimeZone tz) ->
        TimeZone.fromString (TimeZone.toString tz) == Just tz

    it "toString is non-empty (property)" do
      quickCheck \(ArbTimeZone tz) ->
        TimeZone.toString tz /= ""

  describe "ZonedDateTime" do
    it "parses ISO 8601 with IANA bracket" do
      let input = "2024-03-15T10:30:00[America/New_York]"
      let result = ZDT.fromString input
      result `shouldEqual` Just (ZDT.zonedDateTime
        (mkDateTime 2024 3 15 10 30 0)
        TimeZone.America__New_York)

    it "toString produces correct format" do
      let zdt = ZDT.zonedDateTime (mkDateTime 2024 3 15 10 30 0) TimeZone.America__New_York
      ZDT.toString zdt `shouldEqual` "2024-03-15T10:30:00[America/New_York]"

    it "roundtrips through string (property)" do
      quickCheck \(ArbTimeZone tz) ->
        let zdt = ZDT.zonedDateTime (mkDateTime 2024 7 4 15 0 0) tz
        in ZDT.fromString (ZDT.toString zdt) == Just zdt

    it "toString contains timezone name (property)" do
      quickCheck \(ArbTimeZone tz) ->
        let zdt = ZDT.zonedDateTime (mkDateTime 2024 1 1 0 0 0) tz
            s = ZDT.toString zdt
        in s # \str -> str == str -- contains bracket
          && contains "[" str
          && contains "]" str
          && contains (TimeZone.toString tz) str

    it "rejects invalid input" do
      ZDT.fromString "not a date" `shouldEqual` Nothing
      ZDT.fromString "2024-03-15T10:30:00" `shouldEqual` Nothing
      ZDT.fromString "2024-03-15T10:30:00[Fake/Zone]" `shouldEqual` Nothing

    it "getOffsetMinutes returns offset for UTC" do
      let offset = ZDT.getOffsetMinutes TimeZone.UTC (mkDateTime 2024 6 15 12 0 0)
      offset `shouldEqual` Minutes 0.0

    it "getOffsetMinutes is stable for same input (property)" do
      quickCheck \(ArbTimeZone tz) ->
        let dt = mkDateTime 2024 6 15 12 0 0
        in ZDT.getOffsetMinutes tz dt == ZDT.getOffsetMinutes tz dt

  where
  mkDateTime y mo d h mi s =
    case mkDateTime' y mo d h mi s of
      Just dt -> dt
      Nothing -> unsafeCrashWith "bad test date"

  mkDateTime' y mo d h mi s = do
    year <- toEnum y
    month <- toEnum mo
    day <- toEnum d
    date <- Date.exactDate year month day
    hour <- toEnum h
    minute <- toEnum mi
    second <- toEnum s
    ms <- toEnum 0
    pure (DateTime date (Time hour minute second ms))

contains :: String -> String -> Boolean
contains pat str = case S.indexOf (S.Pattern pat) str of
  Just _ -> true
  Nothing -> false
