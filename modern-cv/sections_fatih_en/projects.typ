#import "@preview/modern-cv:0.10.0": *
#import "../theme.typ": *

= Projects

#show: set text(size: 9.7pt, weight: "medium", fill: theme-text-color, hyphenate: false) // ATS: kelimeler bölünmesin

#resume-entry(
  title: "Multi-Tenant Call Recording Processing Pipeline",
  location: "",
  date: "Nov 2026",
  description: "Technical case study (hiring process)",
)

#resume-item[
  Built a multi-tenant backend that transcribes Turkish call center recordings, masks personal data, and sends meeting requests and complaints to a CRM. Made and documented the architecture decisions myself and used Claude Code for implementation.

  - *Durable Workflow (Temporal):* Built a Temporal workflow that takes each recording through transcription, masking, analysis and CRM steps; on service failures the recording waits and retries without being lost, and reprocessing skips completed steps.
  - *Multi-Tenant Data Isolation (PostgreSQL RLS):* Enforced tenant isolation with PostgreSQL row-level security on top of the application filter, used separate database roles for the app and migrations, and verified isolation with tests.
  - *Personal Data Protection (LLM, Encryption):* Detected personal data with an LLM but did the masking in code instead of leaving it to the LLM; stored raw transcripts and the personal data vault encrypted.
  - *Reliable CRM Integration:* Connected to a CRM API with a high failure rate using tenant-scoped idempotency keys, rate limit handling (429 / Retry-After) and an ordering that prevents double bookings.
  - *Technologies:* Python, FastAPI, Temporal, PostgreSQL, SQLAlchemy, Alembic, ElevenLabs STT, Groq LLM, Docker
]
