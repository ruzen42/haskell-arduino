module Arduino (execCommand, testDevice, Arduino) where

import Utils 

type Arduino = String 

testDevice :: IO Bool
testDevice = pure True

execCommand :: Command -> IO Text 
execCommand c = pure $ T.pack $ show c
