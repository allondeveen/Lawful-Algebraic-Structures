# Mathematical Notation Cheat Sheet

This document explains and provides an overview of the mathematical notation used in this repo. The notation will be used to express algebraic structures, relations and laws. When possible it will show the equivalent operation or relation in JavaScript, if there is any.

## Logical operations


| Symbol   | Name          | Meaning          | Example   | JavaScript symbol   |
| -------- | ------------- | ---------------- | --------- | ------------------- |
| ∧        | conjunction   | logical AND      | P ∧ Q     | &&                  |
| ∨        | disjunction   | logical OR       | P ∨ Q     | \|\|                |
| ¬        | negation      | NOT              | ¬P        | !                   |
| ⇒        | implication   | if .. then       | P ⇒ Q     | N/A                 |
| ⇔        | equivalence   | if and only if   | P ⇔ Q     | N/A                 |

### Implication

There is no equivalent to implication in JavaScript. If else statements look like they do the same, but they are control flow statement, not logical expressions. Therefore, it is important to take a closer look at implication. The closest you can come to implication in JavaScript is this:

```javascript
!P || Q;
```

This means that either P is false or Q is true. So, the condition P is false and Q doesn't matter anymore, because our logical statement is already correct (we don't promise anything anymore). Or, P is true and Q is true. So if P then Q.

### Equivalence

Equivalence means that two expressions or values have the same truth value. In other words, they behave the same. The mathematical definition is this:

```
(P ⇒ Q) ∧ (Q ⇒ P)
```

So, P implies Q and Q implies P. So, either they are both true or they are both false. There is no equivalent to equivalence in JavaScript, but JavaScript can express logical equivalence:

```javascript
(P && Q) || (!P && !Q)
```

## Relations & Equality

| Symbol   | Name                  | Example   | JavaScript symbol   |
| -------- | --------------------- | --------- | ------------------- |
| =        | equality              | 4 = 4     | ===                 |
| ≠        | inequality            | 4 ≠ 5     | !==                 |
| ~        | equivalence relation  | a ~ b     | N/A                 |
| ≡        | strong equivalence    | 4 ≠ 5     | N/A                 |

### Equivalence relation

Read my writings about the Eq algebraic structure to learn more about this.

### Strong equivalence

Strong equivalence generally means identical under all interpretations (structure, law, definition). It means slightly different things depending on the branch of mathematics. This document promised not to go too deep into mathematics, so I'll just explain why there is no equivalent in JavaScript of strong equivalence. Strong equivalence talks about laws, identities and universality. JS lives at runtime and deals with concrete values. Strong equivalence is at a meta-level expression of equality, not at a runtime level.

## Sets & Memberships

| Symbol   | Name                  | Example    |
| -------- | --------------------- | ---------  |
| \|       | such that             | x | x > 0  |
| {}       | set                   | {1,3,2}    |
| ()       | ordered pair          | (a,b)      |
| ∈        | element of            | x ∈ A      |
| ∉        | not in                | x ∉ A      |
| ⊆        | subset                | A ⊆ B      |
| ∪        | union                 | A ∪ B      |
| ∩        | intersection          | A ∩ B      |

### Such that

Another word would be 'where'. So, `x | x > 0` simply means x where x is more than 0. 

### Sets and ordered pairs

Sets are collections of elements where elements can only be present in the set once. The order does not matter. Ordered pairs however are a pair of elements where the order matters. This means that `(a,b) = (a,b)` but `(a,b) ≠ (b,a)`. E.g. the elements themselves don't have to be in-order, but the order in which they are present matters.

### Membership

Element of (`∈`) simply means there is an element x that is part of a set A (a collection of elements). Not in (`∉`) simply means there is an element x that is not a part of a set A. Subset is a set A of elements all of which are part of another set B.

### Union

A union is the set of elements that are either in set A or B (or both). The definition is:

```
A ∪ B = {x | x ∈ A ∨ x ∈ B}
```

Which means, the union of set A and B is a set with element(s) x where x is either an element of set A or an element of set B.

### Intersection

An intersection is the set of elements that two sets have in common. The definition is:

```
A ∩ B = {x | x ∈ A ∧ x ∈ B}
```

Which means, the intersection of set A and B is a set with element(s) x where x is both an element of set A and set B.

## Functions & Types

| Symbol   | Name                  | Example      |
| -------- | --------------------- | ------------ |
| →        | function              | f: A → B     |
| ∘        | composition           | (f ∘ g)(x)   |
| λ        | lambda                | λx. x + 1    |

### Functions vs lamda

A function is a relationship between two sets. It assign exactly one input to one output. A lambda is an expression that describes how to construct the function. Think of it as the typings of a function vs the implementation of a function.

### Composition

Composion is the combination of two functions. So let's say you have a function: `f: A -> B` and a function `g: B -> C` then `h: f ∘ g` is `h: A -> C`. It is the same as calling f and with the result calling g.

## Quantifiers

| Symbol   | Name                  | Example      |
| -------- | --------------------- | ------------ |
| ∀        | for all               | ∀x ∈ A       |
| ∃        | there exists          | ∃x ∈ A       |
