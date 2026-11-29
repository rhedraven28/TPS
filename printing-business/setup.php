<?php
require __DIR__.'/config.php';
$host = new PDO('mysql:host='.DB_HOST.';charset=utf8mb4', DB_USER, DB_PASS, [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION]);
$host->exec("CREATE DATABASE IF NOT EXISTS `".DB_NAME."` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci");
$pdo = db();

$tables = [
"CREATE TABLE IF NOT EXISTS users(id INT AUTO_INCREMENT PRIMARY KEY, username VARCHAR(60) UNIQUE NOT NULL, password VARCHAR(255) NOT NULL, full_name VARCHAR(120) NOT NULL, role ENUM('admin','cashier') DEFAULT 'cashier', hourly_rate DECIMAL(12,2) NOT NULL DEFAULT 0, overtime_rate DECIMAL(12,2) NOT NULL DEFAULT 0, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)",
"CREATE TABLE IF NOT EXISTS settings(id INT PRIMARY KEY DEFAULT 1,business_name VARCHAR(150) NOT NULL DEFAULT 'TINTECH PRINTING SERVICES',address VARCHAR(255) DEFAULT '',phone VARCHAR(80) DEFAULT '',email VARCHAR(120) DEFAULT '',currency VARCHAR(10) DEFAULT 'PHP',low_stock INT DEFAULT 5,theme VARCHAR(30) NOT NULL DEFAULT 'light',receipt_format VARCHAR(10) NOT NULL DEFAULT '80mm',logo_path VARCHAR(255) NULL,standard_work_hours DECIMAL(4,2) NOT NULL DEFAULT 8)",
"CREATE TABLE IF NOT EXISTS customers(id INT AUTO_INCREMENT PRIMARY KEY,name VARCHAR(150) NOT NULL,phone VARCHAR(80),email VARCHAR(120),address TEXT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)",
"CREATE TABLE IF NOT EXISTS products(id INT AUTO_INCREMENT PRIMARY KEY,category VARCHAR(80) NOT NULL,name VARCHAR(150) NOT NULL,unit VARCHAR(30) DEFAULT 'pcs',price DECIMAL(12,2) NOT NULL DEFAULT 0,cost DECIMAL(12,2) NOT NULL DEFAULT 0,stock DECIMAL(12,2) NOT NULL DEFAULT 0,low_stock INT DEFAULT 5,pricing_mode ENUM('fixed','sqft') NOT NULL DEFAULT 'fixed',active TINYINT DEFAULT 1,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)",
"CREATE TABLE IF NOT EXISTS sales(id INT AUTO_INCREMENT PRIMARY KEY,receipt_no VARCHAR(40) UNIQUE NOT NULL,customer_id INT NULL,customer_type VARCHAR(20) NOT NULL DEFAULT 'Walk-in',user_id INT NOT NULL,subtotal DECIMAL(12,2) NOT NULL,discount DECIMAL(12,2) DEFAULT 0,total DECIMAL(12,2) NOT NULL,paid DECIMAL(12,2) NOT NULL,change_amount DECIMAL(12,2) DEFAULT 0,payment_method VARCHAR(30) DEFAULT 'Cash',status ENUM('Completed','Voided') NOT NULL DEFAULT 'Completed',void_reason VARCHAR(255) NULL,voided_at DATETIME NULL,created_at DATETIME NOT NULL,FOREIGN KEY(customer_id) REFERENCES customers(id) ON DELETE SET NULL,FOREIGN KEY(user_id) REFERENCES users(id))",
"CREATE TABLE IF NOT EXISTS sale_items(id INT AUTO_INCREMENT PRIMARY KEY,sale_id INT NOT NULL,product_id INT NULL,item_name VARCHAR(150) NOT NULL,description VARCHAR(255) NULL,qty DECIMAL(12,2) NOT NULL,price DECIMAL(12,2) NOT NULL,line_total DECIMAL(12,2) NOT NULL,FOREIGN KEY(sale_id) REFERENCES sales(id) ON DELETE CASCADE,FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL)",
"CREATE TABLE IF NOT EXISTS expenses(id INT AUTO_INCREMENT PRIMARY KEY,category VARCHAR(100) NOT NULL,description VARCHAR(255),amount DECIMAL(12,2) NOT NULL,expense_date DATE NOT NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)",
"CREATE TABLE IF NOT EXISTS job_orders(id INT AUTO_INCREMENT PRIMARY KEY,job_no VARCHAR(40) UNIQUE NOT NULL,customer_id INT NULL,title VARCHAR(180) NOT NULL,description TEXT,quantity DECIMAL(12,2) DEFAULT 1,total DECIMAL(12,2) NOT NULL,down_payment DECIMAL(12,2) DEFAULT 0,paid_total DECIMAL(12,2) DEFAULT 0,balance DECIMAL(12,2) NOT NULL,status ENUM('Pending','In Progress','For Pickup','Completed','Cancelled') DEFAULT 'Pending',voided_at DATETIME NULL,due_date DATE NULL,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,FOREIGN KEY(customer_id) REFERENCES customers(id) ON DELETE SET NULL)",
"CREATE TABLE IF NOT EXISTS job_order_items(id INT AUTO_INCREMENT PRIMARY KEY,job_order_id INT NOT NULL,product_id INT NULL,item_name VARCHAR(180) NOT NULL,description VARCHAR(255) NULL,qty DECIMAL(12,2) NOT NULL DEFAULT 1,unit_price DECIMAL(12,2) NOT NULL DEFAULT 0,line_total DECIMAL(12,2) NOT NULL DEFAULT 0,FOREIGN KEY(job_order_id) REFERENCES job_orders(id) ON DELETE CASCADE,FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL)",
"CREATE TABLE IF NOT EXISTS attendance(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT NULL,staff_name VARCHAR(120) NOT NULL,work_date DATE NOT NULL,time_in TIME NULL,time_out TIME NULL,morning_in TIME NULL,morning_out TIME NULL,afternoon_in TIME NULL,afternoon_out TIME NULL,overtime_in TIME NULL,overtime_out TIME NULL,hourly_rate DECIMAL(12,2) NOT NULL DEFAULT 0,overtime_rate DECIMAL(12,2) NOT NULL DEFAULT 0,hours_worked DECIMAL(8,2) NOT NULL DEFAULT 0,salary_amount DECIMAL(12,2) NOT NULL DEFAULT 0,status ENUM('Present','Late','Absent','Half Day','Leave') DEFAULT 'Present',notes VARCHAR(255),UNIQUE KEY staff_day(staff_name,work_date))",
"CREATE TABLE IF NOT EXISTS marketing(id INT AUTO_INCREMENT PRIMARY KEY,title VARCHAR(180) NOT NULL,channel VARCHAR(80) DEFAULT 'Facebook',campaign_date DATE NULL,budget DECIMAL(12,2) DEFAULT 0,status VARCHAR(40) DEFAULT 'Draft',notes TEXT,created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP)",
"CREATE TABLE IF NOT EXISTS quotations(id INT AUTO_INCREMENT PRIMARY KEY,quote_no VARCHAR(40) NOT NULL UNIQUE,client_name VARCHAR(180) NOT NULL,address TEXT,purchase_order_number VARCHAR(100),project_type VARCHAR(150) NOT NULL,subtotal DECIMAL(12,2) NOT NULL DEFAULT 0,discount DECIMAL(12,2) NOT NULL DEFAULT 0,discount_mode VARCHAR(10) NOT NULL DEFAULT 'amount',discount_value DECIMAL(12,2) NOT NULL DEFAULT 0,amount DECIMAL(12,2) NOT NULL DEFAULT 0,approval_status VARCHAR(20) NOT NULL DEFAULT 'Pending',bank_type VARCHAR(100),bank_name VARCHAR(180),bank_account VARCHAR(100),validity VARCHAR(120),custom_message TEXT,created_by INT NULL,created_at DATETIME NOT NULL,FOREIGN KEY(created_by) REFERENCES users(id) ON DELETE SET NULL)",
"CREATE TABLE IF NOT EXISTS quotation_items(id INT AUTO_INCREMENT PRIMARY KEY,quotation_id INT NOT NULL,product_id INT NULL,item_name VARCHAR(180) NOT NULL,description VARCHAR(255) NULL,qty DECIMAL(12,2) NOT NULL DEFAULT 1,price DECIMAL(12,2) NOT NULL DEFAULT 0,width_ft DECIMAL(10,2) NULL,height_ft DECIMAL(10,2) NULL,line_total DECIMAL(12,2) NOT NULL DEFAULT 0,FOREIGN KEY(quotation_id) REFERENCES quotations(id) ON DELETE CASCADE,FOREIGN KEY(product_id) REFERENCES products(id) ON DELETE SET NULL)",
"CREATE TABLE IF NOT EXISTS online_orders(id INT AUTO_INCREMENT PRIMARY KEY,tracking_code VARCHAR(40) NOT NULL UNIQUE,customer_name VARCHAR(180) NOT NULL,phone VARCHAR(80) NOT NULL,address TEXT,service_type VARCHAR(80) NOT NULL,order_details TEXT NOT NULL,quantity DECIMAL(12,2) NOT NULL DEFAULT 1,status VARCHAR(30) NOT NULL DEFAULT 'Received',job_order_id INT NULL,created_at DATETIME NOT NULL,updated_at DATETIME NOT NULL,INDEX(status),INDEX(job_order_id))",
"CREATE TABLE IF NOT EXISTS staff_shift_presets(id INT AUTO_INCREMENT PRIMARY KEY,user_id INT NOT NULL,shift_name ENUM('morning','afternoon','overtime') NOT NULL,time_in TIME NULL,time_out TIME NULL,updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,UNIQUE KEY staff_shift(user_id,shift_name),FOREIGN KEY(user_id) REFERENCES users(id) ON DELETE CASCADE)"
];
foreach ($tables as $sql) $pdo->exec($sql);

