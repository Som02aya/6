const { error } = require("console")
const express=require("express")
const mysql2=require("mysql2")
const app=express()
const port =3000
app.use(express.json())
const db =mysql2.createConnection({
    host:'127.0.0.1',
    port:3306,
    user:'root',
    password:'',
    database:"somaya"
})
db.connect((error)=>{
    if(error){
        console.log("cant connect");
        
    }
    else{
        console.log("connected");
    }
})
module.exports = db;
//TABELS 1
db.query(`
CREATE TABLE IF NOT EXISTS  Suppliers (
    SupplierID INT PRIMARY KEY AUTO_INCREMENT,
    SupplierName VARCHAR(100),
    ContactNumber VARCHAR(20)
)
`);
db.query(`
CREATE TABLE IF NOT EXISTS Products (
    ProductID INT PRIMARY KEY AUTO_INCREMENT,
    ProductName VARCHAR(100),
    Price DECIMAL(10,2),
    StockQuantity INT,
    SupplierID INT,
    FOREIGN KEY (SupplierID) REFERENCES Suppliers(SupplierID)
)
`);
db.query(`
CREATE TABLE IF NOT EXISTS Sales (
    SaleID INT PRIMARY KEY AUTO_INCREMENT,
    ProductID INT,
    QuantitySold INT,
    SaleDate DATE,
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
)
`);
console.log("Tables created");
// 2
db.query(
  `ALTER TABLE Products ADD Category VARCHAR(100)`,
  (errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("Category column added");
    }
  }
);
//3
db.query(
  `ALTER TABLE Products DROP COLUMN Category `,
  (errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("Category column DROPED");
    }
  }
);

//4
db.query(
  `ALTER TABLE Suppliers MODIFY COLUMN ContactNumber VARCHAR (15) `,
  (errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("DATATYPE CHANGED");
    }
  }
);
//5
db.query(
  `ALTER TABLE Products MODIFY COLUMN ProductName VARCHAR(100) NOT NULL `,
  (errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("not null ");
    }
  }
);
//6
db.query(
  `INSERT INTO Suppliers (SupplierName,ContactNumber) VALUES ('FreshFoods','01001234567')  `,
  (errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("SupplierName AND ContactNumber ADDED SUCCESSFULY");
    }
  }
);

db.query(
  `INSERT INTO Products (ProductName, Price, StockQuantity, SupplierID) VALUES ('Milk', 15, 50, (SELECT SupplierID FROM Suppliers WHERE SupplierName='FreshFoods'LIMIT 1)),
('Bread', 10, 30, (SELECT SupplierID FROM Suppliers WHERE SupplierName='FreshFoods'LIMIT 1)),
('Eggs', 20, 40, (SELECT SupplierID FROM Suppliers WHERE SupplierName='FreshFoods'LIMIT 1))
`,
  (errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("ProductName, Price, StockQuantity, SupplierID ADDED SUCCESSFULY");
    }
  }
);

 db.query(
  `INSERT INTO Sales (QuantitySold, SaleDate, ProductID)
   VALUES (
     2,
     '2025-05-20',
     (SELECT ProductID FROM Products WHERE ProductName='Milk' LIMIT 1)
   )`,
  (err) => {
    if (err) {
      console.log("ERROR:", err.message);
    } else {
      console.log("Sale added successfully");
    }
  }
);

db.query(`
UPDATE Products
SET Price = 25
WHERE ProductName = 'Bread'
`,
(errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("bread updated successfulu");
    }
  }
);

//7
db.query(`
DELETE from Products
WHERE ProductName = 'Eggs'
`,
(errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("eggs deleted successfulu");
    }
  }
);
//8
//9- Retrieve the total quantity sold for each product.
db.query(`
    SELECT ProductName,
       (SELECT SUM(QuantitySold)FROM Sales
        WHERE Sales.ProductID = Products.ProductID) FROM Products;


`,
(errorr, result) => {
    if (errorr) {
      console.log("ERROR:", errorr);
    } else {
      console.log("Retrieve the total quantity sold for each product successfulu");
    }
  }
);

//10-Get the product with the highest stock.
db.query(
  `SELECT ProductName, StockQuantity
   FROM Products
   WHERE StockQuantity = (SELECT MAX(StockQuantity) FROM Products)`,
  (err, result) => {
    if (err) {
      console.log("ERROR:", err.message);
    } else {
      console.log("Get the product with the highest stock successfully");
      
    }
  }
);

//11-Find suppliers with names starting with 'F'.
db.query(
  `SELECT SupplierName
   FROM suppliers
   WHERE SupplierName LIKE'F%'`,
  (err, result) => {
    if (err) {
      console.log("ERROR:", err.message);
    } else {
      console.log("Find suppliers with names starting with 'F'");
      
    }
  }
);

//12-Show all products that have never been sold.
db.query(
  `SELECT ProductName
   FROM products
   WHERE ProductID NOT IN (SELECT ProductID FROM Sales);`,
  (err, result) => {
    if (err) {
      console.log("ERROR:", err.message);
    } else {
      console.log("all products that have never been sold");
      
    }
  }
);

//13-Get all sales along with product name and sale date.

db.query(
  `SELECT 
    (SELECT ProductName FROM Products WHERE Products.ProductID = Sales.ProductID) AS ProductName,
    QuantitySold,
    SaleDate FROM Sales;
 `,
  (err, result) => {
    if (err) {
      console.log("ERROR:", err.message);
    } else {
      console.log("Get all sales along with product name and sale date");
      
    }
  }
);

//14-Create a user “store_manager” and give them SELECT, INSERT, and UPDATE permissions on all tables. (0.5

db.query(
  `CREATE USER IF NOT EXISTS 'store_manager'@'localhost' IDENTIFIED BY 'somaya23'`,
  (error, result) => {
    if (error) console.log("ERROR:", error);
    else {
      console.log("User store_manager created successfully");

    
    }
  }
);

db.query(
        `GRANT SELECT, INSERT, UPDATE ON somaya.* TO 'store_manager'@'localhost'`,
        (errorr, result2) => {
          if (errorr) console.log("ERROR:", errorr);
          else console.log("Permissions granted to store_manager successfully");
        }
      );

db.query(
  `REVOKE UPDATE ON somaya.* FROM 'store_manager'@'localhost'`,
  (error, result) => {
    if (error) console.log("ERROR:", error);
    else console.log("UPDATE permission revoked from store_manager successfully");
  }
);
db.query(
  `GRANT DELETE ON somaya.Sales TO 'store_manager'@'localhost'`,
  (err, result) => {
    if (err) console.log("ERROR:", err.message);
    else console.log("DELETE permission granted on Sales to store_manager successfully");
  }
);
