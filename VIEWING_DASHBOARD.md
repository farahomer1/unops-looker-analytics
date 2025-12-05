# How to View Your UNOPS Dashboard in Looker

## Method 1: Browse to Dashboards (Recommended)

1. In your Looker instance, click on **"Browse"** in the top navigation
2. Click on **"All Folders"** or look for your project folder
3. You should see **"UNOPS Global Operations Overview"** dashboard listed
4. Click on it to open

## Method 2: Use the Explore Menu

1. Click **"Explore"** in the top navigation
2. Select the model **"unops_model"**
3. Select the explore **"UNOPS Operations Analytics"**
4. In the explore view, look for saved dashboards on the left sidebar

## Method 3: Direct URL Access

The dashboard ID from your LookML file is: `unops_global_operations`

Try accessing it directly at:
```
https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/dashboards/unops_global_operations
```

## Method 4: Search

1. Use the search bar at the top of Looker
2. Type: "UNOPS Global Operations"
3. Select the dashboard from search results

## If Dashboard Doesn't Appear:

### Check 1: Verify Deploy to Production
- Go to **Develop** menu
- Select your project **"UNOPS Operations Analytics"**
- Make sure you clicked **"Deploy to Production"** after committing
- If not, click the deploy button

### Check 2: Refresh Metadata
- Go to **Admin** > **Settings**
- Scroll to **"Clear Cache & Refresh"**
- Click **"Clear Cache & Refresh"**

### Check 3: Check Model Configuration
- Go to **Develop** menu
- Open your project
- Click on `unops_model.lkml`
- Make sure the file has no errors (green checkmark at top)

## What You Should See:

Once the dashboard loads, you'll see:
- **4 KPI Tiles** at the top:
  - Total Projects (20)
  - Total Budget ($62.3M)
  - Total Beneficiaries (1.4M+)
  - Budget Utilization (~75-80%)

- **7 Visualizations**:
  - Projects by Region (Pie Chart)
  - Budget vs Expenditure by Project Type (Column Chart)
  - Projects by Status (Bar Chart)
  - Top 10 Countries by Beneficiaries (Bar Chart)
  - Budget Trends by Year (Line Chart)

- **3 Filters** at the top:
  - Region
  - Project Type
  - Status

## Next Step: Test Conversational Analytics

Once you can see the dashboard:

1. Look for the **"Ask"** or **"Conversational Analytics"** button/feature in Looker
2. It might be in:
   - Top right corner of the screen
   - In the Explore menu
   - As a separate "Ask a Question" feature

3. Start asking questions like:
   - "How many projects does UNOPS have?"
   - "What is the total budget for infrastructure projects?"
   - "Which region has the most projects?"

**Note**: Conversational Analytics availability depends on your Looker license and instance configuration. If you don't see it, contact your Looker admin.

## Troubleshooting

If the dashboard shows errors:
1. Check that the BigQuery connection `farah-sirk-bq-conn` is active
2. Test the connection in Admin > Connections
3. Verify the service account has access to the `unopsdemo1` dataset
4. Make sure all view files are in the `views/` folder in your Looker project

---

**You're ready to demo! 🚀**
