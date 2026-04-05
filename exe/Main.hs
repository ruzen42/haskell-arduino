{-# LANGUAGE OverloadedStrings #-}

module Main (main) where

import Console (startConsole)
import Utils 
import System.Environment (getArgs)
import System.Info (os)

main :: IO ()
main = do
  args <- getArgs

  let file = case length args of 
              0 -> "/dev/ttyUSB1"
              _ -> args !! 0 

  case os of 
    "mingw32" -> startConsole file 
    "linux"   -> startConsole file  
    _         -> putStrLn "Error: Not supported OS"
