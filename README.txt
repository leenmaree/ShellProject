===========================================
    Pharmacy Management System (PMS)
===========================================

 Description:
----------------
[Efficient pharmacy management relies on maintaining accurate records of inventory, sales, 
and customer information. Automating these tasks with a Linux shell script improves workflow,
reduces the risk of errors, and offers a user-friendly, interactive interface. In this
assignment,students are tasked with designing and implementing a 
Pharmacy Management System (PMS) using shell scripting.]

 Authors:
--------------
- Name 1 – [Leen Maree]
- Name 2 – [Sarah Jack]
Course: [ENCS3130 Linux Laboratory]
University: [Birzeit University]
Semester: [Second Semester, 2024/2025]

 Project Files:
------------------
- [main.sh]         → [Displays a menu to the user to let him/her choose a field to make some operations like : inventory management, sales management]
- [invent.sh]    → [Displays a menu to the user to let him/her choose some operations like: add medicine, update..]
- [sale.sh]    → [To perform a sale operation and displays an receipt of the sale]
- [report.sh]    → [Displays a menu to the user to let him/her choose some operations and display reports like : display all the medicines that has expried]
- [remove.sh]    → [Remove a line from the text file]
- [search.sh]    → [Displays a menu to the user to let him/her choose a search operation on a medicine or on a customer]
- [top.sh]    → [Gives the top k medicines that has saled most, sorted by quantity descendingly]
- [check.sh]    → [Checks whether the quantity the user has entered is less or equal]
- [generatAtPeriod.sh]    → [generates sales reports for a given period.]
- [priceValidation.sh]    → [validate price whether its an integer or not  ]
- [quantityValidation.sh]    → [validate quantity whether its an integer or not]
- [dateValidation.sh]    → [validate date on a specific format YYYY-MM-DD]
- [duplicateValidation.sh]    → [checks whether the name of a medicine is duplicated or not]
- [inventory.txt]       → [Stores medicine details: name, quantity, price, expiry date, category]
- [sales.txt]       → [Stores sales transactions: date, medicine name, quantity, total price]
- [customer.txt]       → [Stores sales transactions: date, medicine name, quantity, total price]
- [expDateMed.txt]       → [Stores the exipred medicines]
- [total_Sales.txt]       → [Stores all the sales]
- [sorted_sales.txt]       → [Stores all the sales in a sorted way descendingly]
- [error.txt]       → [Logs errors and invalid operations]
- [logs.txt]       → [Logs errors and invalid operations]
- [README.txt]     → This documentation file


 Technologies Used:
----------------------
- Programming Language: [shell script]
- Compiler/Interpreter: [bash]
- OS/Platform: [Linux(ubuntu)]

 How to Compile and Run:
---------------------------
1. Open terminal
2. Navigate to the project directory: type cd PMS 
3. Run the program:
   [./main.sh]

Usage Instructions:
-----------------------
[Explain how the program works, what the user should input, and what the expected output is.]

Data Handling:
------------------
[The stored by redirecting it to txt files and loaded by extracting it by using shell commands]
