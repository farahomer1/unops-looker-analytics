# Quick Dashboard Build Guide - Option 3

## Step-by-Step: Create Your UNOPS Dashboard in 10 Minutes

### Prerequisites
1. Go to: https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/
2. Click **"Explore"** → **"unops_model"** → **"UNOPS Operations Analytics"**

---

## Tile 1: Total Projects Count (Single Value)

**Fields to Add:**
- Measures: `Unops Analytics View > Count`

**Steps:**
1. Click on **"Count"** (under Measures section on the left)
2. Click **"Run"** button
3. You should see: **20**
4. Click the **gear icon (⚙️)** at the top
5. Select **"Save"** → **"To a new dashboard"**
6. Name the dashboard: **"UNOPS Operations Dashboard"**
7. Name the tile: **"Total Projects"**
8. Click **"Save"**

---

## Tile 2: Total Budget (Single Value)

**Fields to Add:**
- Measures: `Unops Analytics View > Total Budget`

**Steps:**
1. Clear previous query (click the X next to Count, or start a new Explore)
2. Click on **"Total Budget"** (under Measures)
3. Click **"Run"**
4. You should see: **~$62.3M**
5. Click gear icon → **"Save"** → **"To an existing dashboard"**
6. Select **"UNOPS Operations Dashboard"**
7. Name tile: **"Total Budget"**
8. Click **"Save"**

---

## Tile 3: Total Beneficiaries (Single Value)

**Fields to Add:**
- Measures: `Unops Analytics View > Total Beneficiaries`

**Steps:**
1. Start new query
2. Click **"Total Beneficiaries"** (under Measures)
3. Click **"Run"**
4. You should see: **~1.4M**
5. Save to **"UNOPS Operations Dashboard"**
6. Name: **"Total Beneficiaries"**

---

## Tile 4: Average Budget Utilization (Single Value)

**Fields to Add:**
- Measures: `Unops Analytics View > Average Budget Utilization`

**Steps:**
1. Start new query
2. Click **"Average Budget Utilization"** (under Measures)
3. Click **"Run"**
4. You should see: **~75-80%**
5. Save to **"UNOPS Operations Dashboard"**
6. Name: **"Average Budget Utilization"**

---

## Tile 5: Projects by Region (Pie Chart)

**Fields to Add:**
- Dimensions: `Unops Analytics View > Region`
- Measures: `Unops Analytics View > Count`

**Steps:**
1. Start new query
2. Click **"Region"** (under Dimensions)
3. Click **"Count"** (under Measures)
4. Click **"Run"**
5. In the visualization picker (above the data), select **"Pie"** chart
6. Save to **"UNOPS Operations Dashboard"**
7. Name: **"Projects by Region"**

---

## Tile 6: Budget vs Expenditure by Project Type (Column Chart)

**Fields to Add:**
- Dimensions: `Unops Analytics View > Project Type`
- Measures: `Unops Analytics View > Total Budget`
- Measures: `Unops Analytics View > Total Expenditure`

**Steps:**
1. Start new query
2. Click **"Project Type"** (under Dimensions)
3. Click **"Total Budget"** (under Measures)
4. Click **"Total Expenditure"** (under Measures)
5. Click **"Run"**
6. Select **"Column"** chart from visualization picker
7. Save to **"UNOPS Operations Dashboard"**
8. Name: **"Budget vs Expenditure by Project Type"**

---

## Tile 7: Top Countries by Beneficiaries (Bar Chart)

**Fields to Add:**
- Dimensions: `Unops Analytics View > Country Name`
- Measures: `Unops Analytics View > Total Beneficiaries`

**Steps:**
1. Start new query
2. Click **"Country Name"** (under Dimensions)
3. Click **"Total Beneficiaries"** (under Measures)
4. Click **"Run"**
5. Click **"Sort"** icon and sort by Total Beneficiaries descending
6. In **Row Limit** field (bottom left), set to **10**
7. Select **"Bar"** chart from visualization picker
8. Save to **"UNOPS Operations Dashboard"**
9. Name: **"Top 10 Countries by Beneficiaries"**

---

## Tile 8: Projects by Status (Bar Chart)

**Fields to Add:**
- Dimensions: `Unops Analytics View > Status`
- Measures: `Unops Analytics View > Count`

**Steps:**
1. Start new query
2. Click **"Status"** (under Dimensions)
3. Click **"Count"** (under Measures)
4. Click **"Run"**
5. Select **"Bar"** chart
6. Save to **"UNOPS Operations Dashboard"**
7. Name: **"Projects by Status"**

---

## View Your Dashboard

1. Click **"Browse"** in top navigation
2. Click **"All Folders"** or **"My Folders"**
3. Find and click **"UNOPS Operations Dashboard"**
4. You should see all your tiles!

---

## Quick Reference: Field Locations

All fields are under **"Unops Analytics View"** in the left sidebar:

### Key Dimensions (Blue icons):
- Region
- Project Type
- Status
- Country Name
- Project Name
- Funding Source

### Key Measures (Orange icons):
- Count
- Total Budget
- Total Expenditure
- Total Beneficiaries
- Average Budget Utilization
- Average Cost Per Beneficiary

---

## Tips:

1. **After creating each tile**, you can edit it by clicking the **3-dot menu** on the tile
2. **Rearrange tiles** by clicking "Edit Dashboard" and dragging them
3. **Add filters** by clicking "Edit Dashboard" → "Add Filter" → Select fields like Region, Project Type, Status

---

## Next: Test Conversational Analytics

Once your dashboard is created:

1. Look for an **"Ask"** button in Looker (top right or in menu)
2. If available, try asking:
   - "How many projects does UNOPS have?"
   - "What is the total budget for infrastructure projects?"
   - "Which region has the most projects?"

**Good luck with your demo! 🚀**
