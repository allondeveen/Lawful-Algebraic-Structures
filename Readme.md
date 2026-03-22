Lawful Algebraic Structures
===

This repository serves as a reference for the algebraic structures that underlie many programs. It is important to distinguish between algebraic data types and algebraic structures. Algebraic data types describe the possible shapes of data. An algebraic structure describes a type together with operations on that type and the laws those operations must satisfy. While algebraic data types describe how data is constructed, algebraic structures describe how types can be combined and transformed in a lawful way. The primary focus of this repo are the algebraic structures and the laws that define them.

## Algebraic Structures
In many areas of programming, developers rely on operations that obey well-defined mathematical laws. For example, numbers under addition form a structure with an identity element and an associative operation. In other words, the type of numbers together with the operation `+` and the identity element `0` forms the structure. However, the laws that govern this structure can be applied to other data types. For example, concatenation of strings and appending lists. They work on different data but follow the same laws. A single type may support multiple algebraic structures depending on which operations and laws are considered. For example:
- `Int`, `+`, `0` (monoid)
- `Int`, `*`, `1` (monoid)

## Motivation
By studying the laws without relying on the implementation on specific data types, we learn how to reason about the correctness of code, no matter the requirement we are implementing. Because these laws always hold, they allow programs to be safely rewritten and refactored while preserving behavior. For the same reason, these concepts apply broadly across purely functional programming languages and can also be used in imperative languages that support functional styles of programming.

## Target audience
This project was written as a reference for algebraic structures and their laws. It assumes prior knowledge of programming. The examples in this repository use PureScript, so familiarity with the language can be helpful when reading the code. Some examples also rely on algebraic data types, though deep knowledge of them is not required. The goal of this project is not to introduce complex mathematics, but to provide a clear reference for lawful abstractions. There will be some math in this project, but you should be able to get everything without needing advanced math knowledge. There is a cheat sheet present for math notation, which contains the common symbols for category theory and definitions for basic concepts required for the concepts of this project.

## Scope
This project focuses on the algebraic structures that many programming languages rely on. For each structure, we describe:
- The operation(s) it defines
- The laws those operations must satisfy
- Examples of types that implement the structure
- Full test suites verifying the adherence to the structure's laws

The reference will not be limited to only the most widely known structures. It will also include structures that appear more implicitly in standard libraries or compiler implementations.

That said, this project is not intended to be a complete reference of all type classes. The focus is specifically on algebraic structures and the laws that define them.

## Takeaways
By studying these algebraic structures and their laws, readers will learn how to reason about composition and transformation of data in a principled way. Because these abstractions are defined by laws rather than specific implementations, they can be reused across many different types and programs.

Understanding these structures makes it easier to:

- design predictable APIs
- compose behaviors safely
- reason about program transformations
- write code that is easier to verify and maintain

## How to run
Given that you checked out this repo locally and are inside the project repo:
1. `spago install`
2. `spago test`
