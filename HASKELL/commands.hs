module Commands where

data Command = A | B | C | Help | Status | Halt | Invalid deriving (Eq, Show)