#import "@preview/modern-cv:0.10.0": *
#import "../theme.typ": *

= Experience

#show: set text(size: 9.7pt, weight: "medium", fill: theme-text-color, hyphenate: false) // ATS: kelimeler bölünmesin

#resume-entry(
  title: "Software Engineer",
  location: "Ankara, Türkiye",
  date: "May 2025 – Sep 2026",
  description: "Sonay Yatırım",
)

#resume-item[
  Worked in the IT team of a construction-sector company. Developed the backends of the company's multiplayer mobile game, an LLM-based content generation service and internal tools with Python (FastAPI, Django) and Go.

  - *Game Backend (FastAPI):* Set up the game backend as a single FastAPI app split into feature modules (about 25), each with router / service / repository layers on async SQLAlchemy, a shared base repository and a shared core; built team and invitation management, notifications, user and category statistics, leaderboard ranking queries and S3 uploads for avatars and logos.
  - *LLM Content Service (FastAPI, LangGraph, OpenSearch):* Set up a separate service (API, worker, PostgreSQL, Redis, OpenSearch) with Docker Compose; built a multi-step LangGraph pipeline that generates content, checks it for category fit, correctness and quality, revises it when needed and sends failed items to human review; detected duplicates against existing and same-batch content with embeddings and kNN search.
  - *Background Jobs & Integration (TaskIQ):* Ran generation on TaskIQ workers with Redis, with periodic jobs and stuck-job detection; built category sync, content delivery and deletion notices with the main app over internal-token endpoints; added prompt injection defenses, rate limiting and an audit log.
  - *Role-Based Access Control (RBAC):* Designed admin roles with `resource.action` permissions, enforced by a FastAPI dependency on about 60 admin endpoints; wrote versioned seeders that add only missing records on deploy.
  - *Authentication (JWT, Google SSO):* Built sign-up, email verification, password reset, sessions with JWT access/refresh tokens and Argon2 password hashing, and Google SSO with redirects for mobile clients.
  - *Go Backend (chi, sqlc, AWS S3/SES):* Prepared a Go boilerplate with separate domain, use case, infrastructure and HTTP layers (dependencies behind interfaces) that became the base of an internal project tracking system; wrote JWT/bcrypt authentication, user and profile modules with S3 photo uploads and SES password reset emails, an in-memory IP rate limiter with `sync.Mutex`, graceful shutdown and slog logging.
  - *Django REST Framework (GCS):* For a PDF translation app, wrote cookie-based JWT authentication with Google sign-in, signed-URL uploads to Google Cloud Storage, and endpoints to check, restart and cancel translation jobs.
  - *Technologies:* Python, FastAPI, Django, DRF, Pydantic, SQLAlchemy, Alembic, PostgreSQL, Redis, OpenSearch, LangGraph, TaskIQ, OpenRouter, Ollama, Go, chi, sqlc, JWT, AWS S3/SES, GCS, Docker, Coolify
]

#pagebreak() // Sayfa 1 Sonay ile biter; sayfa 2 Smart Maple ile başlar (AGENTS.md 3.8)

#resume-entry(
  title: "Software Engineer",
  location: "Ankara, Türkiye",
  date: "Mar 2025 – May 2025",
  description: "Smart Maple",
)

#resume-item[
  Operated, maintained and developed web scraping systems that deliver periodic and real-time data to clients.

  - *Monthly Data Delivery (15–20 Sources, MongoDB):* Ran the monthly collection system that gathers from a few hundred up to 150,000 records per site; fixed and reran failed jobs, checked data in MongoDB and delivered it to the client as CSV.
  - *Real-Time Data Collection (5-Minute Interval):* In a team-maintained system running every 5 minutes, monitored scrapers, solved proxy-related issues and added new sources.
  - *Data Extraction (Scrapy, WebSocket):* Wrote new scrapers and updated existing Scrapy-based ones that extract data from REST APIs, HTML, embedded JavaScript data and WebSocket connections; added reconnection and retry to WebSocket scraping so interrupted runs resume where they stopped.
  - *Browser Automation & Debugging (Selenium, Playwright):* Maintained Selenium-based scrapers and obtained cookie-based session data through browser automation; traced failures in logs to site structure changes and fixed the root cause.
  - *Client Requests:* Fixed incorrect fields, added new fields and removed unneeded ones based on post-delivery client feedback.
  - *Technologies:* Python, Scrapy, Selenium, Playwright, Requests, HTTPX, BeautifulSoup, Pydantic, WebSocket, MongoDB
]
