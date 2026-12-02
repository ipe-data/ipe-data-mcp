"""Latest KPIs of a company from the Ipê Data REST API, each with the release page it came from.

    export IPE_API_KEY=ipe_...      # created in your account at https://ipe.com.ai
    python kpis.py PETR4
"""
import json
import os
import sys
import urllib.request

ticker = sys.argv[1] if len(sys.argv) > 1 else "PETR4"
req = urllib.request.Request(f"https://ipe.com.ai/v1/companies/{ticker}/kpis",
                             headers={"X-API-Key": os.environ["IPE_API_KEY"]})
with urllib.request.urlopen(req) as r:
    data = json.load(r)
print(json.dumps(data, indent=2, ensure_ascii=False)[:4000])
