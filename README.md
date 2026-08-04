# CareFlow Hospital Management System

A responsive hospital operations dashboard built with **PHP, MySQL, HTML, CSS, and vanilla JavaScript**.

## Included modules

- Secure session login (demo administrator)
- Dashboard with live patient, clinician, appointment, and billing totals
- Patient registration and searchable patient directory
- Doctor directory with availability status
- Appointment scheduling and completion workflow
- Invoicing, outstanding balance view, and payment status workflow
- Responsive desktop and mobile interface

## Getting started

1. Create a MySQL database and import the schema:
   ```bash
   mysql -u root -p < database.sql
   ```
2. Update credentials in `config.php`, or define `DB_HOST`, `DB_NAME`, `DB_USER`, and `DB_PASS` environment variables.
3. Serve the project through PHP/Apache (the document root is this folder):
   ```bash
   php -S 0.0.0.0:8000
   ```
4. Visit `http://localhost:8000`.

### Demo login

| Email | Password |
| --- | --- |
| `admin@careflow.test` | `password` |

## Structure

- `index.php` — application screens, authentication, and CRUD actions
- `config.php` — database configuration and shared helpers
- `database.sql` — MySQL schema and example data
- `assets/style.css` — responsive visual system
- `assets/app.js` — modals and directory filtering

> For production, set database credentials as environment variables, enable HTTPS, add CSRF protection, and create role-specific authorization rules.
