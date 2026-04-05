module Utils (Command, CommandType, getOS) where

import System.Info (os)

data CommandType 
  = Set
  | Get 
  | SetDevice
  deriving (Show, Eq, Enum)

data Command = Command 
  { commandType   :: CommandType 
  , device        :: Device
  , value         :: Maybe Int
  } deriving (Show, Eq)

data OS 
  = Windows 
  | Linux 
  | Unsupported 
  deriving (Show, Eq, Enum)

getOS :: IO OS 
getOS = 
  x <- os 
  case x of 
    "mingw32" -> Windows 
    "linux"   -> Linux 
    _         -> Unsupported
    
