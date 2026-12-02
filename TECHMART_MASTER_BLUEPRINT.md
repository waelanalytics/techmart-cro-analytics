# 📘 الوثيقة الشاملة والملخص التنفيذي لمشروع TechMart CRO
## (Master Architectural Blueprint: TechMart E-Commerce Sales Recovery & CRO)

**إعداد وتصميم:** وائل يوسف (Senior Business Analyst & Commercial Auditor)  
**تاريخ الاعتماد والتحديث:** سبتمبر 2026  
**مسار المجلد:** `d:\Kolomotah_Project\techmart_project\`  

---

## 📌 1. الهدف والرؤية التجارية للمشروع (Business Purpose)
تشخيص وعلاج أسباب انخفاض مبيعات شركة **TechMart** بنسبة 15% وارتفاع التخلي عن سلة التسوق إلى **73.3%**، وبناء حل هندسي وتجاري متكامل يجمع بين **قواعد بيانات SQL، لوحات قيادة Power BI، وثيقة BRD رسمية، وأتمتة n8n و Gemini AI** لاستعادة **105,000$ سنوياً**.

---

## 📂 2. فهرس ملفات ومكونات المشروع في هذا المجلد:

| الملف / الأداة | دوره الفني والتحليلي في المشروع |
| :--- | :--- |
| **`techmart_analytics.sql`** | سكريبت قاعدة بيانات `techmart_db` ومناظير التحليل التشخيصي `v_techmart_cart_abandonment_summary` و `v_techmart_root_cause_analysis`. |
| **`techmart_funnel_data.xlsx`** | ملف بيانات الجلسات وسلات التسوق المهيكل والمنسق المستخدم كمصدر بيانات مباشر لـ Power BI. |
| **`TechMart_Funnel_Analytics.pbix`** | ملف تقرير Power BI التفاعلي المكتمل المحتوي على 5 مخططات ومعادلات DAX لمعدل التحويل والهروب. |
| **`techmart_funnel_dashboard.jpg`** | الصورة البصرية للتصميم التنفيذي المظلم (Dark UI Mockup) للداشبورد المرفقة مع المنشور والـ Portfolio. |
| **`BRD_TechMart_CRO_Optimization.md`** | وثيقة متطلبات الأعمال وإعادة هندسة العمليات (BPMN AS-IS vs TO-BE) المعتمدة دولياً. |
| **`techmart_cart_recovery_workflow.json`** | مسار أتمتة n8n مع Gemini AI لاستعادة السلات المتروكة وإرسال التنبيهات لتليجرام. |
| **`LinkedIn_TechMart_CaseStudy_Post.md`** | النص الإعلاني الاحترافي المكتوب بالإنجليزية الجاهز للنشر على LinkedIn. |
| **`TechMart_BA_Investigation_Report.md`** | تقرير الفحص والتدقيق التشخيصي للأسباب الجذرية (RCA). |
| **`TechMart_PowerBI_Dashboard_Guide.md`** | دليل بناء الداشبورد وشرح كافة معادلات الـ DAX. |

---

## 🎯 3. التلخيص السريع للأرقام للمقابلات (Quick Interview Elevator Pitch):
* **المشكلة:** هروب 73.3% من الزوار وخسارة 9,230$ في عينة صغيرة.
* **السبب الجذري #1:** مفاجأة مصاريف الشحن بنسبة 45.45% (خسارة 4,790$).
* **الحل المنفذ:** 1-Click Guest Checkout + عداد الشحن المجاني + أتمتة رسائل الاسترجاع عبر n8n و Gemini AI.
* **العائد المالي:** خفض التخلي إلى أقل من 45% واستعادة 105,000$ سنوياً بعائد يفوق 2,000% ROI!
