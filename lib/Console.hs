{-# LANGUAGE NamedFieldPuns #-}
{-# LANGUAGE OverloadedStrings #-}

module Console (Command(..), startConsole) where 

import qualified Data.Text.IO as TIO
import qualified Data.Text as T
import Data.Text (Text) 
import System.IO 
import Data.Attoparsec.Text  
import Control.Applicative
import Data.Char (isDigit)

import Device 
import Arduino
import Utils

parseInput :: Text -> Either String Command 
parseInput t = parseOnly commandParser t  

commandParser :: Parser Command 
commandParser = do 
  skip (== "")
  command <- string "set" <|> string "get" <|> string "setDevice"
  deviceP <- string "set" <|> string "get" <|> string "setDevice"
  valueP  <- satisfy isDigit

  Command { commandType = command, device = deviceP, value = pure (valueP) }

startConsole :: Arduino -> IO () 
startConsole arduino = do 
  hSetBuffering stdout NoBuffering
  TIO.putStrLn "Starting Console"
  loop 
  where 
    loop = do 
      TIO.putStr "Arduino Cli: "
      raw     <- getLine 
      let input = parseInput $ T.pack raw
      
      case input of 
        Right command -> execCommand arduino command 
        Left error    -> TIO.putStrLn error
      
      loop