function addColumnIfMissing(PDO $pdo, string $table, string $column, string $definition): void {
    $st = $pdo->prepare("SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_SCHEMA=DATABASE() AND TABLE_NAME=? AND COLUMN_NAME=?");
    $st->execute([$table,$column]);
    if (!(int)$st->fetchColumn()) $pdo->exec("ALTER TABLE `$table` ADD COLUMN `$column` $definition");
}
$migrations = [
    ['settings','theme',"VARCHAR(30) NOT NULL DEFAULT 'light'"], ['settings','receipt_format',"VARCHAR(10) NOT NULL DEFAULT '80mm'"], ['settings','logo_path',"VARCHAR(255) NULL"], ['settings','standard_work_hours',"DECIMAL(4,2) NOT NULL DEFAULT 8"], ['settings','quotation_show_logo',"TINYINT(1) NOT NULL DEFAULT 0"], ['settings','quotation_header_note',"VARCHAR(255) NULL"],
    ['users','hourly_rate',"DECIMAL(12,2) NOT NULL DEFAULT 0"], ['users','overtime_rate',"DECIMAL(12,2) NOT NULL DEFAULT 0"],
    ['products','pricing_mode',"ENUM('fixed','sqft') NOT NULL DEFAULT 'fixed'"],
    ['sales','customer_type',"VARCHAR(20) NOT NULL DEFAULT 'Walk-in'"], ['sales','status',"ENUM('Completed','Voided') NOT NULL DEFAULT 'Completed'"],
    ['sales','void_reason',"VARCHAR(255) NULL"], ['sales','voided_at',"DATETIME NULL"],
    ['sale_items','description',"VARCHAR(255) NULL"],
    ['job_orders','paid_total',"DECIMAL(12,2) NOT NULL DEFAULT 0"],
    ['job_orders','voided_at',"DATETIME NULL"],
    ['attendance','user_id',"INT NULL"], ['attendance','morning_in',"TIME NULL"], ['attendance','morning_out',"TIME NULL"], ['attendance','afternoon_in',"TIME NULL"], ['attendance','afternoon_out',"TIME NULL"], ['attendance','overtime_in',"TIME NULL"], ['attendance','overtime_out',"TIME NULL"], ['attendance','overtime_rate',"DECIMAL(12,2) NOT NULL DEFAULT 0"], ['attendance','hourly_rate',"DECIMAL(12,2) NOT NULL DEFAULT 0"],
    ['attendance','hours_worked',"DECIMAL(8,2) NOT NULL DEFAULT 0"], ['attendance','salary_amount',"DECIMAL(12,2) NOT NULL DEFAULT 0"], ['attendance','voided_at',"DATETIME NULL"], ['attendance','deduction',"DECIMAL(12,2) NOT NULL DEFAULT 0"], ['attendance','void_reason',"VARCHAR(255) NULL"], ['expenses','staff_id',"INT NULL"], ['quotations','subtotal',"DECIMAL(12,2) NOT NULL DEFAULT 0"], ['quotations','discount',"DECIMAL(12,2) NOT NULL DEFAULT 0"], ['quotations','discount_mode',"VARCHAR(10) NOT NULL DEFAULT 'amount'"], ['quotations','discount_value',"DECIMAL(12,2) NOT NULL DEFAULT 0"], ['quotations','approval_status',"VARCHAR(20) NOT NULL DEFAULT 'Pending'"], ['quotations','voided_at',"DATETIME NULL"], ['quotations','void_reason',"VARCHAR(255) NULL"], ['quotations','prepared_by',"VARCHAR(180) NULL"], ['quotation_items','width_ft',"DECIMAL(10,2) NULL"], ['quotation_items','height_ft',"DECIMAL(10,2) NULL"]
];
foreach ($migrations as [$t,$c,$d]) addColumnIfMissing($pdo,$t,$c,$d);
$pdo->exec("INSERT INTO job_order_items(job_order_id,item_name,description,qty,unit_price,line_total) SELECT j.id,j.title,j.description,j.quantity,(j.total/NULLIF(j.quantity,0)),j.total FROM job_orders j WHERE NOT EXISTS (SELECT 1 FROM job_order_items ji WHERE ji.job_order_id=j.id)");
$pdo->exec('UPDATE quotations SET subtotal=amount WHERE subtotal=0 AND amount>0');
$pdo->exec("ALTER TABLE settings MODIFY theme VARCHAR(30) NOT NULL DEFAULT 'light'");
$pdo->exec("ALTER TABLE users MODIFY role ENUM('admin','cashier','staff') NOT NULL DEFAULT 'cashier'");
$pdo->exec("ALTER TABLE attendance MODIFY status ENUM('Present','Late','Absent','Half Day','Leave','Voided') NOT NULL DEFAULT 'Present'");

