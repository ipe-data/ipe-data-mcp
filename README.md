# Ipê Data — MCP server for Brazilian listed companies (B3)

[![mcptry](https://mcptry.com/badge/ai.com.ipe/ipe-data)](https://mcptry.com/servers/ai.com.ipe/ipe-data)

**Ipê Data** connects AI assistants to sourced data on companies listed on the Brazilian stock exchange (B3), built from public filings. It is a hosted, read-only remote MCP server — nothing to install.

```
https://ipe.com.ai/mcp
```

Streamable HTTP · OAuth 2.0 sign-in with an Ipê account (a free account works) · [Full documentation](https://ipe.com.ai/docs/mcp) · Listed in the [official MCP Registry](https://registry.modelcontextprotocol.io) as `ai.com.ipe/ipe-data`

## What you get

- **Operating KPIs from earnings releases**, checked number by number — production, adjusted EBITDA, delinquency, net debt, same-store sales... Every value comes with its period and **the page and excerpt of the release it came from**. A value under review is returned without a number.
- **Financial statements** as filed with the CVM (Brazil's securities regulator): income statement, balance sheet, cash flow.
- **Indicators computed from the statements**: margins, ROE, ROIC, net debt/EBITDA, payout, growth — each with its formula.
- **Company guidance** and how past guidance compared with actual results.
- **Earnings call excerpts**, searchable (Portuguese).
- **Who holds a stock**: equity portfolios of Brazilian fund managers and ETFs.
- **Material facts and notices**, the **earnings calendar** (company-announced dates kept separate from Ipê's estimates), **insider trades** by group and **buyback programs**, **control and management**.
- **Macro**: Selic, IPCA vs. Focus expectations, IPCA breakdown, Tesouro Direto yields, U.S. CPI and jobs data, and the calendar of releases and rate decisions.

The Ipê website also covers 45 U.S. companies that trade in Brazil as BDRs (KPIs from their 8-K and 10-Q filings, statements from the SEC) at [ipe.com.ai/eua](https://ipe.com.ai/eua); they are not yet available through the MCP server or the API.

Ipê reports what the documents say. Missing means not available in the filings — Ipê does not guess or estimate. **Not investment advice.**

## Connect

| Assistant | How |
| --- | --- |
| Claude | Settings → Connectors → *Add custom connector* → paste the address and sign in |
| ChatGPT | Settings → Apps and connectors → enable developer mode (Advanced) → create a connector with the address, OAuth |
| Cursor | Settings → MCP → add a remote server with the address (or the *Add to Cursor* button on [ipe.com.ai](https://ipe.com.ai)) |
| VS Code (Copilot) | Run `MCP: Add Server` → HTTP → paste the address (or the *Add to VS Code* button on [ipe.com.ai](https://ipe.com.ai)) |
| Gemini CLI | `gemini mcp add --transport http ipe https://ipe.com.ai/mcp` |
| Grok | grok.com/connectors → *Add a custom connector* → paste the address |

The first call opens the Ipê sign-in page in your browser. All tools are read-only, and the connector receives only the arguments of each call (for example a ticker), never your conversation.

## Try asking

- *How did Petrobras's oil production change over the last four quarters? Cite the release pages.*
- *Compare Itaú and Bradesco delinquency over the last four quarters.*
- *Which fund managers hold the most WEG shares, and how did their positions change?*
- *When do the big banks report next, and which dates were announced by the companies?*
- *What was the latest IPCA print versus the Focus expectation?*

## Tools

| Area | Tools |
| --- | --- |
| Companies | `search_companies`, `get_company`, `get_kpis`, `get_statement`, `get_indicators`, `chart_image` |
| Guidance and calls | `get_guidance`, `list_calls`, `search_calls` |
| Funds | `get_holders`, `search_managers`, `get_manager_portfolio`, `search_etfs`, `get_etf_holdings`, `find_etfs_with_foreign_stock` |
| Filings and calendar | `get_announcements`, `latest_announcements`, `get_earnings_dates`, `earnings_calendar` |
| Insiders and control | `get_insider_trades`, `insider_activity`, `open_buybacks`, `get_control` |
| Macro | `macro_overview`, `get_macro_series`, `inflation_vs_expectation`, `treasury_yields`, `macro_calendar` |
| Account | `get_usage` |

What each tool returns, field by field: [ipe.com.ai/docs/mcp](https://ipe.com.ai/docs/mcp).

## Plans

- **Free**: every company, the latest quarter of KPIs, the 4 latest quarters and the latest closed year of indicators, the largest holders and positions, statements, material facts, calendar and macro. 1,000 calls a month.
- **Paid**: full history, full portfolios, guidance, insiders and control. 10,000 calls a month.

When a limit applies, the answer says so and returns no estimate. Plans: [ipe.com.ai](https://ipe.com.ai).

## REST API

The same data is available over HTTP. A free API key (created in your account on ipe.com.ai) opens 20 large companies in full, company search and all macro data — see [examples/](examples/). Interactive docs: [ipe.com.ai/v1/docs](https://ipe.com.ai/v1/docs). For full-base access, see [ipe.com.ai/dados](https://ipe.com.ai/dados).

## Sources

Company earnings releases, CVM filings, the Central Bank of Brazil (SGS, Focus), IBGE, Tesouro Direto, U.S. BLS and BEA, and fund filings. Fund and ETF portfolios can be months old; every position carries its month.

---

## Em português

O **Ipê Data** liga assistentes de IA aos dados das empresas da B3, tirados de documentos públicos: os KPIs dos releases conferidos número a número, com a página e o trecho de onde saiu cada um; as demonstrações da CVM e os indicadores calculados delas; projeções, teleconferências, carteiras de gestoras e ETFs, fatos relevantes, agenda de resultados, insiders, controle e macro. O site também tem 45 empresas americanas com BDR (ipe.com.ai/eua), que ainda não saem pelo MCP nem pela API. Endereço: `https://ipe.com.ai/mcp`, login com a conta do Ipê (a grátis basta). Dados de documentos públicos, não é recomendação de investimento.

## License and contact

The examples in this repository are MIT-licensed. The data is provided under the [Ipê terms](https://ipe.com.ai/termos); [privacy policy](https://ipe.com.ai/privacidade). Contact: contato@ipe.com.ai.
