# Course Match GMU

Course Match GMU helps GMU students browse courses, explore professors, build schedules, and review classes.

Live site: https://course-match-gmu2.onrender.com/

## Render deployment notes

This app is configured for a Ruby runtime and Postgres in production.

Required environment variables:

- `DATABASE_URL` (Render Postgres connection string)
- `RAILS_MASTER_KEY`
- `RAILS_ENV=production`
- `RAILS_LOG_TO_STDOUT=1`
- `RAILS_SERVE_STATIC_FILES=1`

Optional (use different databases for cache/queue/cable):

- `CACHE_DATABASE_URL`
- `QUEUE_DATABASE_URL`
- `CABLE_DATABASE_URL`

Health check / uptime ping:

- `GET /up` (Rails health check endpoint; good for BetterUptime)
