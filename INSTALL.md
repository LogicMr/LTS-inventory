# Installation Guide
# Inventory Management System

## Quick Installation (XAMPP/WAMP)

### Prerequisites
- XAMPP/WAMP/MAMP/LAMP stack installed
- Apache and MySQL services running

### Installation Steps

#### 1. Extract Files
Extract the project files to your web server's document root:
- XAMPP: `C:/xampp/htdocs/LTS/`
- WAMP: `C:/wamp/www/LTS/`
- MAMP: `/Applications/MAMP/htdocs/LTS/`
- Linux: `/var/www/html/LTS/`

#### 2. Database Setup
1. Open phpMyAdmin (usually at `http://localhost/phpmyadmin`)
2. Click "New" to create a database
3. Enter database name: `inventory_system`
4. Click "Create"
5. Select the `inventory_system` database
6. Click "Import" tab
7. Choose the `database.sql` file from the project root
8. Click "Go" to import

#### 3. Configuration
The system comes pre-configured for localhost. If needed, edit:
- `config/database.php` - Database connection settings
- `config/config.php` - Application settings

#### 4. Access the System
1. Ensure Apache and MySQL are running in XAMPP/WAMP
2. Open browser: `http://localhost/LTS/`
3. Login with:
   - Username: `admin`
   - Password: `admin123`

#### 5. First Steps
1. **IMPORTANT**: Change the default admin password
2. Create user accounts for your staff
3. Add your suppliers
4. Create product categories
5. Add your products
6. Start using the system!

## Manual Installation (Advanced)

### 1. Web Server Setup
Ensure Apache with mod_rewrite and PHP is installed.

### 2. PHP Requirements
- PHP 7.4+ with extensions:
  - PDO MySQL
  - Session
  - JSON
  - GD (for image processing, optional)

### 3. Database Setup
```sql
-- Create database
CREATE DATABASE inventory_system CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Create user (optional)
CREATE USER 'inventory_user'@'localhost' IDENTIFIED BY 'your_password';
GRANT ALL PRIVILEGES ON inventory_system.* TO 'inventory_user'@'localhost';
FLUSH PRIVILEGES;
```

### 4. Import Database
```bash
mysql -u root -p inventory_system < database.sql
```

### 5. File Permissions
Set appropriate permissions:
```bash
chmod 755 -R /var/www/html/LTS/
chown www-data:www-data -R /var/www/html/LTS/
```

### 6. Virtual Host (Optional)
Configure Apache virtual host for production:
```apache
<VirtualHost *:80>
    ServerName inventory.yourdomain.com
    DocumentRoot /var/www/html/LTS
    
    <Directory /var/www/html/LTS>
        AllowOverride All
        Require all granted
    </Directory>
</VirtualHost>
```

## Configuration Details

### Database Configuration (`config/database.php`)
```php
define('DB_HOST', 'localhost');        // Database host
define('DB_NAME', 'inventory_system'); // Database name
define('DB_USER', 'root');             // Database username
define('DB_PASS', '');                 // Database password
```

### Application Settings (`config/config.php`)
Key settings you might want to adjust:
```php
define('APP_NAME', 'Inventory Management System');
define('BASE_URL', 'http://localhost/LTS');
define('HASH_COST', 10);               // Password hashing cost
define('SESSION_TIMEOUT', 3600);       // Session timeout (seconds)
define('ITEMS_PER_PAGE', 20);          // Pagination items
```

## Troubleshooting

### Common Issues

#### 1. "Could not connect to database"
- Check MySQL service is running
- Verify database credentials
- Ensure database exists
- Check firewall settings

#### 2. "404 Not Found" or "403 Forbidden"
- Check file permissions
- Verify Apache configuration
- Check .htaccess file (if present)
- Ensure directory structure is correct

#### 3. "Blank white page"
- Check PHP error logs
- Enable error reporting in `config.php`
- Verify all files are uploaded
- Check PHP version compatibility

#### 4. Login Issues
- Clear browser cache and cookies
- Check session save path permissions
- Verify user exists in database
- Check password hashing

### Error Logging
Enable error logging for debugging:
```php
// In config/config.php
error_reporting(E_ALL);
ini_set('display_errors', 1);
ini_set('log_errors', 1);
ini_set('error_log', 'php_errors.log');
```

## Security Considerations

### Production Setup
1. **Change Default Passwords**: Immediately change admin password
2. **Database Security**: Use dedicated database user with limited privileges
3. **File Permissions**: Restrict write permissions where possible
4. **HTTPS**: Use SSL certificate in production
5. **Regular Updates**: Keep PHP and MySQL updated
6. **Backups**: Regular database and file backups

### Recommended .htaccess (for production)
```apache
# Prevent directory listing
Options -Indexes

# Protect sensitive files
<Files "config.php">
    Require all denied
</Files>

<Files "*.sql">
    Require all denied
</Files>

# Hide .htaccess
<Files .htaccess>
    Require all denied
</Files>

# Compress output
<IfModule mod_deflate.c>
    AddOutputFilterByType DEFLATE text/plain text/html text/xml text/css application/javascript
</IfModule>

# Cache static files
<IfModule mod_expires.c>
    ExpiresActive On
    ExpiresByType text/css "access plus 1 month"
    ExpiresByType application/javascript "access plus 1 month"
    ExpiresByType image/png "access plus 1 month"
    ExpiresByType image/jpg "access plus 1 month"
</IfModule>
```

## Performance Optimization

### Database Optimization
```sql
-- Add indexes for better performance
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_supplier ON products(supplier_id);
CREATE INDEX idx_sales_date ON sales(sale_date);
CREATE INDEX idx_purchase_date ON purchases(purchase_date);
```

### PHP Optimization
- Use PHP OPcache
- Enable output buffering
- Optimize image sizes
- Minimize database queries

## Maintenance

### Regular Tasks
1. **Database Backups**: Daily or weekly
2. **Log Review**: Check error logs regularly
3. **Update Software**: Keep PHP/MySQL updated
4. **Monitor Storage**: Check disk space usage
5. **Review Access**: Monitor user access logs

### Backup Script Example
```bash
#!/bin/bash
# backup_inventory.sh

DATE=$(date +%Y%m%d_%H%M%S)
DB_BACKUP="/path/to/backups/inventory_${DATE}.sql"
FILES_BACKUP="/path/to/backups/files_${DATE}.tar.gz"

# Database backup
mysqldump -u root -p inventory_system > $DB_BACKUP

# Files backup
tar -czf $FILES_BACKUP /path/to/LTS/

# Delete old backups (keep last 7 days)
find /path/to/backups -name "*.sql" -mtime +7 -delete
find /path/to/backups -name "*.tar.gz" -mtime +7 -delete
```

## Support

For additional help:
1. Check the error logs
2. Review the documentation
3. Verify system requirements
4. Test with a fresh installation

## Next Steps

After successful installation:
1. Configure your business settings
2. Import existing data (if any)
3. Train your staff
4. Set up regular backups
5. Monitor system performance
