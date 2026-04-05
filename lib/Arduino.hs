module Arduino (execCommand, testDevice, Arduino) where

import Utils 
import Data.Text

type Arduino = String 

testDevice :: Arduino -> IO Bool
testDevice dev = pure True

execCommand :: Arduino -> Command -> IO Text 
execCommand dev c = return $ Data.Text.show c
