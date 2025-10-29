-- Admin Setup Script
-- Run this in your Supabase SQL Editor to set up the first admin user

-- Step 1: View all users to find your user ID
SELECT 
  id as user_id,
  email,
  created_at
FROM auth.users
ORDER BY created_at DESC;

-- Step 2: Copy your user_id from the results above and replace 'YOUR_USER_ID_HERE' below
-- Then uncomment and run this line:

-- SELECT public.make_user_admin('YOUR_USER_ID_HERE');

-- OR use this direct insert method:
-- INSERT INTO public.user_roles (user_id, role)
-- VALUES ('YOUR_USER_ID_HERE', 'admin')
-- ON CONFLICT (user_id, role) DO NOTHING;

-- Step 3: Verify admin role was assigned
-- SELECT 
--   u.email,
--   ur.role,
--   ur.created_at as role_assigned_at
-- FROM auth.users u
-- JOIN public.user_roles ur ON u.id = ur.user_id
-- WHERE u.id = 'YOUR_USER_ID_HERE';
