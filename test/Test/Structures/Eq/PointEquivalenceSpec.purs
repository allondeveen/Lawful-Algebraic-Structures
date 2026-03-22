module Test.Structures.PointEquivalenceSpec
  ( spec
  )
  where

import Prelude

import Eq.EquivalentTriple (EquivalentTriple)
import Eq.Point (Point)
import Test.QuickCheck (Result)
import Test.Spec (Spec, describe, it)
import Test.Spec.QuickCheck (quickCheck)
import Test.Structures.EqRelLaws (lawsSpec, transitivityStrong)
import Type.Proxy (Proxy(..))

spec :: Spec Unit
spec = do
  let name = "Point equivalence"
  lawsSpec name (Proxy :: Proxy Point)
  describe name do
    it "should respect transivity strongly" do
      quickCheck (transitivityStrong :: EquivalentTriple Point -> Result)
