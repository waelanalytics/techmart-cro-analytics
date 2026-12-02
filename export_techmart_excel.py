import pymysql
import json
import openpyxl
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side

def export_techmart_data():
    with open('config.json', 'r', encoding='utf-8') as f:
        cfg = json.load(f)['db']
    cfg['database'] = 'techmart_db'
    
    conn = pymysql.connect(**cfg)
    cur = conn.cursor(pymysql.cursors.DictCursor)
    
    # 1. Fetch Sessions Data
    cur.execute("SELECT session_id, user_id, session_date, traffic_channel, device_type, region, cart_value, shipping_fee, payment_method, highest_stage_reached, is_abandoned, abandonment_reason FROM techmart_sessions ORDER BY session_id ASC;")
    sessions = cur.fetchall()
    
    # 2. Fetch Funnel Stages
    cur.execute("SELECT stage_id, stage_name, stage_order FROM techmart_funnel_stages ORDER BY stage_order ASC;")
    stages = cur.fetchall()
    
    wb = openpyxl.Workbook()
    
    # Sheet 1: Sessions
    ws1 = wb.active
    ws1.title = "TechMart_Sessions"
    
    headers1 = ["Session ID", "User ID", "Date", "Traffic Channel", "Device", "Region", "Cart Value ($)", "Shipping Fee ($)", "Payment Method", "Highest Stage", "Is Abandoned", "Abandonment Reason"]
    
    header_fill = PatternFill(start_color="0D47A1", end_color="0D47A1", fill_type="solid")
    header_font = Font(name="Calibri", size=11, bold=True, color="FFFFFF")
    thin_border = Border(left=Side(style='thin', color='D0D0D0'), right=Side(style='thin', color='D0D0D0'), top=Side(style='thin', color='D0D0D0'), bottom=Side(style='thin', color='D0D0D0'))
    
    ws1.append(headers1)
    for cell in ws1[1]:
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal="center", vertical="center")
        
    for s in sessions:
        ws1.append([
            s['session_id'], s['user_id'], str(s['session_date']), s['traffic_channel'], s['device_type'], s['region'],
            float(s['cart_value']), float(s['shipping_fee']), s['payment_method'] or 'N/A', s['highest_stage_reached'],
            "Yes" if s['is_abandoned'] else "No", s['abandonment_reason'] or 'Completed'
        ])
        
    for row in ws1.iter_rows(min_row=2, max_row=ws1.max_row, min_col=1, max_col=ws1.max_column):
        for cell in row:
            cell.border = thin_border
            cell.alignment = Alignment(vertical="center")
            
    for col in ws1.columns:
        max_len = max(len(str(cell.value or '')) for cell in col)
        col_letter = openpyxl.utils.get_column_letter(col[0].column)
        ws1.column_dimensions[col_letter].width = max(max_len + 3, 12)
        
    # Sheet 2: Funnel Stages
    ws2 = wb.create_sheet(title="Funnel_Stages")
    ws2.append(["Stage ID", "Stage Name", "Stage Order"])
    for cell in ws2[1]:
        cell.fill = header_fill
        cell.font = header_font
        cell.alignment = Alignment(horizontal="center", vertical="center")
    for stg in stages:
        ws2.append([stg['stage_id'], stg['stage_name'], stg['stage_order']])
        
    excel_path = r"d:\Kolomotah_Project\techmart_project\techmart_funnel_data.xlsx"
    wb.save(excel_path)
    print("TECHMART_EXCEL_DATA_EXPORTED:", excel_path)

if __name__ == '__main__':
    export_techmart_data()
