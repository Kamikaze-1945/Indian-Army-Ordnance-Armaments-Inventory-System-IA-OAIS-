# Indian Army Ordnance & Armaments Inventory System (IA-OAIS)

## Project Overview

IA-OAIS is a Database Management System designed to manage
military equipment, ammunition, personnel, suppliers, storage
locations, equipment transfers and maintenance records.

The project aims to reduce data redundancy, maintain data
integrity and improve inventory management through a
centralized relational database.

## Tech Stack

- MySQL 8.0
- MySQL Workbench
- SQL

## Key Features

- Equipment and ammunition inventory management
- Military unit and personnel management
- Supplier and depot management
- Ammunition expiry monitoring
- Equipment transfer and voucher management
- Technician certification validation
- Equipment maintenance and serviceability tracking
- Unit-wise equipment valuation reports
- Transaction management and error handling

## Database Design

The database consists of 12 core relational tables and
one additional ammunition safety alert table.

The database design follows normalization up to BCNF
(Boyce-Codd Normal Form).

It implements:

- Primary, foreign and composite keys
- One-to-many and many-to-many relationships
- Weak entities and derived attributes
- Functional dependencies
- CHECK and UNIQUE constraints
- Referential integrity

## Project Phases

| Phase | Description |
|-------|-------------|
| Phase 1 | Case study and requirement analysis |
| Phase 2 | ER diagrams and relational schema |
| Phase 3 | Functional dependencies, normalization and SQL implementation |
| Phase 4 | Cursors, functions, triggers and stored procedures |

## Advanced SQL Implementation

### Cursors
- Ammunition Expiry Audit
- Unit Equipment Valuation Report

### Functions
- Equipment Age Calculation
- Technician Certification Validation

### Triggers
- Prevention of unserviceable equipment transfers
- Automatic serviceability update after maintenance

### Stored Procedures
- Transfer Voucher Creation
- EME Maintenance Record Management

## How to Run

1. Download the SQL file from this repository.
2. Open MySQL Workbench.
3. Connect to your local MySQL server.
4. Open IA_OAIS_Database.sql.
5. Execute the SQL script.
6. Refresh the Schemas panel.
7. Select the ia_oais_phase3 database.

## Repository Contents

- IA_OAIS_Database.sql - Complete database implementation
- IA_OAIS_All_Four_Phases.pdf - Project documentation
- README.md - Project overview and instructions

## Academic Disclaimer

This project has been developed for academic and
educational purposes. It is not an official Indian Army
inventory management system.
