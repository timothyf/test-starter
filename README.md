# Test Starter API

Backend-only Rails API application with:
- Ruby 3.4 (`.ruby-version`)
- Rails 8.1
- PostgreSQL
- Devise authentication
- RSpec, RuboCop
- Seed data via `seed-fu` + `faker`
- Pagination via Pagy

## Project structure

- `/app/controllers/api/v1` - versioned API controllers
- `/app/models` - ActiveRecord models (including `User` with Devise)
- `/config` - environment and initializer configuration
- `/db/migrate` - schema migrations
- `/db/fixtures` - seed-fu fixture files
- `/spec` - RSpec test suite

## Local setup

1. Install Ruby 3.4 and PostgreSQL 18.
2. Install dependencies:
   ```bash
   bundle install
   ```
3. Prepare the database:
   ```bash
   bin/rails db:create db:migrate
   ```
4. Load fixture data:
   ```bash
   bin/rails db:seed_fu
   ```
5. Start the API server:
   ```bash
   bin/rails server
   ```

## Authentication

Devise routes are mounted at `/users`.

- Sign in: `POST /users/sign_in`
- Sign out: `DELETE /users/sign_out`

Authenticated API example:
- `GET /api/v1/users` (requires signed-in user, returns Pagy metadata)

## Quality checks

Run tests:
```bash
bundle exec rspec
```

Run linting:
```bash
bundle exec rubocop
```
