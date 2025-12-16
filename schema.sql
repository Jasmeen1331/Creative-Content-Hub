-- ============================================
-- Creative Content Hub (CCH) Database Schema
-- Author: Jasmeen (21236862)
-- Course: CO2701 Database Design
-- Academic Year: 2024-2025
-- ============================================

-- This schema implements a normalized relational database
-- for managing digital content, customers, suppliers, orders,
-- deliveries, invoices, and returns for CCH platform.

-- ============================================
-- TABLE CREATION
-- ============================================

-- Customer Table
-- Stores customer information
CREATE TABLE Customer (
    CustomerID NUMBER PRIMARY KEY,
    Name VARCHAR2(255) NOT NULL,
    PhoneNumber VARCHAR2(15),
    Email VARCHAR2(100) UNIQUE,
    PrimaryAddress VARCHAR2(500) NOT NULL
);

-- Customer Site Table  
-- Manages multiple delivery locations per customer (1:M relationship)
CREATE TABLE CustomerSite (
    SiteID NUMBER PRIMARY KEY,
    CustomerID NUMBER,
    SiteAddress VARCHAR2(500),
    SitePhoneNumber VARCHAR2(15),
    SiteEmail VARCHAR2(100),
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- Supplier Table
-- Stores supplier company information
CREATE TABLE Supplier (
    SupplierID NUMBER PRIMARY KEY,
    CompanyName VARCHAR2(255) NOT NULL,
    ContactPerson VARCHAR2(255),
    PrimaryAddress VARCHAR2(500) NOT NULL,
    PhoneNumber VARCHAR2(15)
);

-- Content Type Table
-- Defines content categories (Image, Video, Text, etc.)
CREATE TABLE ContentType (
    ContentTypeID NUMBER PRIMARY KEY,
    ContentType VARCHAR2(50) NOT NULL UNIQUE
);

-- Content Table
-- Stores digital content items
CREATE TABLE Content (
    ContentID NUMBER PRIMARY KEY,
    Title VARCHAR2(255) NOT NULL,
    Description VARCHAR2(1000),
    ContentTypeID NUMBER,
    Price NUMBER(10,2) NOT NULL,
    FOREIGN KEY (ContentTypeID) REFERENCES ContentType(ContentTypeID)
);

-- Supplier Content Junction Table
-- M:M relationship between Suppliers and Content
CREATE TABLE SupplierContent (
    SupplierID NUMBER,
    ContentID NUMBER,
    PRIMARY KEY (SupplierID, ContentID),
    FOREIGN KEY (SupplierID) REFERENCES Supplier(SupplierID),
    FOREIGN KEY (ContentID) REFERENCES Content(ContentID)
);

-- Orders Table
-- Tracks customer orders
CREATE TABLE Orders (
    OrderID NUMBER PRIMARY KEY,
    CustomerID NUMBER,
    OrderDate DATE NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
);

-- Order Content Junction Table
-- M:M relationship between Orders and Content
CREATE TABLE OrderContent (
    OrderID NUMBER,
    ContentID NUMBER,
    Quantity NUMBER NOT NULL,
    PriceAtOrderTime NUMBER(10,2) NOT NULL,
    PRIMARY KEY (OrderID, ContentID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (ContentID) REFERENCES Content(ContentID)
);

-- ============================================
-- INDEXES FOR PERFORMANCE OPTIMIZATION
-- ============================================

-- Index on Customer Email for faster searches
CREATE INDEX idx_customer_email ON Customer(Email);

-- Index on CustomerID in CustomerSite for faster joins
CREATE INDEX idx_customersite_customerid ON CustomerSite(CustomerID);

-- Index on OrderDate for date-range queries
CREATE INDEX idx_orders_orderdate ON Orders(OrderDate);

-- Index on ContentType for category-based filtering
CREATE INDEX idx_content_type ON Content(ContentTypeID);

-- Comments for documentation
COMMENT ON TABLE Customer IS 'Stores customer information including contact details';
COMMENT ON TABLE CustomerSite IS 'Multiple delivery sites per customer (1:M relationship)';
COMMENT ON TABLE Content IS 'Digital content items available for purchase';
COMMENT ON TABLE Orders IS 'Customer order records';
COMMENT ON TABLE OrderContent IS 'Junction table linking orders to content items with quantities';
