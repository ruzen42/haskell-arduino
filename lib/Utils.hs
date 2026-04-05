module Utils (Command(..), CommandType(..)) where

import Device

data CommandType 
  = Set
  | Get 
  | SetDevice
  deriving (Show, Eq, Enum)

data Command = Command 
  { commandType   :: CommandType 
  , device        :: DeviceType
  , value         :: Maybe Int
  } deriving (Show, Eq)

data OS 
  = Windows 
  | Linux 
  | Unsupported 
  deriving (Show, Eq, Enum)

    
