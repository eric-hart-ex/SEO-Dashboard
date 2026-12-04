# GSC Dashboard

## Windows 一键本地部署（Eric Hart Fork）

> 本项目包含 Next.js 前端和 Flask 后端，不能直接使用 GitHub Pages 完整运行。先在自己的 Windows 电脑上使用，不要将 OAuth 凭据或 API Key 上传公开仓库。

1. 安装 [Node.js LTS](https://nodejs.org/) 与 [Python 3.11](https://www.python.org/downloads/)。安装后重新打开终端。
2. 在 GitHub 仓库点击 **Code → Download ZIP**，解压到如 `D:\\GitHub\\SEO-Dashboard` 的文件夹（也可用 GitHub Desktop Clone）。
3. 双击 `setup-windows.bat`，自动创建 `.venv` 并安装 Python / npm 依赖。首次安装需要网络。
4. 安装成功后，双击 `start-windows.bat`，保留弹出的两个终端窗口。
5. 打开 `http://localhost:3000` 查看前端；`http://localhost:5001/api/status` 检查后端。
6. 前端正常后，再到 Settings 使用自己的 GSC Google OAuth 凭据完成授权。**不要把 `client_secret.json`、`authorizedcreds.dat`、`dashboard_config.json` 或 OpenAI API Key 提交到 GitHub。**

如窗口提示缺少 Node / Python，请先安装相应环境；如有安装错误，将终端错误文字留存以便排查。请勿在未增加身份验证和密钥隔离的情况下把 Flask 后台公开部署。

---


A full-featured Google Search Console analytics dashboard built with Next.js and a Flask backend. Provides traffic analysis, keyword insights, URL inspection, sitemap management, and AI-powered analysis.

![Next.js](https://img.shields.io/badge/Next.js-15.3-black)
![Flask](https://img.shields.io/badge/Flask-2.3-green)
![Chart.js](https://img.shields.io/badge/Chart.js-4.4-blue)
![TypeScript](https://img.shields.io/badge/TypeScript-5-blue)

## Features

### Traffic Performance
- Daily clicks, impressions, CTR, and average position charts
- Query, page, and country breakdowns with sortable/filterable tables
- Device filtering (desktop, mobile, tablet)
- Date range presets (7 days to 16 months)
- CSV export for daily data and query data
- Google Algorithm Update annotations on charts (toggle on/off)
- AI-powered daily and query insights via OpenAI

### Sites Overview
- Multi-site comparison dashboard
- Up to 6 sites displayed simultaneously
- Configurable time period and device filters

### Correlation Matrix
- Scatter plot correlation matrix for clicks, impressions, CTR, and position
- Visual analysis of metric relationships across queries

### Traffic Insights (Winners & Losers)
- Compare keyword and URL performance between two dates
- Top 20 winners (growth in clicks) and top 20 losers (decline in clicks)
- Horizontal bar chart showing keyword contribution to click change
- Date range presets: 30 days, 3 months, 6 months, 9 months, 12 months, custom
- Accounts for 3-day GSC API data lag

### URL Inspection
- Inspect any URL's index status in Google Search Console
- View coverage state, crawl details, mobile usability, and rich results

### Sitemap Management
- List all sitemaps for a site
- Submit new sitemaps
- Delete existing sitemaps
- View sitemap details and URL counts

### Trends Analysis
- Overlay GSC click traffic with Google Trends search interest on a dual-axis chart
- Identify whether traffic changes are demand-driven (seasonal) or structural (site problem)
- Configurable per-analysis: site, date range, URL filter, query filter, device, country, top-N queries, Trends geo, and time resolution (day / week / month)
- Google Algorithm Update annotations (core = orange, spam = purple, Discover = green) to correlate ranking changes with known updates
- AI-powered diagnosis using GPT-4o — reads the chart pattern and applies a three-scenario framework:
  - Both lines fall together → seasonal demand drop, probably fine
  - Traffic falls, Trends flat or rising → structural site problem (ranking drop, technical regression, algorithm hit)
  - Both lines rise/fall in sync → demand-driven, site is capturing its fair share
- Powered by the Google Trends API (`searchtrends` OAuth scope) with a separate credentials file

### Settings
- Configure Google Search Console credentials path
- Configure Google Trends credentials path (separate OAuth client for the Trends API)
- Authorize GSC API access
- Set OpenAI API key for AI insights
- Select up to 6 sites for the overview dashboard

## Dashboard Sections

### Sites Overview
See a multi-site summary at a glance with key metrics and trend charts for each selected property.

![Sites Overview](./public/readme-images/sites-overview.png)

### Traffic Performance
Analyze daily clicks, impressions, CTR, and average position with filters, tables, and algorithm update annotations.

![Traffic Performance](./public/readme-images/traffic-performance.png)

### Correlation Matrix
Visualize how GSC metrics relate to each other through pairwise charts and quick correlation insights.

![Correlation Matrix](./public/readme-images/correlation-matrix.png)

### Traffic Insights
Identify top keyword winners and losers between two dates, including contribution-to-change visualization.

![Traffic Insights](./public/readme-images/traffic-insights.png)

### URL Inspection
Inspect a specific URL to view indexing status, crawl details, mobile usability, and rich result data.

![URL Inspection](./public/readme-images/url-inspection.png)

### Sitemap
Manage sitemaps by listing, submitting, refreshing, reviewing details, and deleting entries for a selected site.

![Sitemap](./public/readme-images/sitemap.png)

### Trends Analysis
Overlay GSC click traffic with Google Trends search interest to separate seasonal demand from structural SEO problems. Algorithm update markers highlight known Google updates within the selected date range. Click **AI Insights** for a GPT-4o diagnosis that reads the chart pattern and recommends next steps.

![Trends Analysis](./public/readme-images/trends-analysis.png)

### Settings
Configure API credentials, authorize Search Console access, and control overview site selections.

![Settings](./public/readme-images/settings.png)

## Tech Stack

### Frontend
- **Next.js 15** with App Router and TypeScript
- **Tailwind CSS** for styling
- **Chart.js** with annotation plugin for charting
- **Radix UI** for accessible UI primitives
- **TanStack Table** for data tables
- **React Markdown** for rendering AI insights
- **FontAwesome** for icons

### Backend
- **Flask** with CORS support
- **Google API Python Client** for GSC API access
- **OpenAI** for AI-powered insights
- **Pandas** for data processing

## Getting Started

### Prerequisites
- Node.js 18+
- Python 3.10+
- Google Search Console API credentials (`client_secret.json`)

### 1. Install frontend dependencies

```bash
cd gsc-dashboard
npm install
```

### 2. Set up the Python virtual environment

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r backend_requirements.txt
```

### 3. Configure credentials

1. Go to the **Settings** page in the dashboard
2. Set the path to your Google Search Console `client_secret.json` file
3. Click **Authorize Credentials**
4. (Optional) Set your OpenAI API key for AI insights

### 4. Start the backend

```bash
source venv/bin/activate
python3 backend_api.py
```

The backend runs on `http://localhost:5001`.

### 5. Start the frontend

```bash
npm run dev
```

The frontend runs on `http://localhost:3000`.

## Project Structure

```
gsc-dashboard/
├── src/
│   ├── app/                         # Next.js pages
│   │   ├── page.tsx                 # Traffic Performance (main dashboard)
│   │   ├── layout.tsx               # Root layout with sidebar
│   │   ├── overview/                # Sites Overview
│   │   ├── performance/             # Correlation Matrix
│   │   ├── traffic-insights/        # Winners & Losers
│   │   ├── url-inspection/          # URL Inspection
│   │   ├── sitemap/                 # Sitemap Management
│   │   ├── trends-analysis/         # Trends Analysis (GSC vs Google Trends)
│   │   └── settings/                # Settings
│   ├── components/
│   │   ├── dashboard/               # Dashboard-specific components
│   │   ├── layout/                  # Sidebar, Header, AuthBanner
│   │   └── ui/                      # Reusable UI components
│   └── contexts/
│       └── DataContext.tsx           # Global state management
├── backend_api.py                   # Flask backend API
├── backend_requirements.txt         # Python dependencies
├── algo_updates.json                # Google algorithm update dates (single source of truth)
├── dashboard_config.json            # App configuration (auto-generated)
├── authorized_trends_token.json     # Google Trends OAuth token (auto-generated on first use)
├── package.json                     # Node.js dependencies
└── README.md
```

## API Endpoints

| Method | Endpoint | Description |
|--------|----------|-------------|
| GET | `/api/status` | Backend status and GSC connection info |
| GET | `/api/sites` | List verified GSC sites |
| GET | `/api/data` | Fetch GSC analytics data |
| GET | `/api/top-queries` | Get top performing queries |
| GET | `/api/settings` | Get current settings |
| POST | `/api/settings` | Save settings |
| POST | `/api/authorize` | Authorize GSC credentials |
| POST | `/api/settings/clear` | Clear all credentials |
| POST | `/api/insights/daily` | Generate AI insights for daily data |
| POST | `/api/insights/queries` | Generate AI insights for query data |
| POST | `/api/url-inspect` | Inspect a URL via GSC API |
| GET | `/api/sitemaps` | List sitemaps for a site |
| GET | `/api/sitemaps/get` | Get sitemap details |
| POST | `/api/sitemaps/submit` | Submit a new sitemap |
| POST | `/api/sitemaps/delete` | Delete a sitemap |
| POST | `/api/trends/analyze` | Run GSC + Google Trends combined analysis |
| POST | `/api/trends/insights` | Generate AI diagnosis from Trends analysis data |
| GET | `/api/algo-updates` | Return algorithm updates from `algo_updates.json` |

## Configuration

The app stores configuration in `dashboard_config.json`:

```json
{
  "openaiApiKey": "",
  "credentialsPath": "/path/to/gsc_client_secret.json",
  "trendsCredentialsPath": "/path/to/trends_client_secret.json",
  "isAuthorized": false,
  "overviewSites": []
}
```

The `trendsCredentialsPath` must point to a Google OAuth client secret with the `https://www.googleapis.com/auth/searchtrends` scope enabled. On first use, a browser window will open for authorization and the token is saved to `authorized_trends_token.json`.

## Algorithm Updates

Algorithm update dates are stored in `algo_updates.json` — the single source of truth used by both the Traffic Performance chart and the Trends Analysis page. To add a new update, edit this file:

```json
{
  "algo_updates": [
    {
      "name": "March 2026 core update",
      "start_date": "2026-03-27",
      "duration": "12 days, 4 hours",
      "type": "core"
    }
  ]
}
```

Supported `type` values and their annotation colors:
| Type | Color |
|------|-------|
| `core` | Orange |
| `spam` | Purple |
| `discover` | Green |

Current updates tracked:
- March 2026 core update
- March 2026 spam update
- February 2026 Discover update
- December 2025 core update
- August 2025 spam update
- June 2025 core update
- March 2025 core update

Toggle annotations on/off using the "Show Algorithm Updates" control on each chart.

## License

This project is for personal/internal use.
