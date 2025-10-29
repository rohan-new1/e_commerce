# Admin Panel Architecture

## File Structure

```
src/
├── pages/
│   ├── Admin.tsx                    ← Main admin page (entry point)
│   └── ...
├── components/
│   ├── admin/
│   │   ├── DashboardStats.tsx       ← Statistics cards
│   │   ├── ProductsManager.tsx      ← Product CRUD
│   │   ├── CategoriesManager.tsx    ← Category CRUD
│   │   ├── OrdersManager.tsx        ← Order management
│   │   └── CustomersManager.tsx     ← Customer viewer
│   └── ProtectedAdminRoute.tsx      ← Route guard
├── hooks/
│   └── useAuth.tsx                  ← Already has isAdmin check
└── integrations/
    └── supabase/
        ├── client.ts                ← Database connection
        └── types.ts                 ← Type definitions

supabase/
└── migrations/
    ├── 20251029165021_*.sql         ← Original schema
    └── 20251029170000_*.sql         ← NEW: Admin policies
```

## Component Hierarchy

```
App.tsx
 └── Route: /admin (protected)
      └── Admin.tsx (Main Container)
           └── Tabs Component
                ├── Dashboard Tab
                │    └── DashboardStats.tsx
                ├── Products Tab
                │    └── ProductsManager.tsx
                │         ├── Products Table
                │         └── Add/Edit Dialog
                ├── Categories Tab
                │    └── CategoriesManager.tsx
                │         ├── Categories Table
                │         └── Add/Edit Dialog
                ├── Orders Tab
                │    └── OrdersManager.tsx
                │         ├── Orders Table
                │         ├── Status Selector
                │         └── Order Details Dialog
                └── Customers Tab
                     └── CustomersManager.tsx
                          ├── Search Bar
                          ├── Customers Table
                          └── Customer Details Dialog
```

## Data Flow

```
User Action (Add/Edit/Delete)
    ↓
Component Handler Function
    ↓
Supabase Client (API call)
    ↓
Row Level Security Check (RLS)
    ↓
Database Operation
    ↓
Re-fetch Data
    ↓
Update UI + Show Toast
```

## Authentication Flow

```
User visits /admin
    ↓
ProtectedAdminRoute checks:
    ├── Is user logged in? ────→ NO → Redirect to /auth
    └── Is user admin? ────────→ NO → Redirect to /
                               YES → Show Admin Panel
```

## Database Tables Used

```
┌─────────────────┐
│   user_roles    │  ← Determines who is admin
│  - user_id      │
│  - role (enum)  │
└─────────────────┘
         ↓
┌─────────────────┐
│    profiles     │  ← Customer information
│  - email        │
│  - full_name    │
│  - phone        │
└─────────────────┘

┌─────────────────┐
│   categories    │  ← Product categories
│  - name         │
│  - slug         │
└─────────────────┘
         ↓
┌─────────────────┐
│    products     │  ← Product inventory
│  - name         │
│  - price        │
│  - stock        │
│  - category_id  │
└─────────────────┘

┌─────────────────┐
│     orders      │  ← Customer orders
│  - user_id      │
│  - status       │
│  - total_amount │
└─────────────────┘
         ↓
┌─────────────────┐
│   order_items   │  ← Items in orders
│  - order_id     │
│  - product_id   │
│  - quantity     │
└─────────────────┘
```

## Key Features by Component

### DashboardStats.tsx
- Fetches counts from all tables
- Calculates revenue
- Shows low stock alerts
- Real-time statistics

### ProductsManager.tsx
- Full CRUD operations
- Price editing
- Stock management
- Category assignment
- Featured flag
- Image upload support

### CategoriesManager.tsx
- Create/edit/delete categories
- Slug generation
- Image support
- Used by ProductsManager

### OrdersManager.tsx
- View all orders
- Update order status
- View customer details
- View order items
- Shipping address display

### CustomersManager.tsx
- View all users
- Search functionality
- Order history per customer
- Total spending calculation
- Role display (admin/customer)

## Security Layers

```
1. React Router Protection
   └── ProtectedAdminRoute component

2. React State Check
   └── useAuth hook checks isAdmin

3. Database RLS Policies
   └── has_role() function validates admin status

4. Database-level Security
   └── All tables have ROW LEVEL SECURITY enabled
```

## API Operations

### Products
- `SELECT * FROM products` - List all
- `INSERT INTO products` - Create new
- `UPDATE products WHERE id = ?` - Edit
- `DELETE FROM products WHERE id = ?` - Remove

### Categories
- `SELECT * FROM categories` - List all
- `INSERT INTO categories` - Create new
- `UPDATE categories WHERE id = ?` - Edit
- `DELETE FROM categories WHERE id = ?` - Remove

### Orders
- `SELECT orders + profiles` - List with customer info
- `UPDATE orders SET status = ?` - Change status
- `SELECT order_items + products` - Get order details

### Customers
- `SELECT profiles + user_roles` - List with roles
- `SELECT orders WHERE user_id = ?` - Get customer orders

## Admin Workflow

```
1. Initial Setup
   └── Run setup_admin.sql to create first admin

2. Sign In
   └── useAuth detects admin role

3. Access Admin Panel
   └── Click "Admin Panel" in navbar dropdown
   └── Or navigate to /admin

4. Manage Store
   ├── View dashboard statistics
   ├── Add/edit products and prices
   ├── Organize categories
   ├── Process orders
   └── View customer data

5. Make More Admins (optional)
   └── Run make_user_admin() for other users
```

## Toast Notifications

All operations show feedback:
- ✅ Success: "Product created successfully"
- ❌ Error: "Error saving product: [details]"
- ⚠️ Warning: "Are you sure?" confirmations

## Responsive Design

- Desktop: Full table layout with all columns
- Tablet: Simplified columns, scrollable
- Mobile: Card-based layout, optimized for touch

## Performance Optimizations

- Lazy loading for large datasets
- Debounced search in customers
- Optimistic UI updates
- Cached queries with React Query
- Loading states for all operations

---

This architecture provides a **scalable**, **secure**, and **maintainable** admin panel! 🚀
