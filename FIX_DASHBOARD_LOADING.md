# Fix: Dashboard Not Loading - Model Update Required

## ✅ Problem Identified!

Your model file was missing the `include` statement for dashboard files. I've fixed it!

## 🔧 What Was Added

In `unops_model.lkml`, I added this line after the views include:

```lookml
# Include dashboards
include: "/*.dashboard.lookml"
```

This tells Looker to recognize and load any `.dashboard.lookml` files in your project.

## 📋 Steps to Apply the Fix

### Step 1: Update the Model File in Looker

1. Go to your Looker instance: https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/

2. Click **"Develop"** → **"UNOPS Operations Analytics"** project

3. Open the file: `unops_model.lkml`

4. **Replace the entire contents** with the updated version from `/home/user/lookerdemo/looker/unops_model.lkml`

   The file should now look like this at the top:
   ```lookml
   connection: "farah-sirk-bq-conn"

   # Include all views in the views/ directory
   include: "/views/unops_*.view.lkml"

   # Include dashboards
   include: "/*.dashboard.lookml"

   # Datagroup for caching
   datagroup: unops_default_datagroup {
   ...
   ```

5. Click **"Save Changes"**

### Step 2: Validate LookML

1. Click the **"Validate LookML"** button (top right)
2. Make sure there are no errors (green checkmark)
3. Fix any errors if they appear

### Step 3: Commit to Git

1. Click **"Commit Changes & Push"**
2. Add commit message: "Add dashboard include to model"
3. Click **"Commit"**

### Step 4: Deploy to Production

1. Click **"Deploy to Production"** button
2. Wait for deployment to complete

### Step 5: Access Your Dashboard

Try these URLs after deploying:

**Option A:**
```
https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/dashboards/unops_model::unops_global_operations
```

**Option B:**
```
https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/dashboards/unops_global_operations
```

**Option C:** Browse → Dashboards → Look for "UNOPS Global Operations Overview"

## 🔍 If Still Not Working

### Check Dashboard File Name
Make sure your dashboard file in Looker is named exactly: `unops_dashboard.dashboard.lookml`

### Verify Dashboard ID
Open `unops_dashboard.dashboard.lookml` and check the first line:
```lookml
- dashboard: unops_global_operations
```

The dashboard ID is: `unops_global_operations`

### Alternative: Simplify the Include
If it still doesn't work, try changing the include line to be more specific:

```lookml
include: "/unops_dashboard.dashboard.lookml"
```

## 💡 Understanding the Issue

LookML dashboards need to be explicitly included in the model file. Without the `include` statement, Looker doesn't know to load the dashboard file, even though it exists in your project.

The pattern `"/*.dashboard.lookml"` tells Looker to include all files ending in `.dashboard.lookml` in the root directory of your project.

## 🎯 Alternative: Create User Dashboard (Still Recommended)

If the LookML dashboard continues to have issues, I still recommend Option 3 - building a user-defined dashboard. It's faster and more reliable for your demo tomorrow. Follow the guide in `QUICK_DASHBOARD_BUILD.md`.

---

**After updating the model file and deploying, your dashboard should load! 🚀**
