module Test.Structures.Mod3Spec where

import Prelude

import Eq.EquivalentTriple (EquivalentTriple)
import Eq.Modulo (Mod3)
import Test.QuickCheck (Result)
import Test.Spec (Spec, describe, it)
import Test.Spec.QuickCheck (quickCheck)
import Test.Structures.EqRelLaws (lawsSpec, transitivityStrong)
import Type.Proxy (Proxy(..))

spec :: Spec Unit
spec = do
  let name = "Modulo 3 equivalence"
  lawsSpec name (Proxy :: Proxy Mod3)
  describe name do
    it "should respect transivity strongly" do
      quickCheck (transitivityStrong :: EquivalentTriple Mod3 -> Result)
