# Astro Bookings domain model guidelines

## Entities

Generate a list of entities with their attributes.

For each entity define their attributes in this order:

- A primary key (PK) that uniquely identifies the entity called `id`.
- Entities related with another must have an attribute named in the form `entity_id`.
- Attributes that are mandatory must be marked with (\*).
- The attributes that describe the entity.
- Attributes that have a small set of possible values must be marked with (enum:values).
- For date only values, use the format `name_date`.
- For date and time values, use the format `name_time`.
- When in doubt, use a suffix like `_number` or `_dollars` `_days`to clarify the attribute unit.

Example:

```markdown
1. **Rocket**
   - `id`: UUID (\*) PK
   - `supplier_id`: UUID (\*)
   - `name` (\*)
   - `price_per_seat_dollars` (\*)
   - `description`
   - `range` (enum: leo, iss, moon, mars)
```

## Relationships

For each relationship, we need to define:

- The entities that are related in the form `parent_entity` -> `child_entity`
- The cardinality of the relationship (One-to-One, One-to-Many, Many-to-Many)
- Always define the relationship from the parent entity to the child entity.
- The meaning of the relationship using the verbs _can have_, _belongs_...

Example:

```markdown
1. **Supplier** -> **Rocket** (One-to-Many)
   - A supplier _can have_ many rockets.
   - A rocket _belongs_ to one supplier.
```
