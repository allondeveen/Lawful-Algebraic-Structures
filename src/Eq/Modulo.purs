module Eq.Modulo where

import Prelude

import Eq.EqRel (class EqRel)
import Test.QuickCheck (class Arbitrary, arbitrary)

-- | Mod2
-- |
-- | We define a type that encapsulates comparing an Int for modulo 2.
data Mod2 = Mod2 Int

-- | Mod3
-- |
-- | We define a type that encapsulates comparing an Int for modulo 2.
data Mod3 = Mod3 Int

-- | mod2Equivalence
-- |
-- | Now we define the equivalence relation. We compare the remainder of value `a` when divided by 2 with the
-- | remainder of value `b`. 
instance mod2Equivalence :: EqRel Mod2 where
  eqRel (Mod2 a) (Mod2 b) = mod a 2 == mod b 2

-- | mod3Equivalence
-- |
-- | Now we define the equivalence relation. We compare the remainder of value `a` when divided by 3 with the
-- | remainder of value `b`. 
instance mod3Equivalence :: EqRel Mod3 where
  eqRel (Mod3 a) (Mod3 b) = mod a 3 == mod b 3

-- | arbitraryMod2
-- |
-- | This is simply an instance of Arbitrary which the QuickCheck library uses to generate random Mod2
-- | values to use in their tests.
instance arbitraryMod2 :: Arbitrary Mod2 where
  arbitrary = Mod2 <$> arbitrary

-- | arbitraryMod3
-- |
-- | This is simply an instance of Arbitrary which the QuickCheck library uses to generate random Mod3
-- | values to use in their tests.
instance arbitraryMod3 :: Arbitrary Mod3 where
  arbitrary = Mod3 <$> arbitrary
