module Device (DeviceType(..), Device(..)) where 

data DeviceType 
  = Servo
  | StepMotor
  | RawPins
  | Led
  | Button
  deriving (Show, Eq, Enum)

data Pin = Analog Int | Digit Int 
  deriving (Show, Eq)

data Device = Device 
  { deviceType :: DeviceType
  , pins       :: [Pin]
  } deriving (Show, Eq)

