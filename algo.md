<details>
<summary>RADIX SORT</summary>

Radix Sort works by comparing binary digits (bits).
It is a stable sorting algorithm.

We need:
  - pa(value)
  - pb(value)
  - ra(value)


digit tested:
```
00`0`
````
```
100                             100
000                             000 
110                             110
001                    010      010
101             001    110      001
010             101    000      101
011             011    100      011
----   ----     ----   ----     ----   ----
a      b        a      b        a      b
```


digit tested:
```
0`0`0
````
```
100                             100
000                             000 
110                             001
010                    101      101
001             010    001      010
101             110    000      110
011             011    100      011
----   ----     ----   ----     ----   ----
a      b        a      b        a      b
```


digit tested:
```
`0`00
````
```
100                             000
000                             001 
001                             010
101                    011      011
010             100    010      100
110             101    001      101
011             110    000      110
----   ----     ----   ----     ----   ----
a      b        a      b        a      b
```

To handle negative numbers

They are handled in a separate final pass:
- Only negative numbers are pushed to stack B.
- They are then pushed back to stack A in reverse order.

pseudo code:
```
i_passe = 0
while (i_passe < 62):
    while (iterate over all elements in stack A):
        if (nb < 0):
            si (nb[i_passe] == 1):
                pa(nb)
            else
                ra(nb)
        else:
            si (nb[i_passe] == 0):
                pa(nb)
            else
                ra(nb)
    i_passe++
    while (stack B is not empty):
        pb(value)
while (iterate over all elements in stack A):
    if (nb < 0):
        si (nb[i_passe] == 1):
            pa(nb)
        else
            ra(nb)
    else
        break
while (stack B is not empty):
    pb(value)
```

</details>


## STABLE SORTING ALGORITHME

A stable sorting algorithm preserves the relative order of elements with equal values.

Example (sorting by a single digit):
```
    initial = [1a, 5, 7b, 7a, 1b]

    will be = [1a, 1b, 5, 7b, 7a].
```

Elements with equal values retain their original relative order:
  - 1a remains before 1b.
  - 7b remains before 7a.

## UNSTABLE SORTING ALGORITHME

An unstable sorting algorithm does not guarantee the preservation of the relative order of elements with equal values.

Example (sorting by a single digit):
```
    initial = [1a, 5, 7b, 7a, 1b]

    will be = [1b, 1a, 5, 7b, 7a].
```

Elements with equal values may change their relative order:
  - 1b may appear before 1a.
  - 7b may appear before 7a.
