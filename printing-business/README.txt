TINTECH PRINTING SERVICES — BUSINESS MANAGER 2.0
Offline XAMPP / PHP / MySQL

INSTALL OR UPDATE
1. Extract the folder "printing-business" into C:\xampp\htdocs\
2. Open XAMPP Control Panel. Start Apache and MySQL.
3. Visit http://localhost/printing-business/setup.php
   - The setup page creates missing tables and adds the 2.0 database columns.
   - Existing business records are preserved during an update.
4. Open http://localhost/printing-business/
5. First installation login: admin / admin123
6. Change the default admin password from Settings.
7. After setup/update, delete or rename setup.php.

FEATURES IN 2.0
- Dashboard sales overview graph (last 7 days; excludes voided sales)
- POS: saved products/services, custom item name/description/price, quantities, discounts, cash/GCash/Maya/bank transfer
- Tarpaulin and Sticker square-foot pricing: width in feet × height in feet × price per sqft
- Printable payment receipt after checkout and reprint from Sales History
- Sales History with administrator-only Void/Cancel; voiding restores tracked product stock
- Job Order Tracker with admin-only edit/void; down payments and final payments are recorded in Sales History
- Attendance time-in/time-out, elapsed hours and salary calculation using each staff account's hourly rate
- Administrator-only cashier account registration
- Administrator-only system reset requiring current admin password and the exact word RESET
- Expenses, customers, marketing planner, summary/monthly reports and CSV exports

ROLES
- Administrator: full access, cashier registration, voids, job edits, system reset and settings.
- Cashier: POS, sales/receipts, jobs, attendance and day-to-day records; cannot access admin-only actions.
- Register cashier accounts from Settings. Set each cashier's hourly salary rate there.

IMPORTANT NOTES
- This is a local business-management and payment-recording tool. It is NOT a BIR-accredited POS and does not issue BIR-authorized receipts or tax invoices.
- Use "Payment Receipt" for internal acknowledgment only, and comply with current BIR registration/invoicing requirements.
- Square-foot measurements are entered in feet. Example: 4 ft × 6 ft = 24 sqft.
- System reset permanently deletes sales, products, jobs, customers, expenses, attendance and marketing records. It keeps user accounts and business settings. Export/backup before using it.
- Database defaults are for a standard local XAMPP install: MySQL host 127.0.0.1, database printing_business, user root, blank password. Adjust config.php if your MySQL credentials differ.


VERSION 2.1.0 UPDATE NOTES
- Added a persistent Light / Dark appearance setting under Settings > Business Settings.
- Improved the Current Sale remove (X) control: larger, red, and accessible.
- Clarified Tarpaulin / Sticker square-foot pricing. Select Square foot (sq ft), then enter width and height in feet when adding the item to Current Sale.
- Added per-staff total hours and total salary summary to Staff Attendance.
- Retained the existing Sales History Void / Cancel action (administrator only).
- Retained the existing Reset Business Data action, protected by administrator password and the required RESET confirmation word.
- Retained the existing cashier account registration and account list in Settings.

UPDATE / INSTALL
1. Back up your MySQL database before updating.
2. Extract this folder into your XAMPP htdocs directory, replacing the old printing-business files.
3. Open http://localhost/printing-business/setup.php to apply database migrations.
4. Sign in and configure the appearance and business settings.
5. For safety, change the default admin password if it has not already been changed, then remove or rename setup.php.


VERSION 2.2.0 UPDATE NOTES
- Added visible Light / Dark Theme selector in Settings.
- Current Sale remove button is sized consistently and styled red.
- Sales History supports administrator Void / Cancel with stock restoration.
- Tarpaulin and Sticker can use Square Foot pricing; Current Sale asks for width and height in feet and calculates area x rate.
- Attendance records Time In / Time Out, worked hours, hourly rate and calculated salary with payroll totals.
- Settings includes admin-password-protected business data reset and cashier account registration.

IMPORTANT: Back up the database before installing. Run setup.php once after replacing the project files, then remove or rename setup.php and change the default admin password if still in use.


