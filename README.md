# Church Book Stall Application

## README - Part 1 (Project Foundation)

> Version: 0.1
> Status: Planning & Foundation

---

# 1. Project Vision

Build a simple, production-ready Android application for church book stalls.
The application should require minimal training and allow volunteers to quickly
sell books while inventory managers maintain stock and pricing.

Primary goals:

- Extremely simple UI
- Fast sales workflow
- Easy inventory management
- Low maintenance
- Scalable architecture

---

# 2. Target Users

## Super Admin

Responsible for overall administration.

Permissions:

- Manage users
- View reports
- Configure system
- Create inventory managers

## Inventory Manager

Permissions:

- Add/Edit books
- Multi-row add
- Excel import
- Stock updates
- Price updates
- Reports

## Volunteer

Permissions:

- Login
- Search books
- Add to cart
- Edit selling price
- Checkout
- Logout

---

# 3. MVP Scope

Included

- Authentication
- Dashboard
- Books
- Inventory
- Sales
- Reports

Not Included

- Barcode
- QR
- Online Payments
- Notifications

---

# 4. Technology Stack

Frontend

- Flutter

State Management

- Riverpod

Navigation

- GoRouter

Backend

- Supabase

Database

- PostgreSQL

Storage

- Supabase Storage

---

# 5. Folder Structure

```text
lib/
  app/
  core/
  shared/
  features/
    auth/
    dashboard/
    books/
    inventory/
    sales/
    reports/
  models/
  repositories/
```

---

# 6. Book Workflow

Inventory Manager

Single Add
OR
Multi Row Add
OR
Excel Import

↓

Books Saved

↓

Volunteer Can Sell

---

# 7. Sales Workflow

Volunteer Login

↓

Search Book

↓

Select Book

↓

Change Price (Optional)

↓

Add to Cart

↓

Checkout

↓

Inventory Reduced Automatically

---

# 8. Book Fields

- Book Name
- Publisher
- Default Selling Price
- Opening Stock
- Active Status

Future:

- Category
- ISBN
- Image

---

# 9. Coding Principles

- Feature First
- Repository Pattern
- Riverpod Only
- GoRouter Only
- Material 3
- No business logic inside widgets
- Reusable components

---

# 10. Roadmap

Part 2

- Architecture
- Routing
- Theme
- Riverpod

Part 3

- Authentication
- RBAC

Part 4

- Book Module

Part 5

- Sales

Part 6

- Reports

---

## Current Foundation Progress

- Feature-first folder structure is scaffolded
- Material 3 app theme is configured
- GoRouter-based navigation is wired
- Riverpod app bootstrap is wired
- Supabase bootstrap hook is prepared with `--dart-define`
- Placeholder screens exist for Dashboard, Books, Inventory, Sales, Reports, and Authentication

### Supabase configuration

Run the app with:

```bash
flutter run --dart-define=SUPABASE_URL=your-url --dart-define=SUPABASE_PUBLISHABLE_KEY=your-key
```

Deprecated legacy fallback:

```bash
flutter run --dart-define=SUPABASE_URL=your-url --dart-define=SUPABASE_ANON_KEY=your-key
```

This README is the foundation document for the project.
