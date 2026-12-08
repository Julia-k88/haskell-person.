import Person (Person(..), p1)

main :: IO ()
main = writeFile "person-fields.txt" (unlines
  [ "name = " ++ show (name p1)
  , "age = " ++ show (age p1)
  , "weight = " ++ show (weight p1)
  ])