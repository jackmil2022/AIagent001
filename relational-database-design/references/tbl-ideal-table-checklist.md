---
title: Six properties of a well-formed table
tags: tbl, table, checklist
---

## Six properties of a well-formed table

```text
Elements of the ideal table — every table must satisfy all six:
  1. It represents a single subject (an object or an event).
  2. It has a primary key.
  3. It contains no multipart or multivalued fields.
  4. It contains no calculated fields.
  5. It contains no unnecessary duplicate fields
     (a field used to relate tables — a foreign key — is the one allowed duplicate).
  6. It contains only an absolute minimum of redundant data.
```

A relational database is never completely free of redundant data (foreign keys repeat by design); the goal is the *minimum*.
