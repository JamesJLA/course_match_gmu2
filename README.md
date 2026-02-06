# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version

* System dependencies

* Configuration

* Database creation

* Database initialization

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions

* ...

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
