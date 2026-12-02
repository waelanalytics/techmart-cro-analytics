# 🛒 TechMart CRO — E-Commerce Conversion Rate Optimization & Cart Recovery Suite

**Architected by:** Wael Yousef Fathy (`waelanalytics`) | *Business Analyst & Data Analyst*  
**Methodology:** BABOK v3 • Root Cause Analysis (RCA) • SQL + Power BI (DAX) + n8n + Gemini AI

---

## 📌 Executive Summary
**TechMart CRO** diagnoses and resolves a **15% revenue drop** driven by a **73.3% shopping cart abandonment rate**.

### 🔴 Root Cause Diagnosis (SQL + BI)
* **#1 Abandonment Driver (45.45%):** Unexpected shipping costs revealed only at final checkout.
* **#2 Abandonment Driver:** Mandatory account creation friction prior to checkout.

### 🟢 Target Solution & Financial Impact
* **1-Click Guest Checkout** + Transparent Free-Shipping Threshold Progress Bar.
* **AI Cart Recovery Workflow:** Automated `n8n` + `Gemini AI` personalized recovery triggers & Telegram operational alerts.
* **Projected Impact:** Lowers cart abandonment below **45%**, recovering **+$105,000/year** (>2,000% ROI).

---

## 📂 Repository Contents

| File | Description |
| :--- | :--- |
| [`BRD_TechMart_CRO_Optimization.md`](BRD_TechMart_CRO_Optimization.md) | Business Requirements Document with BPMN AS-IS vs TO-BE workflows. |
| [`TechMart_BA_Investigation_Report.md`](TechMart_BA_Investigation_Report.md) | Root Cause Analysis (RCA) audit report. |
| [`techmart_analytics.sql`](techmart_analytics.sql) | SQL database schema & diagnostic views (`v_techmart_cart_abandonment_summary`, `v_techmart_root_cause_analysis`). |
| [`TechMart_Funnel_Analytics.pbix`](TechMart_Funnel_Analytics.pbix) | Interactive Power BI report with 5 DAX KPI visualizations. |
| [`techmart_cart_recovery_workflow.json`](techmart_cart_recovery_workflow.json) | Exportable n8n automation workflow integrating Gemini AI. |
| [`TECHMART_MASTER_BLUEPRINT.md`](TECHMART_MASTER_BLUEPRINT.md) | Master architectural blueprint & interview pitch. |

---

## 🖥️ Funnel Analytics Dashboard Preview
![TechMart Funnel Dashboard](techmart_funnel_dashboard.jpg)
