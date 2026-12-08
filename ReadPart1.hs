import Person (Person, p1)

main :: IO ()
main = do
  text <- readFile "person-show.txt"
  let p2 = read text :: Person
  print p2
  print (p1 == p2)

testPart1 :: IO ()
testPart1 = do
  text <- readFile "person-show.txt"
  let p2 = read text :: Person
  if p2 == p1
    then putStrLn "Test 1 passed"
    else ioError (userError "Test 1 failed: p2 отличается от p1")