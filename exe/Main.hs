{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Console (startConsole)
import Utils 
import System.Environment (getArgs)

main :: IO ()
main = 
  os <- getOS 
  args <- getArgs

  let file = 
    case length args of 
      0 -> "/dev/ttyUSB1"
      _ -> args !! 0 

  case os of 
    Windows -> startConsole file 
    Linux   -> startConsole file  
    _       -> putStrLn "Error: Not supported OS"
