module Eq.EqRel
  ( class EqRel
  , eqRel
  )
  where

-- | MyEQ: equivalence relations
-- |
-- | In our EqRel type class we define the function describing the equivalence relation. It is a function `eq`
-- | that takes two values of a type and returns a boolean indicatig if they have an equivalence relation.
class EqRel a where
  eqRel :: a -> a -> Boolean
