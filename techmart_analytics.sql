-- =================================================================
-- 🎯 مشروع التخرج والتحليل التجاري: شركة TechMart للتجزئة الإلكترونية
-- القضية: انخفاض المبيعات 15% وارتفاع التخلي عن سلة التسوق إلى 68%
-- إعداد: وائل يوسف (Senior Business Analyst & Commercial Auditor)
-- =================================================================

CREATE DATABASE IF NOT EXISTS techmart_db;
USE techmart_db;

-- 1. جدول مراحل قمع المبيعات (Funnel Stages Reference)
CREATE TABLE IF NOT EXISTS techmart_funnel_stages (
    stage_id INT PRIMARY KEY,
    stage_name VARCHAR(50) NOT NULL,
    stage_order INT NOT NULL
);

INSERT IGNORE INTO techmart_funnel_stages (stage_id, stage_name, stage_order) VALUES
(1, 'Product Page View', 1),
(2, 'Add to Cart', 2),
(3, 'Initiate Checkout', 3),
(4, 'Shipping Information', 4),
(5, 'Payment Method Selection', 5),
(6, 'Order Completed (Purchase)', 6);

-- 2. جدول سجلات الجلسات وسلة التسوق (E-Commerce Sessions & Checkout Logs)
CREATE TABLE IF NOT EXISTS techmart_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(50) NOT NULL,
    session_date DATE NOT NULL,
    traffic_channel VARCHAR(50) NOT NULL, -- (Organic, Paid Ads, Social, Direct, Email)
    device_type VARCHAR(20) NOT NULL,      -- (Mobile, Desktop, Tablet)
    region VARCHAR(50) NOT NULL,           -- (Egypt, KSA, UAE, USA)
    cart_value DECIMAL(10, 2) DEFAULT 0.00,
    shipping_fee DECIMAL(10, 2) DEFAULT 0.00,
    payment_method VARCHAR(50) NULL,       -- (Credit Card, COD, PayPal, Apple Pay, Fawry)
    highest_stage_reached INT NOT NULL,    -- (1 to 6)
    is_abandoned BOOLEAN GENERATED ALWAYS AS (highest_stage_reached < 6 AND highest_stage_reached >= 2) STORED,
    abandonment_reason VARCHAR(100) NULL,  -- (Shipping Cost Surprise, Complex Registration, Payment Gateway Error, Browsing/Comparison)
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- إدراج بيانات عينات واقعية للتحليل (Realistic Sample Data)
INSERT INTO techmart_sessions (user_id, session_date, traffic_channel, device_type, region, cart_value, shipping_fee, payment_method, highest_stage_reached, abandonment_reason) VALUES
('USR_101', '2026-08-01', 'Paid Ads', 'Mobile', 'Egypt', 850.00, 95.00, 'COD', 4, 'Shipping Cost Surprise'),
('USR_102', '2026-08-01', 'Social', 'Mobile', 'Egypt', 450.00, 80.00, NULL, 2, 'Browsing/Comparison'),
('USR_103', '2026-08-01', 'Organic', 'Desktop', 'KSA', 350.00, 0.00, 'Credit Card', 6, NULL),
('USR_104', '2026-08-01', 'Paid Ads', 'Mobile', 'Egypt', 1200.00, 110.00, 'COD', 4, 'Shipping Cost Surprise'),
('USR_105', '2026-08-02', 'Social', 'Mobile', 'UAE', 80.00, 25.00, 'Credit Card', 5, 'Payment Gateway Error'),
('USR_106', '2026-08-02', 'Direct', 'Desktop', 'USA', 150.00, 0.00, 'PayPal', 6, NULL),
('USR_107', '2026-08-02', 'Paid Ads', 'Mobile', 'Egypt', 920.00, 90.00, NULL, 3, 'Complex Registration'),
('USR_108', '2026-08-02', 'Social', 'Mobile', 'Egypt', 610.00, 85.00, 'COD', 4, 'Shipping Cost Surprise'),
('USR_109', '2026-08-03', 'Paid Ads', 'Mobile', 'KSA', 420.00, 40.00, 'Apple Pay', 6, NULL),
('USR_110', '2026-08-03', 'Organic', 'Mobile', 'Egypt', 1350.00, 100.00, 'COD', 4, 'Shipping Cost Surprise'),
('USR_111', '2026-08-03', 'Social', 'Mobile', 'Egypt', 550.00, 85.00, NULL, 2, 'Browsing/Comparison'),
('USR_112', '2026-08-03', 'Paid Ads', 'Mobile', 'Egypt', 780.00, 90.00, 'COD', 4, 'Shipping Cost Surprise'),
('USR_113', '2026-08-04', 'Email', 'Desktop', 'UAE', 210.00, 0.00, 'Credit Card', 6, NULL),
('USR_114', '2026-08-04', 'Paid Ads', 'Mobile', 'Egypt', 990.00, 95.00, NULL, 3, 'Complex Registration'),
('USR_115', '2026-08-04', 'Social', 'Mobile', 'Egypt', 1450.00, 120.00, 'COD', 5, 'Payment Gateway Error');

