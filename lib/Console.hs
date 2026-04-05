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
  commandRaw <- string "set" 
            <|> string "get" 
            <|> string "setDevice"

  _ <- anyChar

  deviceRaw <- string "Led" 
         <|> string "Servo" 
         <|> string "Raw" 
         <|> string "Button"
         <|> string "StepMotor"

  _ <- anyChar
  
  let deviceP = case deviceRaw of 
                  "Led"       -> Led 
                  "Servo"     -> Led 
                  "Raw"       -> RawPins
                  "Button"    -> Button
                  "StepMotor" -> StepMotor
                  _           -> error "Uncorrect command" 

  let command = case commandRaw of 
                  "set"       -> Set
                  "get"       -> Get 
                  "setDevice" -> SetDevice 
                  _           -> error "Uncorrect command" 


  valueRaw  <- satisfy isDigit

  let valueP = read [valueRaw] :: Int

  return Command { commandType = command, device = deviceP, value = Just valueP }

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
        Right command -> do 
          out <- execCommand arduino command 
          TIO.putStrLn out 
        Left error    -> putStrLn error
      
      loop
