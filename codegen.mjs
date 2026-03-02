// Generates src/Data/TimeZone.purs from the JS runtime's Intl API

const timezones = [...new Set([...Intl.supportedValuesOf("timeZone"), "Etc/UTC", "Etc/GMT", "UTC"])]

const toConstructor = (tz) =>
  tz.replace(/\//g, "__").replace(/-/g, "_")

const constructors = timezones.map(toConstructor)
const n = constructors.length

const lines = []

lines.push(`module Data.TimeZone where`)
lines.push(``)
lines.push(`import Prelude`)
lines.push(``)
lines.push(`import Data.Enum (class Enum, class BoundedEnum, Cardinality(..), enumFromTo)`)
lines.push(`import Data.Maybe (Maybe(..))`)
lines.push(`import Yoga.JSON (class ReadForeign, class WriteForeign, readImpl, writeImpl)`)
lines.push(``)
lines.push(`data TimeZone`)
constructors.forEach((c, i) => {
  const prefix = i === 0 ? "  = " : "  | "
  lines.push(`${prefix}${c}`)
})
lines.push(``)
lines.push(`derive instance Eq TimeZone`)
lines.push(`derive instance Ord TimeZone`)
lines.push(``)
lines.push(`instance Show TimeZone where`)
lines.push(`  show = toString`)
lines.push(``)

// Bounded
lines.push(`instance Bounded TimeZone where`)
lines.push(`  bottom = ${constructors[0]}`)
lines.push(`  top = ${constructors[n - 1]}`)
lines.push(``)

// Enum
lines.push(`instance Enum TimeZone where`)
lines.push(`  succ = case _ of`)
constructors.forEach((c, i) => {
  if (i < n - 1) {
    lines.push(`    ${c} -> Just ${constructors[i + 1]}`)
  } else {
    lines.push(`    ${c} -> Nothing`)
  }
})
lines.push(`  pred = case _ of`)
constructors.forEach((c, i) => {
  if (i === 0) {
    lines.push(`    ${c} -> Nothing`)
  } else {
    lines.push(`    ${c} -> Just ${constructors[i - 1]}`)
  }
})
lines.push(``)

// BoundedEnum
lines.push(`instance BoundedEnum TimeZone where`)
lines.push(`  cardinality = Cardinality ${n}`)
lines.push(`  toEnum = case _ of`)
constructors.forEach((c, i) => {
  lines.push(`    ${i} -> Just ${c}`)
})
lines.push(`    _ -> Nothing`)
lines.push(`  fromEnum = case _ of`)
constructors.forEach((c, i) => {
  lines.push(`    ${c} -> ${i}`)
})
lines.push(``)

// toString
lines.push(`toString :: TimeZone -> String`)
lines.push(`toString = case _ of`)
timezones.forEach((tz, i) => {
  lines.push(`  ${constructors[i]} -> "${tz}"`)
})
lines.push(``)

// fromString
lines.push(`fromString :: String -> Maybe TimeZone`)
lines.push(`fromString = case _ of`)
timezones.forEach((tz, i) => {
  lines.push(`  "${tz}" -> Just ${constructors[i]}`)
})
lines.push(`  _ -> Nothing`)
lines.push(``)

// allTimeZones derived from BoundedEnum
lines.push(`allTimeZones :: Array TimeZone`)
lines.push(`allTimeZones = enumFromTo bottom top`)
lines.push(``)

// ReadForeign / WriteForeign
lines.push(`instance WriteForeign TimeZone where`)
lines.push(`  writeImpl = toString >>> writeImpl`)
lines.push(``)
lines.push(`instance ReadForeign TimeZone where`)
lines.push(`  readImpl f = do`)
lines.push(`    let parse s = case fromString s of`)
lines.push(`          Just tz -> pure tz`)
lines.push(`          Nothing -> throwError $ pure $ ForeignError $ "Unknown timezone: " <> s`)
lines.push(`    s <- readImpl f`)
lines.push(`    parse s`)
lines.push(``)

const src = lines.join("\n")

const fixed = src.replace(
  `import Yoga.JSON (class ReadForeign, class WriteForeign, readImpl, writeImpl)`,
  `import Control.Monad.Except (throwError)
import Foreign (ForeignError(..))
import Yoga.JSON (class ReadForeign, class WriteForeign, readImpl, writeImpl)`
)

process.stdout.write(fixed + "\n")
