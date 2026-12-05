# Prairie Tech Hub

A full-stack Ruby on Rails e-commerce web application built for **WEBD-3011** by **Ruslan Shakovych**. Prairie Tech Hub delivers a complete online storefront featuring category filtering, keyword search, pagination, shopping cart management, Stripe test-mode checkout, customer accounts and order history, Active Storage product image uploads with `libvips` thumbnails, an ActiveAdmin management dashboard, Minitest unit/controller tests, end-to-end Cypress browser tests, GitHub Actions CI, and cloud hosting on Render.

## Table of Contents

* [Live Deployment](#live-deployment)

* [Features](#features)

* [Tech Stack](#tech-stack)

* [Project Structure](#project-structure)

* [Prerequisites](#prerequisites)

* [Environment Configuration](#environment-configuration)

* [Running with Docker (Recommended)](#running-with-docker-recommended)

* [Running Locally (Without Docker)](#running-locally-without-docker)

* [Deploying to Render](#deploying-to-render)

* [Admin Dashboard Access](#admin-dashboard-access)

* [Stripe Checkout Testing](#stripe-checkout-testing)

* [Testing & CI](#testing--ci)

* [Useful Commands](#useful-commands)

* [Troubleshooting](#troubleshooting)

## Live Deployment

* **GitHub Repository:** <https://github.com/shakovych/prairie_tech_hub>

* **Live Storefront (Render):** <https://prairie-tech-hub.onrender.com>

* **Live Admin Dashboard (Render):** <https://prairie-tech-hub.onrender.com/admin>

> **Note:** On Render's free tier, idle instances can spin down and take 30–50 seconds to wake up on the first request.

## Features

* **Product Catalog & Pagination:** Responsive Bootstrap 5 product grid (`col-12 col-sm-6 col-md-6 col-lg-4 col-xl-3`) with clean layout spacing and pagination.

* **Categories & Search:** Filter products by category or search by keyword across the catalog.

* **Product Image Management:** Active Storage attachments with automatic `libvips` thumbnail processing and fallback rendering when no image is attached.

* **Shopping Cart:** Session-backed cart supporting adding items, updating quantities, removing items, and calculating subtotals.

* **Stripe Payments Integration:** Test-mode Stripe checkout flow supporting card payments and order confirmation.

* **Customer Accounts & Order History:** User authentication via Devise (sign-up, log-in, log-out) with order history and itemized order details.

* **ActiveAdmin Dashboard:** Administrative console to create, edit, and manage products, categories, pricing, stock quantities, orders, informational pages, and uploaded images.

* **Responsive Sticky-Footer Layout:** Flexbox layout keeping the footer anchored cleanly on both short and tall pages.

* **Docker Containerization:** Ready-to-use `Dockerfile` and `docker-compose.yml` for consistent local container setup.

* **Automated Testing & CI:** Minitest controller/model tests, Cypress end-to-end tests, and GitHub Actions CI workflows.

* **Multi-Environment Database Setup:** Uses SQLite3 locally and PostgreSQL in production (`DATABASE_URL`) on Render.

## Tech Stack

| Layer | Technology |
| ----- | ----- |
| **Framework** | Ruby on Rails 7.2.3 |
| **Language** | Ruby 3.4.12 |
| **Databases** | PostgreSQL (Production on Render), SQLite3 (Development & Test) |
| **Frontend & Styling** | Bootstrap 5, Sass, PostCSS, Hotwire (Turbo & Stimulus), ERB |
| **Authentication** | Devise |
| **Admin Interface** | ActiveAdmin & Formtastic |
| **File & Image Processing** | Active Storage, `image_processing`, `libvips` |
| **Payments** | Stripe Ruby SDK |
| **Testing & Quality** | Minitest (`~> 5.25`), Cypress, RuboCop, Brakeman |
| **CI/CD & Hosting** | GitHub Actions, Docker & Docker Compose, Render |

## Project Structure

```
prairie_tech_hub/
├── .github/workflows/      # GitHub Actions CI workflows
├── app/
│   ├── admin/              # ActiveAdmin resource configurations (products, categories, orders, pages, etc.)
│   ├── assets/             # Stylesheets (Sass/Bootstrap) and built asset targets
│   ├── controllers/        # Storefront, cart, checkout, search, and order controllers
│   ├── models/             # ActiveRecord models, validations, and Active Storage attachments
│   └── views/              # ERB templates, layouts, and shared partials (navbar, footer, product cards)
├── config/                 # Routes, database.yml, initializers (Stripe, Devise, ActiveAdmin), and environments
├── cypress/                # Cypress E2E test specs, fixtures, and support files
├── db/                     # Migrations, schema.rb, and seeds.rb
├── docker/
│   └── development.env     # Environment variables for Docker Compose
├── storage/                # Local Active Storage uploaded files and SQLite databases
├── test/                   # Minitest model/controller tests and YAML fixtures
├── Dockerfile              # Container image definition
├── docker-compose.yml      # Multi-container / service orchestration
├── entrypoint.sh           # Container startup script (clears PID, runs pending migrations)
├── package.json            # Node / Yarn / Cypress scripts and devDependencies
└── README.md               # Project documentation

```

## Prerequisites

Choose either **Docker** or a **local Ruby environment**:

### For Docker Setup

* Docker Engine (`24.0+`)

* Docker Compose (`v2.0+`)

### For Local Setup

* Ruby `3.4.12` (managed via `rbenv`, `asdf`, or `rvm`)

* Bundler

* SQLite3 (`sqlite3` and `libsqlite3-dev`)

* `libvips` (`libvips-dev` on Ubuntu/Debian/WSL) for Active Storage image thumbnails

* Node.js (`20+`) and Yarn

## Environment Configuration

Configure your environment variables before starting or deploying the application.

### 1. Docker Environment File (`docker/development.env`)

Create `docker/development.env` in the project root:

```
RAILS_ENV=development
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key

```

### 2. Local Environment File (`.env`)

If running locally without Docker, create `.env` in the project root:

```
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key

```

### 3. Production Environment Variables (Render)

When deploying on Render with PostgreSQL, set the following environment variables in the Render dashboard:

* `RAILS_ENV=production`

* `DATABASE_URL` (your Render PostgreSQL connection string)

* `SECRET_KEY_BASE` (generate with `bin/rails secret`)

* `RAILS_MASTER_KEY` (from `config/master.key`, if using encrypted credentials)

* `STRIPE_SECRET_KEY` and `STRIPE_PUBLISHABLE_KEY`

> **Security Note:** Never commit `.env`, `docker/development.env`, or live/test secret keys to Git history. If a secret is ever committed by mistake, rotate it and scrub the history before pushing.

## Running with Docker (Recommended)

1. **Clone the repository and enter the project directory:**

   ```
   git clone https://github.com/shakovych/prairie_tech_hub.git
   cd prairie_tech_hub

   ```

2. **Ensure `entrypoint.sh` is executable:**

   ```
   chmod +x entrypoint.sh

   ```

3. **Build and start the application:**

   ```
   docker compose up --build

   ```

4. **Seed the database (in a second terminal window on first run):**

   ```
   docker compose exec web bundle exec rails db:seed

   ```

5. **Open the app in your browser (Docker port `3001`):**

   * **Storefront:** `http://localhost:3001`

   * **Admin Dashboard:** `http://localhost:3001/admin`

## Running Locally (Without Docker)

1. **Clone the repository and enter the project directory:**

   ```
   git clone https://github.com/shakovych/prairie_tech_hub.git
   cd prairie_tech_hub

   ```

2. **Install the system image-processing library (Ubuntu/WSL):**

   ```
   sudo apt-get update && sudo apt-get install -y libvips-dev

   ```

3. **Install Ruby and JavaScript dependencies:**

   ```
   bundle install
   yarn install

   ```

4. **Prepare the database and seed initial data:**

   ```
   bin/rails db:prepare
   bin/rails db:seed

   ```

5. **Build CSS and start the Rails server (port `3000`):**

   ```
   yarn build:css
   bin/rails server

   ```

6. **Open the app in your browser:**

   * **Storefront:** `http://127.0.0.1:3000`

   * **Admin Dashboard:** `http://127.0.0.1:3000/admin`

## Deploying to Render

1. **Ensure `config/database.yml` configures `cache` under `production`** when using Solid Cache in Rails 7.2+:

   ```
   production:
     primary: &primary_production
       <<: *default
       url: <%= ENV["DATABASE_URL"] %>
     cache:
       <<: *primary_production

   ```

2. **Set Render Build & Start Commands:**

   * **Build Command:** `bundle install && yarn install && bundle exec rails assets:precompile`

   * **Start Command:** `bundle exec puma -C config/puma.rb`

3. **Run migrations and seeds** (ideally via a pre-deploy command or Render shell so database changes do not block every build):

   ```
   bundle exec rails db:migrate && bundle exec rails db:seed

   ```

## Admin Dashboard Access

Log in at `/admin` using the seeded administrator credentials:

| Field | Value |
| ----- | ----- |
| **Admin URL (Render)** | `https://prairie-tech-hub.onrender.com/admin` |
| **Admin URL (Docker)** | `http://localhost:3001/admin` |
| **Admin URL (Local Rails)** | `http://127.0.0.1:3000/admin` |
| **Email** | `admin@prairietechhub.ca` |
| **Password** | `Admin123!` |

From the Admin Dashboard, you can create or update products, assign categories, adjust prices and stock quantities, manage orders and informational pages, and upload product images.

## Stripe Checkout Testing

When completing a test-mode order at checkout, use Stripe's standard test card details:

| Field | Test Value |
| ----- | ----- |
| **Card Number** | `4242 4242 4242 4242` |
| **Expiration Date** | `12/34` (any valid future `MM/YY`) |
| **CVC** | `123` |
| **Postal Code** | `R3C1A1` |

## Testing & CI

### Rails Unit & Controller Tests (Minitest)

```
NODE_NO_WARNINGS=1 bin/rails test

```

### Cypress End-to-End Tests

#### Open Cypress UI

```
npm run cy:open

```

#### Run Tests (Headless)

```
npm run cy:run

```

#### Tests Included

* Login Happy Path

* Login Unhappy Path

* Add To Cart

* Update Cart Quantity

* Remove Cart Item

* Checkout (`checkout.cy.js`) & Login (`login.cy.js`) specs

#### Testing Workflow (With Docker)

1. Start the application container:

   ```
   docker compose up

   ```

2. Open a second terminal in the project root and launch Cypress:

   ```
   npm run cy:open

   ```

   *(Expected: Cypress Launchpad opens.)*

3. Choose **E2E Testing**.

4. Run `login.cy.js` and verify it shows **PASS**.

5. Run `checkout.cy.js` and verify it shows **PASS**.

## Useful Commands

| Task | Docker Command (Port `3001`) | Local Command (Port `3000`) |
| ----- | ----- | ----- |
| **Build image** | `docker compose build` | — |
| **Start app** | `docker compose up` | `bin/rails server` |
| **Rebuild & start** | `docker compose up --build` | — |
| **Stop app** | `docker compose down` | `Ctrl + C` |
| **Prepare / migrate DB** | `docker compose exec web bundle exec rails db:migrate` | `bin/rails db:prepare` |
| **Seed database** | `docker compose exec web bundle exec rails db:seed` | `bin/rails db:seed` |
| **Run Minitest suite** | `docker compose exec -e RAILS_ENV=test web bundle exec rails test` | `bin/rails test` |
| **Rails console** | `docker compose exec web bundle exec rails console` | `bin/rails console` |
| **Open Cypress UI** | `npm run cy:open` | `npm run cy:open` |
| **Run Cypress tests** | `npm run cy:run` | `npm run cy:run` |
| **View containers** | `docker ps` | — |

## Troubleshooting

* **Puma fails on Render with `ActiveRecord::AdapterNotSpecified: The cache database is not configured for the production environment`:**
  Add a `cache:` entry under `production:` in `config/database.yml` (pointing to `<<: *primary_production` or a dedicated cache URL), commit, and redeploy.

* **GitHub Push Protection blocks `git push` (`GH013` / exposed secret):**
  Do not only add the file to `.gitignore`—remove the file from commit history first (e.g., with `git filter-repo --path <file> --invert-paths --force` or `git filter-branch` on a clean working tree), rotate any exposed keys, and push again.

* **Docker `containerd` export fails with `lease does not exist`:**
  Retry `docker compose up --build` to reuse built layers, restart Docker / `containerd` if needed, or run `docker builder prune -f` and rebuild.

* **`web-1` exits with code 7 (`Could not find ... in locally installed gems`):**
  Check `Dockerfile` and `docker-compose.yml` volume mounts so bind mounts (`.:/app`) do not shadow installed gems, or use a named gem volume and run `docker compose down -v && docker compose up --build`.

* **Docker permission denied (`unix:///var/run/docker.sock`):**
  Add your Linux/WSL user to the `docker` group and refresh your session:

  ```
  sudo usermod -aG docker $USER && newgrp docker

  ```

* **File permission errors in `tmp/cache` between Docker and WSL:**
  Restore ownership and clear stale Sprockets asset cache:

  ```
  sudo chown -R "$USER:$USER" tmp log && rm -rf tmp/cache/assets

  ```

* **Noisy Sass or Node warnings during `rails test` / CSS builds:**
  Remove `package-lock.json` if using Yarn exclusively (`rm -f package-lock.json`), pass `--quiet-deps` and `--silence-deprecation=import` to `sass` in `package.json`, and run tests with `NODE_NO_WARNINGS=1 bin/rails test`.

* **Cypress missing shared libraries on Ubuntu/WSL (e.g., `libasound.so.2`):**
  Install the required system libraries and re-verify Cypress:

  ```
  sudo apt-get update && sudo apt-get install -y libasound2t64 && npx cypress verify

  ```

* **Product thumbnails not rendering:**
  Ensure `libvips` (`libvips-dev`) is installed in your environment or Docker image, then restart the server.

* **Stripe authentication error on checkout:**
  Confirm `STRIPE_SECRET_KEY` and `STRIPE_PUBLISHABLE_KEY` are set in `docker/development.env` (for Docker), `.env` (for local runs), or Render's environment variables, then restart the server.