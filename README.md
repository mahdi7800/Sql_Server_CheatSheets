# SQL Server Cheat Sheets

A practical collection of Microsoft SQL Server scripts, T-SQL examples, database administration scenarios, reporting queries, functions, and stored procedures.

This repository is intended to be a useful reference for SQL Server learners, backend developers, database administrators, and anyone who wants to improve their T-SQL skills through practical examples.

![Microsoft SQL Server](https://img.shields.io/badge/Database-Microsoft_SQL_Server-CC2927?logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/Language-T--SQL-blue)
![Stored Procedures](https://img.shields.io/badge/SQL-Stored_Procedures-4479A1)
![Functions](https://img.shields.io/badge/SQL-Functions-4479A1)
![Northwind](https://img.shields.io/badge/Database-Northwind-6B7280)
![License](https://img.shields.io/badge/License-MIT-green)

[![Donate](https://img.shields.io/badge/Donate-Support_this_project-orange?logo=buymeacoffee&logoColor=white)](https://daramet.com/d_mahdi47?webintent&donate=600000&message=thanks)

---

## About This Repository

This repository contains a collection of SQL Server scripts and practical examples covering database design, database administration, data manipulation, reporting, advanced queries, user-defined functions, and stored procedures.

The initial collection was compiled in **2019**, following participation in SQL Server classes taught by **Eng. Parviz Aghasadeghi**. It has since been organized into a collection of reusable scripts and examples for learning and reference.

Most of the practical query examples use the **Northwind** sample database.

The goal is to keep useful SQL Server examples organized, accessible, and freely available for educational and development purposes.

## Topics Covered

### Database Design & Schema Management

- ERP Database Design
- Schema Creation and Management
- Table Structure Design
- Database Object Organization
- Relational Database Concepts

### Data Definition Language (DDL)

- `CREATE`
- `ALTER TABLE`
- Adding and Removing Columns
- Modifying Table Structures
- `DROP`
- `TRUNCATE`
- `DELETE`

### Data Manipulation Language (DML)

- `INSERT INTO`
- `SELECT INTO`
- `UPDATE`
- Data Copying and Migration
- Working with Existing Tables

### SQL Server Administration

- System Functions
- System Variables
- Error Handling Functions
- Database Backup and Recovery
- Transaction Log Management

### Backup & Disaster Recovery

- Full Backup
- Differential Backup
- Transaction Log Backup
- Tail-Log Backup
- Log File Recovery
- Emergency Recovery Scenarios

### Reporting & Analytics

- Aggregate Functions
- `GROUP BY`
- `GROUPING SETS`
- `PIVOT`
- Window Functions
- Ranking Functions
- Product and Sales Analysis
- Employee and Order Reports

### Advanced T-SQL Techniques

- Subqueries
- `EXISTS`
- `ANY`
- `ALL`
- `IN`
- `CASE` Expressions
- Views
- Window Functions
- Dynamic SQL
- `sp_executesql`
- Cursors
- `NTILE`

---

## Repository Structure

```text
.
├── LICENSE
├── README.md
├── readme.txt
│
├── Scripts
│   └── InstNwnd (1).sql
│
└── Sql_Server_CheatSheets
    │
    ├── demo_aggregation_and_groupby_reports.sql
    ├── demo_cursor_grouped_sales_analysis.sql
    ├── demo_custom_orderby_case.sql
    ├── demo_drop_truncate_delete.sql
    ├── demo_dynamic_sql_sp_executesql.sql
    ├── demo_erp_database_design.sql
    ├── demo_insert_select_into.sql
    ├── demo_ntile_orders_partition.sql
    ├── demo_rebuild_log_file.sql
    ├── demo_schema_management_examples.sql
    ├── demo_sql_backup_commands.sql
    ├── demo_subquery_operators_all_any_exists_in.sql
    ├── demo_system_functions_and_variables.sql
    ├── demo_table_alter_operations.sql
    ├── demo_tail_log_backup.sql
    ├── demo_update_and_alter_table.sql
    ├── demo_window_functions_reports.sql
    ├── demo_window_View_reports.sql
    │
    ├── report_employee_orders_freight_by_year.sql
    ├── report_employee_order_count_pivot.sql
    ├── report_lowest_order_sales_comparison.sql
    ├── report_max_price_product_per_category.sql
    ├── report_products_price_range.sql
    ├── report_products_summary_by_category_supplier.sql
    ├── report_top5_active_products_sales.sql
    │
    ├── Functions
    │   ├── Scalar_Functions
    │   │   ├── fn_CapitalizeFirstLetter.sql
    │   │   ├── fn_GetOrderTotal.sql
    │   │   ├── fn_product_profit_function.sql
    │   │   └── fn_ProperCase.sql
    │   │
    │   └── Table_Valued_Functions
    │       ├── fn_customer_orders_by_country_function.sql
    │       ├── fn_customer_orders_profit_function.sql
    │       ├── fn_customer_product_purchase_summary.sql
    │       └── fn_employee_sales_summary_function.sql
    │
    ├── SP
    │   ├── usp_DeleteCustomer.sql
    │   ├── usp_DeleteEmployee.sql
    │   ├── usp_GetInvoice.sql
    │   ├── usp_InsertCustomer.sql
    │   ├── usp_InsertEmployee.sql
    │   ├── usp_ProcessCustomerOperation.sql
    │   ├── usp_ProcessEmployeeOperation.sql
    │   ├── usp_UpdateCustomer.sql
    │   ├── usp_UpdateEmployee.sql
    │   │
    │   └── Test
    │       ├── Test_usp_GetInvoice.sql
    │       ├── Test_usp_ManageCustomers.sql
    │       └── Test_usp_ManageEmployee.sql
    │
    └── Pictures
        ├── Checklist_Sql_Server.jpg
        ├── Sql_Joins_Visulization.jpg
        └── [Query and report screenshots]
```

---

## SQL Scripts

The following sections describe the main scripts included in the repository.

### Database Design & Schema Management

| File | Description |
|---|---|
| `demo_erp_database_design.sql` | Practical ERP database design example and database object organization. |
| `demo_schema_management_examples.sql` | Examples of creating and managing database schemas. |

### DDL & Table Management

| File | Description |
|---|---|
| `demo_table_alter_operations.sql` | Modifying table structures using `ALTER TABLE`. |
| `demo_update_and_alter_table.sql` | Examples of updating data and modifying table structures. |
| `demo_drop_truncate_delete.sql` | Practical comparison of `DROP`, `TRUNCATE`, and `DELETE`. |

### Data Manipulation

| File | Description |
|---|---|
| `demo_insert_select_into.sql` | Examples of `INSERT INTO`, `SELECT INTO`, and copying data between tables. |

### Backup & Recovery

| File | Description |
|---|---|
| `demo_sql_backup_commands.sql` | Full, Differential, and Transaction Log Backup examples. |
| `demo_tail_log_backup.sql` | Tail-Log Backup scenarios for disaster recovery. |
| `demo_rebuild_log_file.sql` | An emergency log-file recovery scenario. |

The backup examples cover options and concepts such as:

- `INIT`
- `CHECKSUM`
- `COMPRESSION`
- `STOP_ON_ERROR`
- `NO_TRUNCATE`
- `NORECOVERY`
- `CONTINUE_AFTER_ERROR`
- `EMERGENCY` mode
- `MULTI_USER` mode

**Important:** Recovery and log-file rebuild scripts are intended for controlled learning and emergency-scenario demonstrations. They should not be executed against production databases without understanding their effects and having verified backups.

### System Functions & Variables

| File | Description |
|---|---|
| `demo_system_functions_and_variables.sql` | Examples of SQL Server system functions, global variables, and error-handling functions. |

Examples include:

- `GETDATE()`
- `SUSER_SNAME()`
- `APP_NAME()`
- `HOST_NAME()`
- `@@TRANCOUNT`
- `@@ERROR`
- `@@SPID`
- `@@IDENTITY`
- `SCOPE_IDENTITY()`
- `ERROR_NUMBER()`
- `ERROR_MESSAGE()`
- `ERROR_LINE()`
- `ERROR_PROCEDURE()`

### Advanced Query Examples

| File | Description |
|---|---|
| `demo_subquery_operators_all_any_exists_in.sql` | Practical examples of `EXISTS`, `ANY`, `ALL`, `IN`, and subqueries. |
| `demo_aggregation_and_groupby_reports.sql` | Aggregate reports using `GROUP BY` and aggregate functions. |
| `demo_custom_orderby_case.sql` | Conditional sorting with `CASE` expressions. |
| `demo_dynamic_sql_sp_executesql.sql` | Examples of Dynamic SQL and `sp_executesql`. |
| `demo_cursor_grouped_sales_analysis.sql` | Grouped sales analysis using cursors. |
| `demo_ntile_orders_partition.sql` | Dividing ordered records into groups using `NTILE`. |
| `demo_window_functions_reports.sql` | Window functions, ranking, and analytical calculations. |
| `demo_window_View_reports.sql` | Reporting examples using Views and Window Functions. |

### Reporting & Analytics

| File | Description |
|---|---|
| `report_employee_orders_freight_by_year.sql` | Employee orders and freight analysis by year. |
| `report_employee_order_count_pivot.sql` | Employee order-count report using `PIVOT`. |
| `report_lowest_order_sales_comparison.sql` | Order sales comparison using analytical techniques. |
| `report_max_price_product_per_category.sql` | Finding the highest-priced product in each category. |
| `report_products_price_range.sql` | Product classification based on price ranges. |
| `report_products_summary_by_category_supplier.sql` | Product summaries grouped by category and supplier. |
| `report_top5_active_products_sales.sql` | Top five active products based on sales performance. |

---

## User-Defined Functions

The repository includes Scalar Functions and Table-Valued Functions.

### Scalar Functions

Located in:

`Sql_Server_CheatSheets/Functions/Scalar_Functions/`

| File | Description |
|---|---|
| `fn_CapitalizeFirstLetter.sql` | Capitalizes the first letter of a string. |
| `fn_GetOrderTotal.sql` | Calculates an order total. |
| `fn_product_profit_function.sql` | Calculates product profit. |
| `fn_ProperCase.sql` | Converts text into Proper Case. |

### Table-Valued Functions

Located in:

`Sql_Server_CheatSheets/Functions/Table_Valued_Functions/`

| File | Description |
|---|---|
| `fn_customer_orders_by_country_function.sql` | Returns customer orders grouped or filtered by country. |
| `fn_customer_orders_profit_function.sql` | Returns customer order and profit information. |
| `fn_customer_product_purchase_summary.sql` | Returns customer product-purchase summaries. |
| `fn_employee_sales_summary_function.sql` | Returns employee sales summaries. |

---

## Stored Procedures

The repository includes stored procedures for customer and employee operations, invoice retrieval, and data management.

Located in:

`Sql_Server_CheatSheets/SP/`

| File | Description |
|---|---|
| `usp_InsertCustomer.sql` | Inserts customer records. |
| `usp_UpdateCustomer.sql` | Updates customer records. |
| `usp_DeleteCustomer.sql` | Deletes customer records. |
| `usp_ProcessCustomerOperation.sql` | Processes customer-related operations. |
| `usp_InsertEmployee.sql` | Inserts employee records. |
| `usp_UpdateEmployee.sql` | Updates employee records. |
| `usp_DeleteEmployee.sql` | Deletes employee records. |
| `usp_ProcessEmployeeOperation.sql` | Processes employee-related operations. |
| `usp_GetInvoice.sql` | Retrieves invoice information. |

### Stored Procedure Tests

Located in:

`Sql_Server_CheatSheets/SP/Test/`

- `Test_usp_GetInvoice.sql`
- `Test_usp_ManageCustomers.sql`
- `Test_usp_ManageEmployee.sql`

These scripts contain examples for testing the stored procedures.

---

## Screenshots & Visual Examples

The `Pictures` directory contains visual references, query outputs, and report examples.

### SQL Server Learning Resources

![SQL Server Checklist](Sql_Server_CheatSheets/Pictures/Checklist_Sql_Server.jpg)

![SQL Joins Visualization](Sql_Server_CheatSheets/Pictures/Sql_Joins_Visulization.jpg)

### Query & Report Examples

![Aggregation and GROUP BY Reports](Sql_Server_CheatSheets/Pictures/demo_aggregation_and_groupby_reports_Example_1.png)

![Window Functions Reports](Sql_Server_CheatSheets/Pictures/demo_window_functions_reports_Example_1.png)

![Employee Orders and Freight Report](Sql_Server_CheatSheets/Pictures/report_employee_orders_freight_by_year.png)

![Products Summary Report](Sql_Server_CheatSheets/Pictures/report_products_summary_by_category_supplier.png)

---

## Getting Started

### Requirements

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Northwind sample database for examples that use it

### Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/mahdi7800/Sql_Server_CheatSheets.git
   ```

2. Open the required `.sql` script in SQL Server Management Studio.

3. Make sure the required database exists before running the script.

4. Review the script and adjust database names, file paths, or other environment-specific settings when necessary.

5. Execute the script in a suitable test environment.

### Northwind Database

The repository includes a script under the `Scripts` directory for setting up the Northwind sample database:

`Scripts/InstNwnd (1).sql`

Use it only after reviewing the script and confirming that it is compatible with your SQL Server environment.

---

## Skills Demonstrated

This repository demonstrates practical work with:

- Microsoft SQL Server
- T-SQL Development
- Relational Database Design
- Database Schema Management
- SQL Server Administration
- Backup & Recovery
- Disaster Recovery Concepts
- Stored Procedures
- User-Defined Functions
- Dynamic SQL
- Cursors
- Subqueries
- Window Functions
- Aggregate Queries
- Reporting & Analytics
- PIVOT
- Views

---

## Target Audience

This repository may be useful for:

- SQL Server Developers
- Database Administrators (DBAs)
- Backend Developers
- Database Engineers
- Computer Science Students
- SQL Server Learners

---

## Important Notes

- These scripts are primarily intended for educational and demonstration purposes.
- Always review scripts before executing them.
- Test scripts in a development or isolated environment before using them in production.
- Backup and recovery scripts may have significant effects on database availability and data integrity.
- Update database names, file paths, and other environment-specific values where required.
- Some examples depend on the Northwind sample database.

---

## Support This Project

If you find this repository useful, you can support its continued maintenance and development through a voluntary donation.

Your support is appreciated and helps keep these learning resources freely available.

[![Donate](https://img.shields.io/badge/Donate-Support_this_project-orange?logo=buymeacoffee&logoColor=white)](https://daramet.com/d_mahdi47?webintent&donate=600000&message=thanks)

**Donations are completely voluntary.** All repository contents remain freely accessible.

---

## License

This project is released under the **MIT License**.

You are permitted to:

- Use the code for personal or commercial purposes.
- Study and modify the source code.
- Copy and redistribute the project.
- Include the code in other projects.

The original copyright notice and MIT License must be included in copies or substantial portions of the software.

See the [LICENSE](LICENSE) file for the full license text.

---

## Author

**Mahdi Davoudi**

[GitHub Profile](https://github.com/mahdi7800)

[SQL Server Cheat Sheets Repository](https://github.com/mahdi7800/Sql_Server_CheatSheets)

---

## Technologies

- Microsoft SQL Server
- T-SQL
- SQL Server Management Studio (SSMS)

---

# 🇮🇷 راهنمای فارسی

## معرفی پروژه

مخزن **SQL Server Cheat Sheets** مجموعه‌ای از اسکریپت‌ها، مثال‌های کاربردی و سناریوهای عملی مربوط به Microsoft SQL Server و زبان T-SQL است.

این مجموعه در سال **۲۰۱۹** و پس از شرکت در کلاس‌های SQL Server مهندس **پرویز آقاصادقی** گردآوری و تکمیل شده است.

هدف این پروژه، جمع‌آوری و سازمان‌دهی مثال‌های کاربردی SQL Server در موضوعاتی مانند طراحی پایگاه داده، مدیریت جداول، گزارش‌گیری، توابع، Stored Procedureها، مدیریت و بازیابی اطلاعات و تکنیک‌های پیشرفته T-SQL است.

بخش زیادی از مثال‌های عملی این مخزن با پایگاه داده نمونه **Northwind** تهیه شده‌اند.

این مخزن با هدف آموزش، یادگیری و به‌اشتراک‌گذاری آزاد منابع آموزشی منتشر شده است.

## سرفصل‌های اصلی

### طراحی پایگاه داده و مدیریت Schema

- طراحی پایگاه داده ERP
- ایجاد و مدیریت Schema
- طراحی ساختار جداول
- سازمان‌دهی اشیای پایگاه داده
- مفاهیم پایگاه داده رابطه‌ای

### دستورات DDL

- `CREATE`
- `ALTER TABLE`
- افزودن و حذف ستون‌ها
- تغییر ساختار جداول
- `DROP`
- `TRUNCATE`
- `DELETE`

### دستورات DML

- `INSERT INTO`
- `SELECT INTO`
- `UPDATE`
- کپی و انتقال اطلاعات
- کار با جداول موجود

### مدیریت SQL Server

- توابع سیستمی
- متغیرهای سیستمی
- توابع مدیریت خطا
- عملیات Backup و Recovery
- مدیریت Transaction Log

### پشتیبان‌گیری و بازیابی اطلاعات

- Full Backup
- Differential Backup
- Transaction Log Backup
- Tail-Log Backup
- بازیابی فایل‌های Log
- سناریوهای بازیابی در شرایط بحرانی

### گزارش‌گیری و تحلیل داده

- توابع تجمیعی
- `GROUP BY`
- `GROUPING SETS`
- `PIVOT`
- Window Functions
- Ranking Functions
- تحلیل فروش و محصولات
- گزارش‌گیری سفارش‌ها و عملکرد کارکنان

### مباحث پیشرفته T-SQL

- Subquery
- `EXISTS`
- `ANY`
- `ALL`
- `IN`
- عبارت‌های `CASE`
- View
- Window Functions
- Dynamic SQL
- `sp_executesql`
- Cursor
- `NTILE`

---

## ساختار فایل‌ها و توضیحات اسکریپت‌ها

### طراحی پایگاه داده و مدیریت Schema

| فایل | توضیحات |
|---|---|
| `demo_erp_database_design.sql` | نمونه طراحی پایگاه داده ERP و سازمان‌دهی اشیای پایگاه داده |
| `demo_schema_management_examples.sql` | مثال‌های ایجاد و مدیریت Schema در SQL Server |

### مدیریت ساختار جداول و دستورات DDL

| فایل | توضیحات |
|---|---|
| `demo_table_alter_operations.sql` | تغییر ساختار جداول با استفاده از `ALTER TABLE` |
| `demo_update_and_alter_table.sql` | بروزرسانی داده‌ها و تغییر ساختار جداول |
| `demo_drop_truncate_delete.sql` | بررسی و مقایسه دستورات `DROP`، `TRUNCATE` و `DELETE` |

### مدیریت و انتقال داده‌ها

| فایل | توضیحات |
|---|---|
| `demo_insert_select_into.sql` | مثال‌های `INSERT INTO`، `SELECT INTO` و کپی اطلاعات بین جداول |

### Backup و Recovery

| فایل | توضیحات |
|---|---|
| `demo_sql_backup_commands.sql` | مثال‌های Full، Differential و Transaction Log Backup |
| `demo_tail_log_backup.sql` | سناریوهای Tail-Log Backup برای بازیابی اطلاعات |
| `demo_rebuild_log_file.sql` | سناریوی اضطراری بازیابی فایل Log |

در اسکریپت‌های Backup و Recovery با گزینه‌ها و مفاهیمی مانند موارد زیر آشنا می‌شوید:

- `INIT`
- `CHECKSUM`
- `COMPRESSION`
- `STOP_ON_ERROR`
- `NO_TRUNCATE`
- `NORECOVERY`
- `CONTINUE_AFTER_ERROR`
- حالت `EMERGENCY`
- حالت `MULTI_USER`

**نکته مهم:** اسکریپت‌های بازیابی و بازسازی فایل Log برای آموزش و بررسی سناریوهای اضطراری هستند. اجرای آن‌ها روی پایگاه داده عملیاتی بدون شناخت کامل اثرات و داشتن نسخه پشتیبان معتبر توصیه نمی‌شود.

### توابع و متغیرهای سیستمی

| فایل | توضیحات |
|---|---|
| `demo_system_functions_and_variables.sql` | مثال‌هایی از توابع سیستمی، متغیرهای سیستمی و توابع مدیریت خطا |

برخی از موارد بررسی‌شده:

- `GETDATE()`
- `SUSER_SNAME()`
- `APP_NAME()`
- `HOST_NAME()`
- `@@TRANCOUNT`
- `@@ERROR`
- `@@SPID`
- `@@IDENTITY`
- `SCOPE_IDENTITY()`
- `ERROR_NUMBER()`
- `ERROR_MESSAGE()`
- `ERROR_LINE()`
- `ERROR_PROCEDURE()`

### مثال‌های پیشرفته SQL

| فایل | توضیحات |
|---|---|
| `demo_subquery_operators_all_any_exists_in.sql` | مثال‌های Subquery و عملگرهای `EXISTS`، `ANY`، `ALL` و `IN` |
| `demo_aggregation_and_groupby_reports.sql` | گزارش‌های تجمیعی با استفاده از `GROUP BY` و توابع Aggregate |
| `demo_custom_orderby_case.sql` | مرتب‌سازی شرطی با استفاده از `CASE` |
| `demo_dynamic_sql_sp_executesql.sql` | مثال‌های Dynamic SQL و `sp_executesql` |
| `demo_cursor_grouped_sales_analysis.sql` | تحلیل فروش گروه‌بندی‌شده با استفاده از Cursor |
| `demo_ntile_orders_partition.sql` | تقسیم رکوردهای مرتب‌شده به گروه‌ها با استفاده از `NTILE` |
| `demo_window_functions_reports.sql` | مثال‌های Window Functions و محاسبات تحلیلی |
| `demo_window_View_reports.sql` | گزارش‌گیری با استفاده از View و Window Functions |

### گزارش‌گیری و تحلیل داده

| فایل | توضیحات |
|---|---|
| `report_employee_orders_freight_by_year.sql` | گزارش سفارش‌های کارکنان و هزینه حمل بر اساس سال |
| `report_employee_order_count_pivot.sql` | گزارش تعداد سفارش‌های کارکنان با استفاده از `PIVOT` |
| `report_lowest_order_sales_comparison.sql` | مقایسه فروش سفارش‌ها با استفاده از تکنیک‌های تحلیلی |
| `report_max_price_product_per_category.sql` | نمایش گران‌ترین محصول در هر دسته‌بندی |
| `report_products_price_range.sql` | دسته‌بندی محصولات بر اساس بازه قیمتی |
| `report_products_summary_by_category_supplier.sql` | گزارش محصولات بر اساس دسته‌بندی و تأمین‌کننده |
| `report_top5_active_products_sales.sql` | نمایش پنج محصول فعال بر اساس عملکرد فروش |

---

## توابع تعریف‌شده توسط کاربر (User-Defined Functions)

این مخزن شامل دو دسته تابع Scalar و Table-Valued است.

### Scalar Functions

مسیر:

`Sql_Server_CheatSheets/Functions/Scalar_Functions/`

| فایل | توضیحات |
|---|---|
| `fn_CapitalizeFirstLetter.sql` | بزرگ کردن حرف اول رشته |
| `fn_GetOrderTotal.sql` | محاسبه مبلغ کل سفارش |
| `fn_product_profit_function.sql` | محاسبه سود محصول |
| `fn_ProperCase.sql` | تبدیل متن به قالب Proper Case |

### Table-Valued Functions

مسیر:

`Sql_Server_CheatSheets/Functions/Table_Valued_Functions/`

| فایل | توضیحات |
|---|---|
| `fn_customer_orders_by_country_function.sql` | دریافت اطلاعات سفارش مشتریان بر اساس کشور |
| `fn_customer_orders_profit_function.sql` | دریافت اطلاعات سفارش‌ها و سود مشتریان |
| `fn_customer_product_purchase_summary.sql` | خلاصه خرید محصولات توسط مشتریان |
| `fn_employee_sales_summary_function.sql` | خلاصه فروش کارکنان |

---

## Stored Procedures

در این مخزن تعدادی Stored Procedure برای مدیریت اطلاعات مشتریان و کارکنان، دریافت اطلاعات فاکتور و انجام عملیات مرتبط قرار گرفته است.

مسیر:

`Sql_Server_CheatSheets/SP/`

| فایل | توضیحات |
|---|---|
| `usp_InsertCustomer.sql` | درج اطلاعات مشتری |
| `usp_UpdateCustomer.sql` | بروزرسانی اطلاعات مشتری |
| `usp_DeleteCustomer.sql` | حذف اطلاعات مشتری |
| `usp_ProcessCustomerOperation.sql` | پردازش عملیات مربوط به مشتریان |
| `usp_InsertEmployee.sql` | درج اطلاعات کارمند |
| `usp_UpdateEmployee.sql` | بروزرسانی اطلاعات کارمند |
| `usp_DeleteEmployee.sql` | حذف اطلاعات کارمند |
| `usp_ProcessEmployeeOperation.sql` | پردازش عملیات مربوط به کارکنان |
| `usp_GetInvoice.sql` | دریافت اطلاعات فاکتور |

### فایل‌های تست Stored Procedure

مسیر:

`Sql_Server_CheatSheets/SP/Test/`

- `Test_usp_GetInvoice.sql`
- `Test_usp_ManageCustomers.sql`
- `Test_usp_ManageEmployee.sql`

این فایل‌ها شامل نمونه‌هایی برای تست Stored Procedureها هستند.

---

## تصاویر و نمونه خروجی‌ها

پوشه `Pictures` شامل تصاویر آموزشی، خروجی کوئری‌ها و نمونه گزارش‌های تهیه‌شده در پروژه است.

### منابع آموزشی SQL Server

![چک‌لیست SQL Server](Sql_Server_CheatSheets/Pictures/Checklist_Sql_Server.jpg)

![نمایش تصویری SQL Joins](Sql_Server_CheatSheets/Pictures/Sql_Joins_Visulization.jpg)

### نمونه گزارش‌ها و خروجی کوئری‌ها

![گزارش Aggregation و GROUP BY](Sql_Server_CheatSheets/Pictures/demo_aggregation_and_groupby_reports_Example_1.png)

![گزارش Window Functions](Sql_Server_CheatSheets/Pictures/demo_window_functions_reports_Example_1.png)

![گزارش سفارش‌ها و هزینه حمل کارکنان](Sql_Server_CheatSheets/Pictures/report_employee_orders_freight_by_year.png)

![خلاصه محصولات بر اساس دسته‌بندی و تأمین‌کننده](Sql_Server_CheatSheets/Pictures/report_products_summary_by_category_supplier.png)

---

## راه‌اندازی و استفاده

### پیش‌نیازها

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- پایگاه داده نمونه Northwind برای مثال‌هایی که به آن وابسته هستند

### دریافت مخزن

ابتدا مخزن را Clone کنید:

```bash
git clone https://github.com/mahdi7800/Sql_Server_CheatSheets.git
```

سپس:

1. فایل SQL موردنظر را در SQL Server Management Studio باز کنید.
2. از وجود پایگاه داده موردنیاز اطمینان حاصل کنید.
3. در صورت نیاز، نام پایگاه داده و مسیر فایل‌ها را متناسب با محیط خود تغییر دهید.
4. قبل از اجرا، دستورات اسکریپت را بررسی کنید.
5. اسکریپت را ابتدا در محیط آزمایشی اجرا کنید.

### پایگاه داده Northwind

اسکریپت نصب پایگاه داده نمونه Northwind در مسیر زیر قرار دارد:

`Scripts/InstNwnd (1).sql`

پیش از اجرا، محتوای اسکریپت و سازگاری آن با نسخه SQL Server خود را بررسی کنید.

---

## مهارت‌های پوشش داده‌شده

این مخزن نمونه‌هایی از کار با موضوعات زیر را در بر می‌گیرد:

- Microsoft SQL Server
- توسعه با T-SQL
- طراحی پایگاه داده رابطه‌ای
- مدیریت Schema
- مدیریت SQL Server
- Backup و Recovery
- مفاهیم Disaster Recovery
- Stored Procedures
- User-Defined Functions
- Dynamic SQL
- Cursor
- Subquery
- Window Functions
- Aggregate Queries
- گزارش‌گیری و تحلیل داده
- PIVOT
- View

---

## مخاطبان پروژه

این مجموعه می‌تواند برای افراد زیر مفید باشد:

- برنامه‌نویسان SQL Server
- مدیران پایگاه داده (DBA)
- برنامه‌نویسان Backend
- مهندسان پایگاه داده
- دانشجویان علوم کامپیوتر
- علاقه‌مندان به یادگیری SQL Server

---

## نکات مهم

- اسکریپت‌ها عمدتاً با هدف آموزش و نمایش مثال‌های عملی تهیه شده‌اند.
- قبل از اجرای هر اسکریپت، محتوای آن را بررسی کنید.
- اسکریپت‌ها را قبل از استفاده در محیط Production در محیط توسعه یا آزمایشی اجرا کنید.
- اسکریپت‌های Backup و Recovery ممکن است روی دسترس‌پذیری و صحت اطلاعات پایگاه داده تأثیر جدی بگذارند.
- در صورت نیاز، نام پایگاه داده، مسیر فایل‌ها و مقادیر وابسته به محیط خود را تغییر دهید.
- برخی مثال‌ها به پایگاه داده نمونه Northwind وابسته هستند.

---

## حمایت از پروژه

اگر این مجموعه برای یادگیری یا کار با SQL Server برایتان مفید بوده است، می‌توانید با پرداخت دونیت از نگهداری و توسعه آن حمایت کنید.

حمایت شما به حفظ و به‌روزرسانی این منابع آموزشی کمک می‌کند.

[![حمایت مالی](https://img.shields.io/badge/Donate-Support_this_project-orange?logo=buymeacoffee&logoColor=white)](https://daramet.com/d_mahdi47?webintent&donate=600000&message=thanks)

**پرداخت دونیت کاملاً اختیاری است** و دسترسی به تمام محتوای مخزن همچنان رایگان خواهد بود.

---

## مجوز استفاده (License)

این پروژه تحت مجوز **MIT License** منتشر شده است.

با رعایت شرایط مجوز MIT، شما مجاز هستید:

- از کدها برای اهداف شخصی و تجاری استفاده کنید.
- کدها را مطالعه و تغییر دهید.
- پروژه را کپی و بازنشر کنید.
- از کدها در پروژه‌های دیگر استفاده کنید.
-استفاده، مطالعه، توسعه و اشتراک‌گذاری آن آزاد است.


در نسخه‌های کپی‌شده یا بخش‌های قابل‌توجهی از نرم‌افزار، باید اطلاعیه حق نشر و متن مجوز MIT حفظ شود.

برای مشاهده متن کامل مجوز، فایل [LICENSE](LICENSE) را مطالعه کنید.

---

## توسعه‌دهنده

**Mahdi Davoudi**

[GitHub Profile](https://github.com/mahdi7800)

[SQL Server Cheat Sheets Repository](https://github.com/mahdi7800/Sql_Server_CheatSheets)

---

## فناوری‌های استفاده‌شده

- Microsoft SQL Server
- T-SQL
- SQL Server Management Studio (SSMS)
