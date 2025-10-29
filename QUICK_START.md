# 🚀 Quick Start Guide - Admin Panel

## What You Got

A **complete admin control panel** for your e-commerce store with:

- ✅ Product management (add/edit/remove/price changes)
- ✅ Category management
- ✅ Order management (view/update status)
- ✅ Customer information viewer
- ✅ Dashboard with statistics

## 3-Step Setup

### 1️⃣ Install Dependencies

```powershell
npm install
```

### 2️⃣ Make Yourself Admin

1. Start your app: `npm run dev`
2. Sign up for an account (or sign in)
3. Open [Supabase SQL Editor](https://supabase.com/dashboard)
4. Run this query:

```sql
-- Find your user ID
SELECT id, email FROM auth.users;

-- Copy your ID and paste it below (replace YOUR_USER_ID)
SELECT public.make_user_admin('YOUR_USER_ID');
```

**Alternative method:**
```sql
INSERT INTO public.user_roles (user_id, role)
VALUES ('YOUR_USER_ID', 'admin');
```

### 3️⃣ Access Admin Panel

1. Sign in to your app
2. Click your user icon (top right)
3. Click **"Admin Panel"**

OR go directly to: `http://localhost:5173/admin`

## 🎯 What You Can Do

### Manage Products
- Add new products with prices, stock, images
- Edit any product information
- Change prices instantly
- Delete products
- Track low stock (auto-alerts)

### Manage Categories
- Create product categories
- Edit category info
- Delete categories

### Manage Orders
- View all customer orders
- Update order status:
  - Pending → Processing → Shipped → Delivered
  - Or cancel orders
- View order details and customer info

### View Customers
- See all registered users
- Search customers
- View order history per customer
- Track customer spending
- View contact information

### Dashboard Stats
- Total products, orders, customers
- Total revenue
- Pending orders count
- Low stock alerts

## 📱 Access Points

**Admin Panel:** `/admin` route  
**Dropdown Menu:** User icon → "Admin Panel"

## 🔒 Security

- Only admin users can access `/admin`
- Non-admins are redirected automatically
- All actions protected by database policies

## 🐛 Troubleshooting

**Can't access admin panel?**
```sql
-- Check if you have admin role
SELECT * FROM user_roles WHERE user_id = 'YOUR_ID';
```

**TypeScript errors?**
- These are normal before running `npm install`
- They'll disappear once dependencies are installed

## 📖 Documentation

- **Full Guide:** `ADMIN_GUIDE.md`
- **Implementation Details:** `ADMIN_IMPLEMENTATION.md`
- **Setup Script:** `setup_admin.sql`

## 💡 Pro Tips

1. **Create test products** to see the admin panel in action
2. **Make multiple admins** by running the setup query for other users
3. **Check dashboard regularly** for low stock alerts
4. **Update order statuses** to keep customers informed

---

**That's it!** You're ready to manage your entire e-commerce store. 🎉

Need help? Check `ADMIN_GUIDE.md` for detailed instructions.
