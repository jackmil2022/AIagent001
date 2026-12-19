---
title: Properties of a well-formed field
tags: fld, field, checklist
---

## Properties of a well-formed field

A field's structure depends on what its values represent, not just its name.

```text
Elements of the ideal field — every field must satisfy all of these:
  - It represents a distinct characteristic of the table's subject.
  - It contains only a single value (not a list).
  - It cannot be broken into smaller meaningful components (it is atomic).
  - It does not contain a calculated or concatenated value.
  - It is unique within the entire database structure
    (the only fields duplicated across tables are the keys that relate them).
  - It keeps the majority of its characteristics when it appears in more than one table
    (i.e. a foreign key matches its primary key's specification).
```

A list of values is multivalued, a value carrying two distinct items is multipart, and a value recomputed from another field is calculated.
