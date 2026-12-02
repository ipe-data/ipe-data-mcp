#!/bin/sh
# Ipê Data REST API with a free key (create it in your account at https://ipe.com.ai).
# export IPE_API_KEY=ipe_...

# Find a ticker by name
curl -s "https://ipe.com.ai/v1/companies?q=petrobras" -H "X-API-Key: $IPE_API_KEY"

# KPIs from the earnings releases, with page and excerpt
curl -s "https://ipe.com.ai/v1/companies/PETR4/kpis" -H "X-API-Key: $IPE_API_KEY"

# Income statement as filed with the CVM
curl -s "https://ipe.com.ai/v1/companies/VALE3/statements/income" -H "X-API-Key: $IPE_API_KEY"

# IPCA inflation: released vs. Focus expectation
curl -s "https://ipe.com.ai/v1/macro/inflation" -H "X-API-Key: $IPE_API_KEY"