$pdo->exec("UPDATE job_orders SET paid_total=down_payment WHERE paid_total=0 AND down_payment>0");
$pdo->exec("INSERT IGNORE INTO settings(id,business_name) VALUES(1,'TINTECH PRINTING SERVICES')");
$count = (int)$pdo->query("SELECT COUNT(*) FROM users")->fetchColumn();
if (!$count) {
    $st=$pdo->prepare("INSERT INTO users(username,password,full_name,role) VALUES(?,?,?,'admin')");
    $st->execute(['admin',password_hash('admin123',PASSWORD_DEFAULT),'Administrator']);
} else {
    $pdo->exec("UPDATE users SET role='admin' WHERE username='admin' AND role='staff'");
}
?>
<!doctype html><html><head><meta charset="utf-8"><title>TINTECH Setup</title><style>body{font:16px Arial;background:#f4f5f8;padding:40px;color:#222}.box{max-width:620px;margin:auto;background:#fff;padding:28px;border-radius:14px}a{color:#d12e7b}</style></head><body><div class="box"><h2>Installation / Update Complete</h2><p>Database tables and update migrations are ready.</p><p>Default administrator: <b>admin</b> / <b>admin123</b></p><p><a href="index.php">Open TINTECH Business Manager</a></p><b>Security:</b> Change the default password, then delete or rename setup.php.</div></body></html>
