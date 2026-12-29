# Project Scope

## Mission

PageLab is an open-source educational relational database management system built from scratch in modern C++.

Its mission is to make database internals observable, understandable, and accessible for experimentation through real database engine operations.

## Target Audience

- Computer science students
- Educators
- Systems programming developers
- Developers studying database internals

## MVP

The minimum viable product is targeted for release `v0.5.0`.

The MVP must provide a standalone embedded relational database with persistent storage, limited SQL support, and observable internal mechanisms.

### Storage Engine

- Custom binary database file format
- Fixed-size pages
- Page allocation and deallocation
- Persistent page storage
- Page-based disk I/O

### Buffer Pool

- In-memory page caching
- Page replacement
- Dirty page management
- Page pinning and unpinning

### Table Engine

- Relational tables
- Slotted pages
- Record serialization and deserialization
- Record identifiers
- Persistent database catalog

### Index Engine

- Persistent B+ tree indexes
- Index insertion and deletion
- Key-based lookup
- Node splitting and merging

### SQL Engine

Supported SQL statements and clauses:

- `CREATE TABLE`
- `DROP TABLE`
- `INSERT`
- `SELECT`
- `WHERE`
- `UPDATE`
- `DELETE`
- `CREATE INDEX`

Supported data types:

- `INTEGER`
- `DOUBLE`
- `BOOLEAN`
- `VARCHAR`

### User Interface

- Command-line interface
- SQL query execution
- Query result display

### Observability

- Structured internal engine events
- Physical page inspection
- Buffer pool visualization
- B+ tree visualization
- Query execution tracing

Visualization must reflect actual database engine operations rather than predefined simulations.

The database engine must remain independent of the visualization layer.

## Non-Goals

The following features are outside the scope of the initial MVP:

- Transaction management and full ACID guarantees
- Write-ahead logging
- Crash recovery
- Multithreading and concurrent database access
- JOIN operations
- Subqueries
- Aggregate functions
- Advanced query optimization
- Distributed storage and replication
- Client-server architecture
- Full SQL standard compliance
- Production-grade reliability

These limitations do not prevent their introduction in future releases.

## Acceptance Criteria

The MVP is considered complete when:

- The database uses its own persistent binary file format.
- Data remains accessible after a clean database shutdown and reopening.
- The buffer pool supports page caching and replacement.
- Relational tables and persistent catalog metadata are supported.
- Persistent B+ tree indexes are functional.
- The defined SQL subset can be executed through the CLI.
- Internal storage, caching, and indexing operations can be inspected and visualized.
- Core components are covered by unit and integration tests.
- The project builds and passes tests on macOS ARM64 and Linux x86-64.

## Design Principles

- Correctness over premature optimization
- Explicit resource ownership
- Modular and testable architecture
- Minimal external dependencies
- Separation of database logic and visualization
- Reproducible experiments
- Educational value over feature quantity

## Open Design Questions

Detailed architectural decisions, including the database file format, SQL grammar, page replacement policy, event representation, and visualization technology, will be addressed during the design of the corresponding components.