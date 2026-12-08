# Hashing

Hashing finds a record directly from its search key, without scanning the table or walking an index tree. It is best for equality searches, not range queries.

## Hash Function and Hash Table

- A **hash function** `h(k)` maps a key to an address.
- A **hash table** is an array of slots, or **buckets**, that stores records at those addresses.
- A good hash function is fast and spreads keys evenly.
- **Load factor** = number of keys / table size.

## Working and Collisions

With `h(k) = k mod 11`, the keys 14, 25 and 36 all map to slot 3. A **collision** happens when different keys get the same address.

## Collision Resolution Techniques

- **Chaining (open hashing):** each slot holds a linked list of the colliding keys.
- **Open addressing (closed hashing):** look for another free slot in the table.

For open addressing, with attempt `i = 0, 1, 2, ...`:

| Method | Probe sequence | Slots for 14, 25, 36 (m = 11) |
|--------|----------------|-------------------------------|
| Linear probing | `(h(k) + i) mod m` | 3, 4, 5 |
| Quadratic probing | `(h(k) + i²) mod m` | 3, 4, 7 |
| Double hashing | `(h(k) + i·h2(k)) mod m` | 3, 6, 9 |

Here `h2(k) = 7 - (k mod 7)`.

## Quadratic Probing and Double Hashing

- **Quadratic probing** reduces primary clustering (long runs of filled slots), but keys with the same home slot still follow the same path (secondary clustering).
- **Double hashing** uses a second function for the step size, which reduces both kinds of clustering. `h2(k)` must never be 0.

## Static Hashing

The number of buckets is **fixed**. When a bucket fills up, extra records go into **overflow chains**. It is simple, but long chains slow searches, and too many buckets waste space.

## Common Hash Function Forms

| Form | Idea | Example |
|------|------|---------|
| Division | `k mod m` | 25 mod 11 = 3 |
| Mid-square | Square the key, take middle digits | 56² = 3136 → 13 |
| Folding | Split the key and add the parts | 123456 → 12 + 34 + 56 = 102 |
| Multiplication | `floor(m × (k·A mod 1))`, 0 < A < 1 | k = 5, A = 0.618, m = 10 → 0 |

## Dynamic Hashing: Extendible Hashing

Buckets grow as data grows, using a **directory** of pointers.

- **Global depth (d):** number of hash bits used by the directory, which has `2^d` entries.
- **Local depth (d'):** number of bits shared by the keys in one bucket.

When a full bucket receives a new key:

1. If `d' < d`, split the bucket and update the pointers.
2. If `d' = d`, double the directory first, then split.
3. Redistribute the keys using one more bit.

## Linear Hashing

Linear hashing grows **one bucket at a time** and needs no directory.

- It starts with `N` buckets and uses `h_i(k) = k mod (N × 2^i)`.
- A **split pointer** marks the next bucket to split.
- On overflow, the bucket at the pointer is split (not necessarily the one that overflowed) using `h_(i+1)`.
- To search, use `h_i`. If the result is before the split pointer, use `h_(i+1)`.
- When all buckets of a round are split, increase `i` and reset the pointer to 0.

## Quick Comparison

| Feature | Static | Extendible | Linear |
|---------|--------|------------|--------|
| Bucket count | Fixed | Grows | Grows |
| Directory | No | Yes | No |
| Overflow chains | Common | Rare | Temporary |
