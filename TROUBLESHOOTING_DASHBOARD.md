# Troubleshooting: Dashboard Not Accessible

## The Issue
Getting "That page doesn't exist or you don't have permission to view it" means the dashboard hasn't been properly deployed or accessed.

## Solution: Access via Explore (Most Reliable)

### Step-by-Step:

1. **Go to your Looker instance**: https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/

2. **Click "Explore" in the top navigation**

3. **You should see "unops_model" in the list of models**
   - If you don't see it, go to Step 4 below

4. **Click on "unops_model"**

5. **Select the explore: "UNOPS Operations Analytics"**

6. **Once in the Explore:**
   - On the left side, you'll see dimensions and measures
   - Try adding some fields (like count, total_budget, region)
   - Click "Run" to test that the data connection works

## Alternative: Check Development Mode

The dashboard might only be in development mode. Here's how to check:

1. **Go to "Develop" menu** (top navigation)

2. **Select your project: "UNOPS Operations Analytics"**

3. **Click on the file `unops_dashboard.dashboard.lookml`**

4. **Look for a "Deploy to Production" button**
   - If you see it, click it
   - This will make the dashboard available in production

5. **After deploying, try accessing via:**
   ```
   https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/dashboards/unops_model::unops_global_operations
   ```
   (Note the `unops_model::` prefix)

## Create a User-Defined Dashboard Instead

If the LookML dashboard isn't working, you can quickly create a user-defined dashboard:

1. **Go to Explore** → **unops_model** → **UNOPS Operations Analytics**

2. **Create a simple visualization:**
   - Select fields: `unops_analytics_view.count` (from Measures)
   - Click "Run"

3. **Click the gear icon** (⚙️) → **"Save"** → **"To an existing dashboard"** or **"To a new dashboard"**

4. **Name it:** "UNOPS Operations Dashboard"

5. **Repeat** for other metrics:
   - `unops_analytics_view.total_budget`
   - `unops_analytics_view.total_beneficiaries`
   - `unops_analytics_view.region` + `unops_analytics_view.count` (for pie chart)
   - `unops_analytics_view.project_type` + `unops_analytics_view.total_budget` (for bar chart)

6. **Access your new dashboard** via **"Browse"** → **"Dashboards"**

## Quick Test: Can You Access the Explore?

**Critical First Test:**

1. Go to: https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/explore/unops_model/unops_analytics_view

2. If this loads successfully:
   - Your model is working ✅
   - Your connection is working ✅
   - You just need to create/access the dashboard properly

3. If this gives an error:
   - There might be an issue with the model deployment
   - Check the connection in Admin → Connections → farah-sirk-bq-conn

## Conversational Analytics Access

For Conversational Analytics, you don't necessarily need the dashboard! You can use it directly from the Explore:

1. **Go to Explore** → **unops_model** → **UNOPS Operations Analytics**

2. **Look for an "Ask" button** or **"Question" icon** (usually in the top right)

3. **Start asking questions** like:
   - "How many projects does UNOPS have?"
   - "What is the total budget?"
   - "Which region has the most projects?"

**Note:** Conversational Analytics may appear as:
- An "Ask" button in the Explore
- A chat/question icon
- A separate "Ask a Question" menu option
- May not be available if not enabled on your instance

## Still Having Issues?

If none of this works, let's verify your model setup:

1. Go to **Develop** → **UNOPS Operations Analytics** project
2. Open `unops_model.lkml`
3. Verify line 1 says: `connection: "farah-sirk-bq-conn"`
4. Make sure there are no red error indicators
5. Click **"Validate LookML"** button
6. Fix any errors that appear

---

**Once you can access the Explore and run queries, you're ready to demo Conversational Analytics!**
