# Creative Content Hub (CCH) - Database System

[![SQL](https://img.shields.io/badge/SQL-Oracle-red.svg)](https://www.oracle.com/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Course](https://img.shields.io/badge/Course-CO2701-blue.svg)]()

## Overview

The **Creative Content Hub (CCH)** is a comprehensive database management system designed for managing and distributing digital content. This project implements a normalized relational database schema supporting content management, customer orders, supplier relationships, and analytics for a digital content platform.

### Key Features

- ✅ **Normalized Database Design**: Follows 3NF (Third Normal Form) principles
- 📈 **Comprehensive Analytics**: Business intelligence queries for data-driven decisions
- 🔗 **Relational Integrity**: Foreign key constraints ensure data consistency
- 🚀 **Optimized Performance**: Strategic indexes for query optimization
- 📊 **Oracle APEX Integration**: Web-based database application interface
- 🔒 **ACID Compliance**: Ensures reliable transaction processing

## Database Architecture

### Entity Relationship Overview

The database manages the following core entities:

1. **Customers** - Customer information and contact details
2. **CustomerSites** - Multiple delivery locations per customer (1:M)
3. **Suppliers** - Content supplier companies
4. **Content** - Digital content items (Images, Videos, Text)
5. **ContentType** - Content categorization
6. **Orders** - Customer purchase orders
7. **OrderContent** - Order line items (M:M junction)
8. **SupplierContent** - Supplier-Content relationships (M:M)

### Normalization

The database follows **Third Normal Form (3NF)**:

- **1NF**: All attributes contain atomic values
- **2NF**: No partial dependencies on composite keys
- **3NF**: No transitive dependencies between non-key attributes

This design eliminates data redundancy and prevents update anomalies while maintaining referential integrity.

## Project Structure

```
Creative-Content-Hub/
├── schema.sql           # Complete database schema with tables and indexes
├── queries.sql          # Analytics and business intelligence queries  
├── README.md            # Project documentation
├── LICENSE              # MIT License
└── .gitignore           # Git ignore rules
```

## Database Schema

### Core Tables

#### Customer Table
```sql
CREATE TABLE Customer (
    CustomerID NUMBER PRIMARY KEY,
    Name VARCHAR2(255) NOT NULL,
    PhoneNumber VARCHAR2(15),
    Email VARCHAR2(100) UNIQUE,
    PrimaryAddress VARCHAR2(500) NOT NULL
);
```

#### Content Table  
```sql
CREATE TABLE Content (
    ContentID NUMBER PRIMARY KEY,
    Title VARCHAR2(255) NOT NULL,
    Description VARCHAR2(1000),
    ContentTypeID NUMBER,
    Price NUMBER(10,2) NOT NULL,
    FOREIGN KEY (ContentTypeID) REFERENCES ContentType(ContentTypeID)
);
```

### Junction Tables

Junction tables implement many-to-many relationships:

- **OrderContent**: Links Orders to Content items
- **SupplierContent**: Links Suppliers to Content items

## Analytics Queries

The system includes comprehensive analytics queries for business intelligence:

### Revenue Analysis
- Top-selling content by revenue
- Monthly revenue trends (last 12 months)
- Revenue by supplier
- Revenue by content category

### Customer Insights
- Customer lifetime value
- Most active customers
- Average order value by customer

### Operational Metrics
- Recent orders (last 30 days)
- Content sales by category
- Supplier performance metrics

## Installation & Setup

### Prerequisites

- Oracle Database 11g or higher
- SQL*Plus or Oracle SQL Developer
- Oracle APEX (optional, for web interface)

### Database Setup

1. **Clone the repository**
```bash
git clone https://github.com/Jasmeen1331/Creative-Content-Hub.git
cd Creative-Content-Hub
```

2. **Execute schema creation**
```bash
sqlplus username/password@database
@schema.sql
```

3. **Run analytics queries**
```bash
@queries.sql
```

### Oracle APEX Access

**Workspace**: jasmeen132  
**Email**: jasmeen1331@gmail.com  
**Password**: [Contact repository owner]

## Key Design Decisions

### Why Relational Database?

1. **Structured Data**: Content, customers, and orders have well-defined relationships
2. **ACID Properties**: Ensures transaction reliability for orders and payments
3. **Query Flexibility**: SQL provides powerful querying for analytics
4. **Data Integrity**: Foreign key constraints maintain referential integrity
5. **Industry Standard**: Wide adoption and mature ecosystem

### Performance Optimization

Strategic indexes are implemented for:
- Customer email lookups
- CustomerSite foreign key joins  
- Order date range queries
- Content type filtering

## Business Value

### For CCH Platform

- **Operational Efficiency**: Streamlined content management and order processing
- **Data Analytics**: Insights into sales trends and customer behavior
- **Scalability**: Handles growing data volumes with optimized queries
- **Data Integrity**: Prevents inconsistent or duplicate data

### Analytics Insights

- Identify top-performing content for marketing focus
- Track revenue trends for strategic planning  
- Analyze customer purchasing patterns
- Monitor supplier performance

## Academic Context

**Course**: CO2701 Database Design  
**Academic Year**: 2024-2025  
**Institution**: University of Lancashire  
**Student**: Jasmeen (ID: 21236862)

### Assignment Goals

- Design normalized and effective database schema
- Implement SQL scripts for table creation and constraints
- Optimize database performance through indexing
- Ensure data integrity with proper constraints
- Demonstrate analytics capabilities

## Technologies Used

- **Database**: Oracle Database
- **Query Language**: Oracle SQL
- **Web Interface**: Oracle APEX
- **Normalization**: 3NF (Third Normal Form)
- **Design Tool**: ERD (Entity Relationship Diagram)

## Future Enhancements

- [ ] Add delivery and invoice tracking
- [ ] Implement return management system
- [ ] Add audit logging for compliance
- [ ] Expand analytics dashboards
- [ ] Add user authentication and roles
- [ ] Implement stored procedures for complex operations
- [ ] Add triggers for automated business rules

## References

1. Elmasri, R. & Navathe, S.B. (2016). *Fundamentals of Database Systems*. 7th edn. Pearson.
2. Date, C.J. (2004). *An Introduction to Database Systems*. 8th edn. Addison-Wesley.
3. Garcia-Molina, H., Ullman, J.D. & Widom, J. (2014). *Database Systems: The Complete Book*. 2nd edn. Pearson.
4. Codd, E.F. (1970). 'A Relational Model of Data for Large Shared Data Banks', *Communications of the ACM*, 13(6), pp. 377-387.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

**Jasmeen** (Student ID: 21236862)  
Final Year Computer Science Student  
University of Lancashire

## Acknowledgments

- University of Lancashire CS Department
- CO2701 Database Design Course Instructors  
- Oracle Database Community

---

⭐ **Star this repository if you find it helpful for your database design projects!**
