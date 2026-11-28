#import "@preview/modern-cv:0.10.0": *
#import "../theme.typ": *

= Technical Skills

#v(-3pt)
#text(fill: theme-subtle-color, size: 8.5pt, style: "italic")[
  *(Bold items:* Most used in production · *Regular:* Working knowledge)
]
#v(2pt)

#resume-skill-item("Languages", (strong("Python"), strong("SQL"), "Go"))
#resume-skill-item("Backend", (strong("FastAPI"), strong("Pydantic"), strong("SQLAlchemy (async)"), strong("Alembic"), strong("REST APIs"), "Django", "Django REST Framework", "chi", "sqlc"))
#resume-skill-item("Auth & Security", (strong("JWT (access/refresh)"), strong("RBAC"), "Google SSO", "Argon2", "bcrypt", "Rate limiting"))
#resume-skill-item("Databases & Search", (strong("PostgreSQL"), "Redis", "MongoDB", "OpenSearch (kNN)"))
#resume-skill-item("Background Jobs & LLM", ("TaskIQ", "Temporal", "LangGraph", "OpenRouter", "Ollama"))
#resume-skill-item("Web Scraping", (strong("Scrapy"), "Selenium", "Playwright", "Requests", "HTTPX", "BeautifulSoup", "WebSocket"))
#resume-skill-item("Cloud & DevOps", (strong("Docker"), strong("Git / GitHub"), "Docker Compose", "Coolify", "AWS S3", "AWS SES", "Google Cloud Storage"))
#resume-skill-item("Code Quality", ("Pyright", "Pylint", "Black", "isort", "pre-commit", "Poetry"))
#resume-skill-item("Also used (internships)", ("C#", ".NET Core", "Flutter", "Dart", "Firebase"))
