import zipfile
import json
import os

def check_pbix():
    pbix_path = r"d:\Kolomotah_Project\techmart_project\TechMart_Funnel_Analytics.pbix"
    with zipfile.ZipFile(pbix_path, 'r') as z:
        for n in sorted(z.namelist()):
            if n.endswith('visual.json'):
                content = z.read(n).decode('utf-8', errors='ignore')
                data = json.loads(content)
                v = data.get('visual', {})
                vtype = v.get('visualType')
                roles = v.get('query', {}).get('queryState', {})
                print(f"=== Visual: {vtype} ===")
                for role_name, role_data in roles.items():
                    projections = role_data.get('projections', [])
                    fields = []
                    for p in projections:
                        f = p.get('field', {})
                        prop = f.get('Column', {}).get('Property') or f.get('Measure', {}).get('Property')
                        if not prop and 'Aggregation' in f:
                            agg = f['Aggregation']
                            fn = agg.get('Function', 0)
                            col = agg.get('Expression', {}).get('Column', {}).get('Property', '')
                            prop = f"AggFunc_{fn}({col})"
                        fields.append(str(prop or 'Unknown'))
                    print(f"  Role [{role_name}]: {fields}")

if __name__ == '__main__':
    check_pbix()
