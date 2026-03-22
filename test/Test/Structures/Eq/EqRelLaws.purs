module Test.Structures.EqRelLaws
  ( lawsSpec
  , transitivityStrong
  )
  where

import Prelude

import Eq.EqRel (class EqRel, eqRel)
import Eq.EquivalentTriple (EquivalentTriple(..))
import Test.QuickCheck (class Arbitrary, Result, (===))
import Test.QuickCheck.Combinators ((==>))
import Test.Spec (Spec, describe, it)
import Test.Spec.QuickCheck (quickCheck)
import Type.Proxy (Proxy)

-- | reflexivity law
-- |
-- | As mentioned, reflexivity means that a value should equal itself. So if we call our `eqRel` function with `a` and `a` it should be true.
reflexivity :: forall a. EqRel a => a -> Result
reflexivity a =
  a `eqRel` a === true

-- | symmetry law
-- |
-- | As mentioned, symmetry means that if value `a` equals value `b` then `b` should also equal `a`. So, we call `eqRel` with value `a` and `b`
-- | which should equal calling `eqRel` with `b` and `a`.
symmetry :: forall a. EqRel a => a -> a -> Result
symmetry a b =
  a `eqRel` b === b `eqRel` a

-- | transivity law
-- |
-- | As mentioned, transivity means that if value `a` equals value `b` and `b` equal value `c` then `a` equals `c`. So, we call `eqRel` with `a`
-- | and `b`, again with `b` and `c` and combine them in a logical AND and store them in a result (`=== true`). If that is true (`==>`), then
-- | `eqRel` of `a` and `c` should also be true.
transitivity :: forall a. EqRel a => a -> a -> a -> Result
transitivity a b c =
  (((a `eqRel` b) && (b `eqRel` c)) === true) ==> ((a `eqRel` c) === true)

transitivityStrong :: forall a. EqRel a => EquivalentTriple a -> Result
transitivityStrong (EquivalentTriple { a, b, c }) =
  transitivity a b c

lawsSpec :: forall a. EqRel a => Arbitrary a => String -> Proxy a -> Spec Unit
lawsSpec name _ = describe "Equivalence relations" do
  describe name do
    it "should respect reflexivity" do
      quickCheck (reflexivity :: a -> Result)
    it "should respect symmetry" do
      quickCheck (symmetry :: a -> a -> Result)
    it "should respect transitivity" do
      quickCheck (transitivity :: a -> a -> a -> Result)
