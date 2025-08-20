import Data.List (sortBy)
import Data.Ord (comparing)

-- HC1T1: Function Composition
double :: Num a => a -> a
double x = x * 2

increment :: Num a => a -> a
increment x = x + 1

doubleThenIncrement :: Num a => a -> a
doubleThenIncrement = increment . double

-- HC1T2: Pure Function Example
circleArea :: Floating a => a -> a
circleArea r = pi * r * r

-- HC1T3: Check if Number > 18
greaterThan18 :: (Ord a, Num a) => a -> Bool
greaterThan18 x = x > 18

-- HC1T4: Composing Functions to Process Player Data
extractPlayers :: [(String, Int)] -> [String]
extractPlayers = map fst

sortByScore :: [(String, Int)] -> [(String, Int)]
sortByScore = sortBy (flip (comparing snd))

topThree :: [(String, Int)] -> [(String, Int)]
topThree = take 3

getTopThreePlayers :: [(String, Int)] -> [String]
getTopThreePlayers = extractPlayers . topThree . sortByScore

-- HC1T5: Laziness - Infinite List
infiniteNumbers :: [Integer]
infiniteNumbers = [1..]

takeN :: Int -> [a] -> [a]
takeN = take

-- HC1T6: Add Two Integers
addNumbers :: Int -> Int -> Int
addNumbers x y = x + y

-- HC1T7: Fahrenheit to Celsius Conversion
fToC :: Floating a => a -> a
fToC f = (f - 32) * 5 / 9

-- HC1T8: Higher-Order Function - Apply Twice
applyTwice :: (a -> a) -> a -> a
applyTwice f x = f (f x)

-- Main function demonstrating each task
main :: IO ()
main = do
  putStrLn "HC1T1 - Function Composition:"
  print $ doubleThenIncrement 3 -- Expected 7

  putStrLn "\nHC1T2 - Pure Function (Circle Area):"
  print $ circleArea 5 -- Area of circle with radius 5

  putStrLn "\nHC1T3 - Check if greater than 18:"
  print $ greaterThan18 20 -- True
  print $ greaterThan18 10 -- False

  putStrLn "\nHC1T4 - Get Top Three Players:"
  let players = [("Alice",10), ("Bob", 20), ("Charlie",15), ("Dave",25)]
  print $ getTopThreePlayers players -- ["Dave","Bob","Charlie"]

  putStrLn "\nHC1T5 - Laziness (Infinite list, first 5 numbers):"
  print $ takeN 5 infiniteNumbers -- [1,2,3,4,5]

  putStrLn "\nHC1T6 - Add Two Numbers:"
  print $ addNumbers 7 8 -- 15

  putStrLn "\nHC1T7 - Fahrenheit to Celsius:"
  print $ fToC 98.6 -- approx 37.0

  putStrLn "\nHC1T8 - Apply Twice:"
  print $ applyTwice (+3) 10 -- 16 (10 + 3 + 3)
