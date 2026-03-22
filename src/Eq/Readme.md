Eq
===

The Eq algebraic structure is an implementation of the equivalence relation. It's a relation between two values that describes when two values of the same type can be seen as having the same value. The default implementation of Eq is equality, which is technically a equivalence relationship. There are other types of equivalence relationships though. We'll learn more about that in the examples.

It satisfies three laws: reflexive, symmetric and transitive. We'll go over them first and then we'll see them in action in the code examples.

1. Reflexive means a value should be equal to itself: `a ~ a`
2. Symmetric means that if value `a` equals value `b` then `b` should equal `a`: `a ~ b => b ~ a`
3. Transative means that if value `a` equals value `b` and `b` equals value `c`, then `a` equals `c`: `a ~ b ∧ b ~ c => a ~ c`