-- =================================================================
-- 📊 استعلامات تحليل الأعمال لكشف الأسباب الجذرية (BA Diagnostic Queries)
-- =================================================================

-- استعلام 1: حساب معدل التخلي العام عن سلة التسوق (Overall Cart Abandonment Rate)
CREATE OR REPLACE VIEW v_techmart_cart_abandonment_summary AS
SELECT 
    COUNT(*) AS total_sessions,
    SUM(CASE WHEN highest_stage_reached >= 2 THEN 1 ELSE 0 END) AS total_carts_created,
    SUM(CASE WHEN highest_stage_reached = 6 THEN 1 ELSE 0 END) AS completed_orders,
    SUM(CASE WHEN is_abandoned = 1 THEN 1 ELSE 0 END) AS abandoned_carts,
    ROUND(
        (SUM(CASE WHEN is_abandoned = 1 THEN 1 ELSE 0 END) / 
         SUM(CASE WHEN highest_stage_reached >= 2 THEN 1 ELSE 0 END)) * 100, 2
    ) AS cart_abandonment_rate_pct,
    ROUND(SUM(CASE WHEN is_abandoned = 1 THEN cart_value ELSE 0 END), 2) AS total_lost_revenue_potential
FROM techmart_sessions;

-- استعلام 2: تحليل نسبة التسرب عند كل خطوة من خطوات الدفع (Step-by-Step Funnel Drop-off)
CREATE OR REPLACE VIEW v_techmart_funnel_dropoff_breakdown AS
SELECT 
    f.stage_name,
    COUNT(s.session_id) AS visitors_reached_stage,
    ROUND(
        (COUNT(s.session_id) / (SELECT COUNT(*) FROM techmart_sessions)) * 100, 2
    ) AS conversion_rate_from_total_pct
FROM techmart_funnel_stages f
LEFT JOIN techmart_sessions s ON s.highest_stage_reached >= f.stage_id
GROUP BY f.stage_id, f.stage_name, f.stage_order
ORDER BY f.stage_order;

-- استعلام 3: تصنيف الأسباب الرئيسية لترك السلة بالأرقام الملموسة (Abandonment Root Cause Analysis)
CREATE OR REPLACE VIEW v_techmart_root_cause_analysis AS
SELECT 
    COALESCE(abandonment_reason, 'Completed / No Issue') AS root_cause,
    COUNT(*) AS incident_count,
    ROUND((COUNT(*) / (SELECT COUNT(*) FROM techmart_sessions WHERE is_abandoned = 1)) * 100, 2) AS percentage_of_abandonment,
    ROUND(SUM(cart_value), 2) AS lost_revenue_amount
FROM techmart_sessions
WHERE is_abandoned = 1
GROUP BY abandonment_reason
ORDER BY lost_revenue_amount DESC;
