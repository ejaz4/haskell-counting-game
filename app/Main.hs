import System.Random

toInt :: String -> Int
toInt s = read s

main :: IO ()
main =
  do
    -- Generate a random number between 0 and 100
    randomNumber <- randomRIO (0, 100) :: IO Int

    putStrLn $ show randomNumber

    putStrLn "You need to guess the number that I have chosen between 0 and 100."

    let guessLoop = do
          -- 1. Use <- to get the String OUT of the IO action
          userGuess <- getLine

          -- 2. Use let to apply your pure function to that String
          let userGuessInt = toInt userGuess
          if userGuessInt == randomNumber
            then do
              putStrLn "That's correct!"
              return ()
            else do
              if userGuessInt > randomNumber
                then putStrLn "Ouch, the answer is lower..."
                else
                  putStrLn
                    "Ouch, the answer is higher..."
              guessLoop
    guessLoop