VERSION 2.3.0 UPDATE NOTES
- Dashboard statistic cards are clickable links to their relevant pages; Active Job Orders opens Job Orders.
- POS supports per-line quantity editing, fixed-amount or percentage discounts, and customer type Walk-in / Online plus saved customer selection.
- Sales History displays item names and descriptions for each receipt.
- Attendance supports separate morning, afternoon and overtime in/out times; calculates total hours and regular/overtime salary separately.
- Administrator can customize each staff member's regular and overtime hourly rates from Attendance.
- Business Settings supports uploading a business logo shown in the sidebar.

UPDATE STEPS
1. Back up the printing_business database and existing project folder.
2. Replace the printing-business folder in C:\xampp\htdocs with this version.
3. Start Apache and MySQL, then visit http://localhost/printing-business/setup.php once.
4. Confirm the migration completion page, then open the POS.
5. Existing records are preserved; the new shift fields and logo path are added as nullable/defaulted columns.
6. Uploaded logo files are stored in printing-business/uploads/.

VERSION 2.3.1 UPDATE NOTES
- Current Sale has a consistent red remove (X) button and editable per-item quantity.
- Percentage discounts recalculate the discount amount and sale total automatically as the percentage is entered; the discount amount is displayed separately.
- Job Orders now accept partial payments. Each payment reduces the outstanding balance; the job is fully paid only when the balance reaches zero. Payments are recorded in Sales History.
- Attendance now has separate SET forms for Morning, Afternoon and Overtime shift presets per selected staff member. Selecting a staff member loads their saved shift times; attendance records for the selected date are loaded for editing and can be saved again.
- Database setup migration ensures the sales.customer_type field exists (fixes the earlier Unknown column customer_type error) and creates the staff shift preset table without deleting existing sales or attendance records.

VERSION 2.3.1 UPDATE STEPS
1. Back up the printing_business database and current printing-business folder.
2. Replace the printing-business folder in C:\\xampp\\htdocs with this version.
3. Start Apache and MySQL, then visit http://localhost/printing-business/setup.php once to apply migrations.
4. Confirm the setup completion page, then open the system and test POS, Job Orders and Attendance.
5. After the update, remove or rename setup.php for security.


VERSION 2.4.0 UPDATE NOTES
- Current Sale keeps the red remove X control and displays an editable quantity field for every cart line.
- Sales History, Job Orders, Products & Services, and Expenses now have keyword search and clear-search controls.
- Administrator-only inline edit controls are provided for sale payment/customer metadata, product/service details, and expense details; Job Orders retain administrator item editing.
- Settings supports employee registration as Staff or Cashier, regular hourly salary, overtime rate, and standard daily working hours.
- Attendance records show a color legend and status indicator: green On time, orange Late, red Absent.

UPDATE STEPS
1. Back up the existing database and project folder.
2. Replace the printing-business folder in C:\xampp\htdocs.
3. Start Apache and MySQL and run http://localhost/printing-business/setup.php once.
4. Verify settings and employee rates. Existing records are preserved; the migration adds standard_work_hours if missing.
5. Delete or rename setup.php after a successful update.


VERSION 2.5.0 UPDATE (2026-11-28)
- Current Sale: quantity is visible and editable for each cart line; red remove (X) button retained.
- Attendance: administrator can void attendance records; voided records are excluded from payroll totals. Absent attendance is listed separately and records zero work hours/pay.
- Expenses: administrators can record Staff Advance payments using a dropdown populated from registered staff/cashier accounts; staff name is shown in Expense History.
- Run setup.php once after replacing the application to apply attendance void and expense staff-link migrations. Back up the database first.

VERSION 2.5.1 HOTFIX (2026-11-28)
- Fixed square-foot products (Tarpaulin / Sticker): entering a 4 ft × 6 ft size now sets item quantity to 1 by default, while the 24 sqft area is used only for price calculation.
- Quantity remains editable to represent the number of physical tarpaulins/stickers. Line total = width × height × price per sqft × item quantity.
- Sale records store the per-piece calculated price and the physical item quantity, so sales history and stock deduction no longer mistake square feet for item count.
- No database migration is required. Replace the application files and clear the browser cache/reload the POS page.


VERSION 2.6.0 UPDATE NOTES
- Receipt print layouts support 58mm and 80mm thermal printers and A4 paper. Choose the format in Settings > Receipt Paper Format. Match the browser/printer dialog paper size to the selected format.
- Staff advances are linked to registered staff and automatically shown as deductions in Staff Payroll Totals: Earned Salary minus Staff Advances equals Net Pay.
- Added Ocean Blue, Emerald Green, Modern Rose, and Midnight Purple themes, alongside Light and Dark.

