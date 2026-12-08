# Indexing

## Indexing in DBMS

An **index** is a separate data structure that helps the DBMS find rows quickly without scanning the whole table, much like the index of a book.

Each entry holds a **search key** and a **pointer** to the record or disk block.

| Advantages | Costs |
|------------|-------|
| Faster searching and often faster sorting | Extra storage space |
| Fewer disk block reads | Slower INSERT, UPDATE and DELETE, since indexes must be maintained |

```sql
CREATE INDEX index_name ON table_name (column_name);
DROP INDEX index_name;
```

PostgreSQL uses a **B-tree** index by default.

## Types of Indexing

### By Number of Entries

| Type | Description |
|------|-------------|
| Dense index | An entry for every search key value |
| Sparse index | Entries for only some values, usually one per block. The data file must be sorted on the key |

A dense index locates records more directly. A sparse index takes less space and is cheaper to maintain.

### By Structure of the Data File

| Type | Built on | Data file sorted on it? |
|------|----------|-------------------------|
| Primary index | Ordering key field (unique) | Yes |
| Clustering index | Ordering non-key field (has duplicates) | Yes |
| Secondary index | Any non-ordering field | No |

A file can be physically ordered on only one field, so it can have a primary index **or** a clustering index, but not both. It can have many secondary indexes.

## Clustering Index

A clustering index is used when records are sorted on a field with repeated values. It has one entry per distinct value, pointing to the first block that contains it.

Example: employees stored in order of `dept_id`.

| dept_id | Points to |
|---------|-----------|
| 1 | Block 1 |
| 2 | Block 3 |
| 3 | Block 4 |

In PostgreSQL, `CLUSTER` physically reorders a table once using an index. The order is not maintained for later changes.

```sql
CLUSTER table_name USING index_name;
```

## Multilevel Indexing

When an index is too large to search efficiently, we build an **index on the index**.

```text
Outer index (second level)
        |
Inner index (first level)
        |
    Data blocks
```

- The first level indexes the data file.
- Each higher level is a sparse index on the level below.
- Levels are added until the top level fits in one block.

This reduces disk reads. **B-trees** and **B+ trees** are balanced multilevel indexes that stay efficient as data is inserted and deleted.
