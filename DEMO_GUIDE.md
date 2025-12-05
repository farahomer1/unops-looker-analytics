# UNOPS Conversational Analytics Demo Guide

## 🎯 Demo Overview
This demo showcases Looker's Conversational Analytics capabilities using UNOPS (United Nations Office for Project Services) operational data.

## 📊 Dataset Summary
- **20 Projects** across Infrastructure, Health, Humanitarian, and Procurement types
- **20 Countries** across Africa, Asia, Middle East, Americas, and Europe
- **10 Funding Sources** including UN agencies and international organizations
- **Budget Range**: $950K - $6.7M per project
- **Total Beneficiaries**: 1.4+ million people
- **Time Period**: 2022-2026

## 🗂️ Setup Complete ✓

### BigQuery
- **Dataset**: `lookerdemo1.unopsdemo1`
- **Tables**: projects, countries, funding_sources, unops_analytics_view

### Looker
- **Instance**: https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/
- **Connection**: farah-sirk-bq-conn
- **Model**: unops_model.lkml
- **Views**: 4 LookML views created
- **Dashboard**: UNOPS Global Operations Overview

### Service Account
- **Email**: sa-looker-sirk@lookerdemo1.iam.gserviceaccount.com
- **Permissions**: BigQuery Data Viewer + Job User

## 📝 Demo Steps

### Step 1: Import Looker Artifacts (5 minutes)
1. Go to your Looker instance: https://ef6535a1-7e98-4c81-9515-25241e31cea8.looker.app/
2. Create a new project called "UNOPS Operations Analytics"
3. Import the following files from `/home/user/lookerdemo/looker/`:
   - `unops_model.lkml`
   - `views/unops_analytics_view.view.lkml`
   - `views/unops_projects.view.lkml`
   - `views/unops_countries.view.lkml`
   - `views/unops_funding_sources.view.lkml`
   - `unops_dashboard.dashboard.lookml`
4. Commit changes to production

### Step 2: Verify Connection (2 minutes)
1. Navigate to Admin > Connections
2. Verify "farah-sirk-bq-conn" is connected
3. Test the connection
4. Navigate to the UNOPS model and run a test query

### Step 3: Open Dashboard (1 minute)
1. Go to Dashboards
2. Open "UNOPS Global Operations Overview"
3. Verify all visualizations load correctly

### Step 4: Demonstrate Conversational Analytics (10-15 minutes)

## 💬 Conversational Analytics Questions

### Basic Questions (Start Here)
These questions will help you demonstrate fundamental capabilities:

1. **"How many projects does UNOPS have?"**
   - Expected Answer: 20 projects
   - Shows: Simple count aggregation

2. **"What is the total budget?"**
   - Expected Answer: ~$62.3 million
   - Shows: Sum aggregation

3. **"Show me total beneficiaries"**
   - Expected Answer: ~1.4 million beneficiaries
   - Shows: Impact metrics

### Geographic Questions
4. **"Which region has the most projects?"**
   - Expected Answer: Africa (8 projects)
   - Shows: Geographic analysis

5. **"Show me all projects in Africa"**
   - Expected Answer: List of 8 African projects
   - Shows: Filtering by dimension

6. **"What countries have projects with budgets over 5 million dollars?"**
   - Expected Answer: Ukraine, South Sudan, Jordan, Iraq
   - Shows: Complex filtering

### Financial Analysis Questions
7. **"What is the total budget for infrastructure projects?"**
   - Expected Answer: ~$34.6 million
   - Shows: Filtering + aggregation

8. **"Compare budget and expenditure by project type"**
   - Expected Answer: Table/chart showing 4 project types with budget vs expenditure
   - Shows: Comparative analysis

9. **"Which projects are over budget?"**
   - Expected Answer: Ukraine Emergency Housing (potentially)
   - Shows: Calculated field filtering

10. **"Show me the average budget utilization percentage"**
    - Expected Answer: ~75-80%
    - Shows: Percentage calculations

### Impact & SDG Questions
11. **"Which countries have the most beneficiaries?"**
    - Expected Answer: Nigeria (178K), Democratic Republic of Congo (156K), Afghanistan (125K)
    - Shows: Ranking and sorting

12. **"Show me projects aligned with SDG 3 (Good Health)"**
    - Expected Answer: 3 health-related projects
    - Shows: Text filtering on SDG goals

13. **"What is the total number of beneficiaries in Asia?"**
    - Expected Answer: ~390,000 beneficiaries
    - Shows: Regional filtering + aggregation

### Funding Source Questions
14. **"Which funding source contributes the most?"**
    - Expected Answer: UNHCR ($13.9M)
    - Shows: Sorting by contribution

