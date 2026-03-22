module Eq.Point
  ( Point(..)
  )
  where

import Prelude

import Eq.EqRel (class EqRel)
import Test.QuickCheck.Arbitrary (class Arbitrary, arbitrary)

-- | Point
-- |
-- | First we define the type for which we will implement the equivalence relation.
-- | It is simply a coordinate. A point in space.
data Point = Point
  { x :: Int
  , y :: Int
  }

-- | pointEquivalence
-- |
-- | Now we define the equivalence relation of the Point type. In our case it is a strong equivalence.
-- | The implementation is simply checking if the x coordinates and the y coordinates of the two Points
-- | are exactly equal.
instance pointEquivalence :: EqRel Point where
  eqRel (Point { x, y }) (Point { x: x2, y: y2 }) = x == x2 && y == y2

-- | arbitraryPoint
-- |
-- | This is simply an instance of Arbitrary which the QuickCheck library uses to generate random Point
-- | values to use in their tests.
instance arbitraryPoint :: Arbitrary Point where
  arbitrary = do
    x <- arbitrary
    y <- arbitrary
    pure (Point { x, y })
