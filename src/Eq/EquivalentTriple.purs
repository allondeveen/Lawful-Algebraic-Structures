module Eq.EquivalentTriple
  ( EquivalentTriple(..)
  )
  where

import Prelude

import Eq.Modulo (Mod2(..), Mod3(..))
import Eq.Point (Point(..))
import Test.QuickCheck.Arbitrary (class Arbitrary, arbitrary)

-- | This functions as a wrapper to ensure three values are related so they are more likely to cover
-- | all cases for the transitivity law.
newtype EquivalentTriple a = EquivalentTriple
  { a :: a
  , b :: a
  , c :: a
  }

instance arbitraryEquivalentPointTriple :: Arbitrary (EquivalentTriple Point) where
  arbitrary = do
    x <- arbitrary
    y <- arbitrary
    let
      p = Point { x, y }
    pure $ EquivalentTriple
      { a: p
      , b: p
      , c: p
      }

instance arbitraryEquivalentMod2Triple :: Arbitrary (EquivalentTriple Mod2) where
  arbitrary = do
    base <- arbitrary
    k1 <- arbitrary
    k2 <- arbitrary
    pure $ EquivalentTriple
      { a: Mod2 base
      , b: Mod2 (base + 3 * k1)
      , c: Mod2 (base + 3 * k2)
      }

instance arbitraryEquivalentMod3Triple :: Arbitrary (EquivalentTriple Mod3) where
  arbitrary = do
    base <- arbitrary
    k1 <- arbitrary
    k2 <- arbitrary
    pure $ EquivalentTriple
      { a: Mod3 base
      , b: Mod3 (base + 3 * k1)
      , c: Mod3 (base + 3 * k2)
      }
