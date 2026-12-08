import Person (p1)

main :: IO ()
main = writeFile "person-show.txt" (show p1)