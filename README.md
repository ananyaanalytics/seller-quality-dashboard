# Seller Quality Dashboard | E-commerce Vendor Performance
**By Ananya Mishra | QC Manager**

## 📊 Overview - 1500 Audits | 20 Sellers | FPY 81.93%
![Overview](seller-quality-overview.png)

**KPIs:** Total 1500 | FPY 81.93% | Rejection 18.07% (271) | Price Violations 71 | TAT Breach 8.6%

## 🔍 Investigation - Seller X Category Heatmap
![Investigation](seller-investigation.png)

**Hero Insight:** “Beauty and Home & Living accounted for 16 of SuperCom Net’s 32 rejections (50%).”

## 📈 Key Findings
- **Most Rejected Audits:** SuperCom Net 41.56% vs avg 18.07%
- **Category:** Footwear 55, Home & Living 48 rejections
- **Error Reason:** Mapping 21.03% (57/271) + 49 audits no reason — Data quality gap
- **Custom SQL Quality Score** 100 - Rejection%*1.5 - Live%*3 | Block <60, Preferred >=90

## 🛠️ Tech Stack
**Excel:** Quality Score, Pivot | **SQL:** 8 queries | **Python:** Matplotlib Graphs | **Power BI:** .pbix 

## 📁 Files
- `seller-quality-dataset.xlsx` — 1500 rows
- `seller-quality-analysis.sql` — SQL transformation
- `seller-quality-analysis.ipynb` — Python
- `seller-quality-analysis.pbix` — Power BI

## 💼 Interview Story
I analyzed 1,500 catalog audits across 20 sellers. SuperCom Net had the most rejected audits, with 32 out of 77 rejected (41.56%), compared with 18.07% across all audits. I proposed piloting a category-mapping checklist and requiring a reason for every rejection, then measuring the results after the pilot.