15. **"Show me all projects funded by UNICEF"**
    - Expected Answer: 3 projects (Yemen, Syria, Uganda)
    - Shows: Filtering by funding source

### Trend Analysis Questions
16. **"Compare project spending between 2023 and 2024"**
    - Expected Answer: Year-over-year comparison
    - Shows: Time-based analysis

17. **"Show me infrastructure projects started in 2023"**
    - Expected Answer: Multiple infrastructure projects
    - Shows: Date filtering + type filtering

### Complex/Advanced Questions
18. **"What is the average cost per beneficiary for health projects?"**
    - Expected Answer: Calculated metric
    - Shows: Derived calculations

19. **"Show me active projects in the Middle East with budgets over 3 million"**
    - Expected Answer: Iraq Water Treatment Plant, Jordan Refugee Camp, Palestine Water Infrastructure
    - Shows: Multiple filters (region, status, budget threshold)

20. **"Which project type has the highest budget utilization rate?"**
    - Expected Answer: Procurement (~99%)
    - Shows: Aggregation by category with calculated field

## 🎤 Demo Script

### Introduction (2 minutes)
"Today I'll demonstrate Looker's Conversational Analytics feature using realistic UNOPS operational data. UNOPS manages infrastructure, humanitarian, health, and procurement projects globally. Let's see how business users can get insights without writing SQL or building dashboards."

### Dashboard Overview (2 minutes)
"First, let me show you our UNOPS Global Operations dashboard. We can see:
- 20 active projects across multiple regions
- $62+ million in total budget
- 1.4 million beneficiaries reached
- Projects distributed across Africa, Asia, Middle East, Americas, and Europe"

### Conversational Analytics Demo (8-10 minutes)
"Now, let's use Conversational Analytics. Instead of building queries or reports, I can simply ask questions in natural language."

**Start Simple:**
- Ask: "How many projects does UNOPS have?"
- Explain: "The AI understands I'm asking for a count."

**Geographic Analysis:**
- Ask: "Which region has the most projects?"
- Ask: "Show me all projects in Africa"
- Explain: "I can filter and explore specific regions."

**Financial Deep Dive:**
- Ask: "What is the total budget for infrastructure projects?"
- Ask: "Compare budget and expenditure by project type"
- Explain: "Complex comparative analysis without building charts."

**Impact Metrics:**
- Ask: "Which countries have the most beneficiaries?"
- Explain: "Understanding social impact is critical for UNOPS."

**Complex Questions:**
- Ask: "Show me active projects in the Middle East with budgets over 3 million"
- Explain: "Multiple filters applied instantly - region, status, and budget threshold."

### Key Talking Points
✅ **No SQL Required**: Business users get insights without technical knowledge
✅ **Natural Language**: Ask questions as you would to a colleague
✅ **Instant Results**: Real-time analysis of your data
✅ **Governed Data**: Still using your secure, governed Looker semantic layer
✅ **Follow-up Questions**: Can refine and drill deeper based on results

## 🔧 Troubleshooting

### If Conversational Analytics isn't available:
1. Check that you have Looker Enterprise or Looker Core licenses
2. Ensure AI/ML features are enabled in your instance
3. Contact your Looker admin to enable Conversational Analytics

### If queries don't work:
1. Verify the model is in production
2. Check that explores are accessible
3. Ensure field names match the semantic layer

### If connection fails:
1. Test the BigQuery connection in Looker Admin
2. Verify service account has proper permissions
3. Check that dataset and tables exist in BigQuery

## 📚 Additional Resources

### Files Created:
- **BigQuery SQL**: `/home/user/lookerdemo/bigquery/unops_*.sql`
- **Looker Model**: `/home/user/lookerdemo/looker/unops_model.lkml`
- **Looker Views**: `/home/user/lookerdemo/looker/views/unops_*.view.lkml`
- **Dashboard**: `/home/user/lookerdemo/looker/unops_dashboard.dashboard.lookml`

### Next Steps After Demo:
1. Customize questions based on customer feedback
2. Add more specific UNOPS use cases
3. Integrate with customer's actual data sources
4. Set up scheduled reports and alerts

## 🎉 Demo Success Checklist
- [ ] Looker instance accessible
- [ ] Project created and files imported
- [ ] Dashboard loads correctly
- [ ] Can run at least 5 conversational queries successfully
- [ ] Prepared to explain benefits vs traditional BI
- [ ] Ready to discuss implementation timeline

---

**Good luck with your demo! 🚀**

For questions or issues, refer to:
- Looker Documentation: https://cloud.google.com/looker/docs
- Conversational Analytics Guide: https://cloud.google.com/looker/docs/conversational-analytics
