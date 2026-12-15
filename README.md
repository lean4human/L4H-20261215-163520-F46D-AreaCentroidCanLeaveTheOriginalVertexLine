# The area centroid can leave the original vertex line

## Original statement

There is a strictly convex counterclockwise quadrilateral $ABCD$ whose initial area centroid $M$ differs from $A$. As $A$ moves straight to $M$ and the other vertices stay fixed, the quadrilateral stays strictly convex. The final area centroid lies off the initial line $AM$.

## Source or original work

The Open Problems Project records this observation in Steve Gray’s problem. Joseph O’Rourke and Gray revised the entry in August 2005.

## Definitions and assumptions

The lamina has uniform density. At time $t\in[0,1]$ the first vertex is $A+t(M-A)$. The line and the destination use the initial centroid throughout.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Transforming Polygons via Vertex-Centroid Moves

https://raw.githubusercontent.com/edemaine/topp/f351b28cdf824f3863ab526ae230303789cee27f/Problems/P.000060

File SHA-256: de6c9393805a731038c2c9741f842c07c0da5f3eead719076bd38199c377426b

Problem 60, Partial and Related Results, failure of the fixed line for the area centroid

A more difficult variant would be to use the area centroid
rather than the vertex centroid, in which case $m(t)$ does
not remain on $L$, so that a vertex move would have the flavor
of pursuit of a moving target.
