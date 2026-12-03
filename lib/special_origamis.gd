#! @Chapter More special Origamis
#! @ChapterLabel Special-origamis
#! This section lists functions for the construction of some special families of origamis.

#! @Section Functions for constructing special origamis

#! @Arguments d
#! @Returns An Origami
#! @Description
#! This function returns a random origami of degree $d$. It is usually used for testing.
#! As it is randomised over its permutations, the probability distribution is not guaranteed to be uniform on the orbits.
DeclareGlobalFunction("RandomOrigami");
#! @Arguments n
#! @Returns A special origami
#! @Description
#! This function returns special origamis, so called Xorigamis. Xorigamis have degree $2n$.
#! The horizontal permutation is the $2n$-cycle $(1,\ldots, 2n)$  and the vertical permutation is of the form:
#! $$(1,2)(3,4)..(2n-1,2n)$$
#! @BeginExampleSession
#! gap> XOrigami(2);
#! Origami((1,2,3,4), (1,2)(3,4), 4)
#! @EndExampleSession
DeclareGlobalFunction("XOrigami");

#! @Arguments a b d
#! @Returns A special origami
#! @Description
#! The elevator origami consists of $d$ steps of height $b$ and length $a$.
#! The last step is connected to the first step. 
#! @BeginExampleSession
#! gap> ElevatorOrigami(2,0,3);
#! Origami((1,2)(3,5)(4,6), (1,3)(2,4)(5,6), 6)
#! @EndExampleSession
 DeclareGlobalFunction("ElevatorOrigami");

#! @Arguments a b d
#! @Returns A special origami
#! @Description
#! The staircase origami consists of $d$ steps of height $b$ and length $a$.
#! a,b,d are natural numbers, a,d >= 1
#! Each step consists of a + b squares Q_1,...,Q_{a+b} where:
#! the right edge of Q_i is glued to the left edge of Q_{i+1} for i in {1,...,a-1}
#! the upper edge of Q_i is glued to the lower edge of Q_{i+1} for i in {a,...,a+b-1}
#! the upper edge of Q_{a+b} in Step j is glued to the lower edge of Q_1 in Step j+1 for j in {1,..,d-1}
#! for all edges: in the given picture opposite edges are glued
#! @BeginExampleSession
#! gap> StaircaseOrigami(2,0,3);
#! Origami((1,2)(3,4)(5,6), (2,3)(4,5), 6)
#! @EndExampleSession
DeclareGlobalFunction("StaircaseOrigami");
