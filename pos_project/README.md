# POINT-OF-SALE Prototype

A full-stack Mobile Point of Sale (POS) prototype built with Flutter (frontend) and PHP/Python (backend) with a SQLite database.

## Project Overview

This system allows users to:

- View product list and prices
- Simulate sales transactions
- Manage product data through the backend

---

## Folder Structure

POINT-OF-SALE-Prototype/
├── .gitignore
├── frontend/ (pos_project)
│ ├── lib/ # Flutter source code
│ ├── pubspec.yaml # Flutter dependencies
│ ├── pubspec.lock # Locked package versions
│ └── README.md # Frontend-specific info (optional)
└── backend/ (mpepo_pos_backend)
├── app/ # Backend PHP/Python code
└── products_schema.sql # Sample database schema

yaml
Copy code

---

## Frontend Setup (Flutter)

1. Navigate to the frontend folder (`pos_project`).
2. Install dependencies:

```bash
flutter pub get
Run the app on an emulator or device:

bash
Copy code
flutter run
Backend Setup
Navigate to the backend folder (mpepo_pos_backend).

Create a new SQLite database.

Run products_schema.sql to create the table and insert sample data.

Update the backend configuration to point to this database.

Run the backend server (PHP or Python) as required.

Notes
.gitignore ensures generated files, virtual environments, and real database files are not uploaded to GitHub.

Only essential source code and the sample database schema are included.

products_schema.sql contains sample data to test the system.

Author
Angela Mulenga
Email: angelamuleng123@gmail.com
GitHub: Angela844

```
