module Main where

-- Assertion function
assert :: (Eq a, Show a) => String -> a -> a -> String
assert itemNameTested expected actual =
  if expected == actual
    then "[Pass] : " ++ itemNameTested ++ " Answer : " ++ show actual
    else "[Fail] : " ++ itemNameTested ++
         " Expected : " ++ show expected ++
         " But got : " ++ show actual

-- Function to reverse a list
reverseList :: [a] -> [a]
reverseList []     = []
reverseList (x:xs) = reverseList xs ++ [x]

-- Main program with tests
main :: IO ()
main = do
  let revA = reverseList [1,2,3,4]
  print $ assert "Reverse numbers" [4,3,2,1] revA

  let revB = reverseList ['a','b','c','d']
  print $ assert "Reverse chars" ['d','c','b','a'] revB

  let revC = reverseList ["one","two","three"]
  print $ assert "Reverse strings" ["three","two","one"] revC

  let revD = reverseList [True,False,True]
  print $ assert "Reverse booleans" [True,False,True] revD
