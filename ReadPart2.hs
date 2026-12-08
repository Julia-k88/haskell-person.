import Data.Char (isSpace)
import Person (Person(..), p1)
import System.Exit (die)
import Text.Read (readMaybe)

parseLine :: String -> Maybe (String, String)
parseLine line =
  case break (== '=') line of
    (key, '=' : value) -> Just (trim key, value)
    _ -> Nothing
  where
    trim = reverse . dropWhile isSpace . reverse . dropWhile isSpace

parsePerson :: String -> Maybe Person
parsePerson text = do
  [first, second, third] <- mapM parseLine (lines text)
  let fields = [first, second, third]
  personName <- lookup "name" fields >>= readMaybe
  personAge <- lookup "age" fields >>= readMaybe
  personWeight <- lookup "weight" fields >>= readMaybe
  return (Person personName personAge personWeight)

main :: IO ()
main = do
  text <- readFile "person-fields.txt"
  case parsePerson text of
    Just person -> print person
    Nothing -> die "Ожидаются три строки с полями name, age и weight."


testPart2 :: IO ()
testPart2 = do
  text <- readFile "person-fields.txt"
  let reversedText = unlines (reverse (lines text))
  if parsePerson text == Just p1 && parsePerson reversedText == Just p1
    then putStrLn "Test 2 passed"
    else die "Test 2 failed: данные прочитаны неверно"