UPDATE STEPS
1. Back up the existing project folder and MySQL database.
2. Replace the printing-business folder in C:\xampp\htdocs.
3. Start Apache and MySQL; run http://localhost/printing-business/setup.php once.
4. In Settings, choose your receipt paper format and preferred theme.
5. Test printing with the matching paper size selected in the browser/printer dialog.
6. Confirm staff advances appear as payroll deductions. Rename or delete setup.php after migration.

VERSION 2.7.0 UPDATE
- Receipt totals are aligned to the right; 80mm thermal receipt print layout uses an 80mm page profile with compact item columns.
- Added Quotation module with client name, address, purchase order number, project type, quotation amount, bank type/name/account, validity, and custom message. Saved quotations can be viewed and printed.
- Summary Reports now support printable Daily, Monthly, Yearly, and custom date-range reports.
- Run setup.php once after replacing the application files to create the quotations table. Existing business tables and records are preserved.


VERSION 2.8.1 UPDATE
- Quotation print page: administrators can enter a Prepared by name and press SET. The name is saved on the quotation and appears on its printed copy.
- Customers: administrators can edit/update customer details and delete customer accounts. Deleting a customer keeps historical sales and job orders; database foreign keys clear the customer link rather than deleting those records.
- Database migration adds quotations.prepared_by automatically when setup.php is run.


VERSION 2.9.0 UPDATE NOTES
- POS service category filter: PAPER, PICTURE, TARPAULIN, STICKER, OTHER. Product categories are filtered from the category field in Products & Services.
- POS percentage discount is calculated against the subtotal and reflected in the total.
- Quotations support fixed-amount or percentage discounts; printed quotation shows subtotal, discount and final total.
- Admin can approve/disapprove quotations. Approving creates a Job Order using the approved quotation total and item summary. Do not approve the same quotation twice.
- Public online order form: index.php?page=order. Admin Online Orders page provides a shareable link and status management.
- Public order tracking: index.php?page=track (enter online tracking code or Job Order number).
IMPORTANT ONLINE HOSTING NOTE: For clients outside your local shop network to open the order link, install this application on a publicly accessible web host/domain with HTTPS and a configured MySQL database. A localhost URL works only on the computer itself; a LAN IP only works on the same network.


VERSION 3.0.0 UPDATE
- Added itemized Job Order print page. Jobs created from quotations retain each quotation item as separate job-order lines. New manual and online-converted jobs also receive item lines. Existing jobs are migrated into a single summarized line when no item details were stored.
- Added Billing Statements page for unpaid and partially paid Job Orders, with printable Statement of Account and itemized charges.
- Formalized quotation print layout and removed the word 'percentage' from the printed discount line.
- Refreshed navigation, forms, cards, tables, buttons, and print document styling for a cleaner, responsive interface.

UPDATE INSTRUCTIONS
1. Back up the printing_business MySQL database and existing printing-business folder.
2. Replace the printing-business folder in C:\xampp\htdocs with this package.
3. Start Apache and MySQL, then open http://localhost/printing-business/setup.php once to create the job_order_items table and migrate existing job orders.
4. Sign in and use Job Orders > Print Itemized, or Billing Statements > Print Statement.
5. After confirming setup, rename or remove setup.php.

Existing job orders without saved line-item detail are migrated as one summarized line using their existing title, description, quantity, and total. Historical item breakdowns cannot be reconstructed if they were never stored.


PRINT LAYOUT UPDATE — v3.2.0
- Billing Statement: fixed oversized logo, centered business header, separate statement number/date, aligned customer details, item table and totals.
- Quotation: standardized A4 header spacing and centered business information while retaining optional logo visibility from Settings.
- Print mode: A4 portrait page with consistent margins; hides navigation, buttons and other screen-only controls.
- Stylesheet URL includes a version query to prevent stale browser CSS after deployment.

UPDATE NOTES
1. Back up your current project folder and database.
2. Replace the printing-business folder with this package.
3. No database migration is required.
4. Refresh the website with Ctrl+F5. If hosted, clear any hosting/CDN cache if the old CSS remains.
