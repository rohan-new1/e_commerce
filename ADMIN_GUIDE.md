# Admin Panel Guide

## Overview
The admin panel provides complete control over your e-commerce platform including:
- Product management (add, edit, remove, price changes)
- Category management
- Order management (view, update status)
- Customer information management
- Dashboard with statistics

## Accessing the Admin Panel

### 1. Setup Your First Admin User

After setting up your Supabase database, you need to make your first user an admin. You can do this using the Supabase SQL Editor:

```sql
-- Replace 'YOUR_USER_ID' with your actual user ID from the auth.users table
-- You can find your user ID by running: SELECT id, email FROM auth.users;
SELECT public.make_user_admin('YOUR_USER_ID');
```

Or you can insert directly:
```sql
-- Replace 'YOUR_USER_ID' with your actual user ID
INSERT INTO public.user_roles (user_id, role)
VALUES ('YOUR_USER_ID', 'admin')
ON CONFLICT (user_id, role) DO NOTHING;
```

### 2. Access the Admin Panel

Once you have admin rights:
1. Sign in to your account
2. Click on your user icon in the top right
3. Select "Admin Panel" from the dropdown menu
4. Or navigate directly to `/admin`

## Features

### Dashboard Tab
- View total products, orders, customers, and revenue
- See pending orders count
- Monitor low stock products
- Quick overview of your business metrics

### Products Management
**Features:**
- ✅ Add new products with name, slug, description, price, stock
- ✅ Edit existing products (including price changes)
- ✅ Delete products
- ✅ Assign products to categories
- ✅ Set featured products
- ✅ Upload product images
- ✅ Track stock levels (low stock alerts)

**How to add a product:**
1. Go to Products tab
2. Click "Add Product" button
3. Fill in the form:
   - Product Name (required)
   - Slug (required, URL-friendly name)
   - Description
   - Price (required)
   - Stock quantity (required)
   - Category (optional)
   - Image URL (optional)
   - Featured checkbox
4. Click "Create"

**How to edit a product:**
1. Find the product in the table
2. Click the edit icon (pencil)
3. Modify the fields you want to change
4. Click "Update"

**How to delete a product:**
1. Find the product in the table
2. Click the delete icon (trash)
3. Confirm the deletion

### Categories Management
**Features:**
- ✅ Create new categories
- ✅ Edit category information
- ✅ Delete categories
- ✅ Add category images and descriptions

**How to add a category:**
1. Go to Categories tab
2. Click "Add Category" button
3. Fill in:
   - Category Name (required)
   - Slug (required)
   - Description (optional)
   - Image URL (optional)
4. Click "Create"

### Orders Management
**Features:**
- ✅ View all customer orders
- ✅ Update order status (pending, processing, shipped, delivered, cancelled)
- ✅ View order details (items, shipping address, customer info)
- ✅ Track order history
- ✅ View customer information per order

**Order Statuses:**
- **Pending**: Order placed, waiting for processing
- **Processing**: Order is being prepared
- **Shipped**: Order has been shipped to customer
- **Delivered**: Order successfully delivered
- **Cancelled**: Order cancelled

**How to update order status:**
1. Go to Orders tab
2. Find the order in the table
3. Click the status dropdown
4. Select new status
5. Status is updated automatically

**How to view order details:**
1. Find the order in the table
2. Click the eye icon
3. View complete order information including:
   - Customer details
   - Shipping address
   - Order items with quantities and prices
   - Order status and payment method

### Customers Management
**Features:**
- ✅ View all registered customers
- ✅ Search customers by name, email, or phone
- ✅ View customer roles (admin/customer)
- ✅ Track customer order history
- ✅ View customer spending statistics
- ✅ See customer account information

**How to view customer details:**
1. Go to Customers tab
2. Use the search bar to find specific customers (optional)
3. Click the eye icon on any customer
4. View:
   - Personal information (name, email, phone)
   - Role (admin or customer)
   - Total orders count
   - Total amount spent
   - Complete order history

## Security

### Role-Based Access Control
- Only users with the 'admin' role can access the admin panel
- Non-admin users attempting to access `/admin` are redirected to the login page
- All admin actions are protected by Supabase Row Level Security (RLS)

### Permissions
Admins can:
- ✅ View and manage all products
- ✅ View and manage all categories
- ✅ View and update all orders
- ✅ View all customer information
- ✅ Change order statuses

Regular customers can only:
- View products and categories
- Manage their own cart
- View their own orders
- Update their own profile

## Database Schema

### Tables Used by Admin Panel:
- `products` - Product inventory
- `categories` - Product categories
- `orders` - Customer orders
- `order_items` - Items in each order
- `profiles` - User profiles
- `user_roles` - User role assignments

## Troubleshooting

### Can't access admin panel?
1. Make sure you're signed in
2. Verify your user has the admin role in `user_roles` table
3. Check the browser console for errors

### Changes not reflecting?
1. Refresh the page
2. Check your internet connection
3. Verify your Supabase connection

### Permission errors?
1. Ensure all RLS policies are applied
2. Run the migration files in order
3. Check that the `has_role` function exists

## Making Additional Admins

To grant admin access to other users:

**Option 1: Using SQL**
```sql
SELECT public.make_user_admin('USER_ID_HERE');
```

**Option 2: Direct Insert**
```sql
INSERT INTO public.user_roles (user_id, role)
VALUES ('USER_ID_HERE', 'admin')
ON CONFLICT DO NOTHING;
```

## Best Practices

1. **Product Management:**
   - Always use unique slugs for products
   - Keep stock levels updated
   - Use high-quality product images
   - Write clear, detailed descriptions

2. **Order Management:**
   - Update order statuses promptly
   - Process pending orders quickly
   - Review cancelled orders for insights

3. **Category Management:**
   - Create logical category structure
   - Use descriptive category names
   - Add category images for better UX

4. **Customer Management:**
   - Respect customer privacy
   - Only access customer data when necessary
   - Monitor high-value customers

## Support

For issues or questions:
1. Check the browser console for errors
2. Review Supabase logs
3. Verify database migrations are applied
4. Check RLS policies are enabled

---

**Version:** 1.0  
**Last Updated:** October 29, 2025
