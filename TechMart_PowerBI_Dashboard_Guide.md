# دليل بناء وتصميم لوحة تحكم Power BI لمشروع TechMart
## (Power BI Funnel & Cart Abandonment Implementation Guide)

**المشروع:** TechMart E-Commerce CRO & Funnel Optimization  
**إعداد وتصميم:** وائل يوسف (Senior Business Analyst & BI Architect)  
**الأدوات:** Power BI Desktop + DAX Measures + Excel/MySQL Data Source  

---

## 📌 1. ملفات البيانات والداشبورد المجهزة في المشروع

* 📊 **ملف البيانات المنظم:** [techmart_funnel_data.xlsx](file:///d:/Kolomotah_Project/techmart_project/techmart_funnel_data.xlsx)
* 🖼️ **صورة التصميم التنفيذي المكتمل:** [techmart_funnel_dashboard.jpg](file:///d:/Kolomotah_Project/techmart_project/techmart_funnel_dashboard.jpg)
* 🗄️ **قاعدة بيانات MySQL:** `techmart_db`

---

## 🧮 2. معادلات الـ DAX الأساسية للوحة القيادة (The DAX Formula Blueprint)

يمكنك نسخ ولصق هذه المعادلات مباشرة في Power BI لحساب المؤشرات:

### 1. إجمالي الجلسات (Total Sessions):
```dax
Total Sessions = COUNTROWS(TechMart_Sessions)
```

### 2. عدد السلات المنشأة (Carts Created):
```dax
Carts Created = 
CALCULATE(
    COUNTROWS(TechMart_Sessions),
    TechMart_Sessions[Highest Stage] >= 2
)
```

### 3. الطلبات المكتملة بنجاح (Completed Orders):
```dax
Completed Orders = 
CALCULATE(
    COUNTROWS(TechMart_Sessions),
    TechMart_Sessions[Highest Stage] = 6
)
```

### 4. السلات المتروكة (Abandoned Carts):
```dax
Abandoned Carts = 
CALCULATE(
    COUNTROWS(TechMart_Sessions),
    TechMart_Sessions[Is Abandoned] = "Yes"
)
```

### 5. معدل التخلي عن سلة التسوق (Cart Abandonment Rate %):
```dax
Cart Abandonment Rate % = 
DIVIDE([Abandoned Carts], [Carts Created], 0)
```
*(يتم ضبط تنسيقها في Power BI كنسبة مئوية `Percentage %` لتظهر **73.3%**)*

### 6. معدل التحويل الكلي (Funnel Conversion Rate %):
```dax
Funnel Conversion Rate % = 
DIVIDE([Completed Orders], [Total Sessions], 0)
```
*(تظهر **26.7%**)*

### 7. الإيراد المفقود المحتمل (Total Lost Revenue):
```dax
Total Lost Revenue = 
CALCULATE(
    SUM(TechMart_Sessions[Cart Value ($)]),
    TechMart_Sessions[Is Abandoned] = "Yes"
)
```
*(تظهر **$9,230** باللون الأحمر التنبيهي)*

---

## 🎨 3. الهيكل البصري للوحة التحكم (Dashboard Visual Architecture)

1. **البطاقات التنفيذية العلوية (Top KPI Cards):**
   * بطاقة `Conversion Rate: 26.7%` (باللون الأخضر التيركوازي).
   * بطاقة `Cart Abandonment Rate: 73.3%` (باللون البرتقالي/الأحمر).
   * بطاقة `Total Lost Revenue: $9,230` (باللون الأحمر).
2. **قمع المبيعات التفاعلي (Sales Funnel Visual):**
   * يوضح التدرج من Product View (100%) -> Add to Cart (65%) -> Reach Checkout (40%) -> Purchase (26.7%).
3. **مخطط الأسباب الجذرية (Donut Chart - Root Causes):**
   * إبراز مشكلة **Shipping Cost Surprise (45.5%)** كأكبر متسبب في خسارة المبيعات.
4. **شريط الأجهزة وقنوات التسويق (Device & Channel Bar Chart):**
   * مقارنة نسبة الشراء عبر الهاتف (Mobile) مقابل الكمبيوتر (Desktop).

---

## 💡 4. كيف تستخدم هذا الداشبورد في المقابلات؟

عندما تشارك شاشتك في المقابلة وتفتح هذا الداشبورد:
> *"بدلاً من الاكتفاء بتقديم تقارير نصية، صممت لوحة تحكم تفاعلية في Power BI تتيح للإدارة التنفيذية رؤية أين يتسرب كل دولار، واكتشاف أن 45.5% من العملاء يهربون بسبب عدم وضوح مصاريف الشحن مبكراً، مما ساعدنا في اتخاذ قرار فوري بتقديم شحن مجاني واستعادة 4,790$ من المبيعات المفقودة."*
