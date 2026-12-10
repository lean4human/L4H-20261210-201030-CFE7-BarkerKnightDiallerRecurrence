# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s Knight-Dialler Recurrence Conjecture

## Original statement

    For each integer $n\ge 1$, let $a(n)$ be the number of length-$n$ digit strings that can be dialled by a chess knight on the specified telephone keypad. Each string records the starting digit followed by the digits reached on $n-1$ moves.
    
    Prove that for every integer $n>6$,
    
    $$a(n)=6\,a(n-2)-4\,a(n-4).$$

## Source or original work

    Colin Barker’s conjecture dated 1 October 2019 in the FORMULA field of OEIS A327692. Derek Lim created the sequence entry on 22 September 2019.

## Definitions and assumptions

    Use the keypad
    
    $$\begin{matrix}1&2&3\\4&5&6\\7&8&9\\ *&0&\#\end{matrix}$$
    
    The knight can start on any digit. Each move changes one coordinate by two cells and the other by one cell. Only the digit cells are available. Leading zeros and revisits to digits are allowed.
