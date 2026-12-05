# Prairie Tech Hub

A full-stack Ruby on Rails e-commerce web application built for **WEBD-3011**. Prairie Tech Hub provides a complete online storefront with category browsing, keyword search, pagination, shopping cart management, Stripe checkout integration, customer order history, Active Storage product image uploads, an ActiveAdmin management dashboard, and end-to-end Cypress test coverage.

---

## Table of Contents

- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Environment Configuration](#environment-configuration)
- [Running with Docker (Recommended)](#running-with-docker-recommended)
- [Running Locally (Without Docker)](#running-locally-without-docker)
- [Admin Dashboard Access](#admin-dashboard-access)
- [Stripe Checkout Testing](#stripe-checkout-testing)
- [Cypress Testing](#cypress-testing)
- [Useful Commands](#useful-commands)
- [Troubleshooting](#troubleshooting)

---

## Features

- **Product Catalog & Pagination:** Clean, responsive product grid (`col-12 col-sm-6 col-md-6 col-lg-4 col-xl-3`) powered by Bootstrap 5.
- **Categories & Search:** Filter products by category or search by keyword across the catalog.
- **Product Image Management:** Active Storage image attachments with automatic `libvips` thumbnail generation and fallback handling.
- **Shopping Cart:** Session-backed cart supporting item addition, quantity updates, item removal, and subtotal calculation.
- **Stripe Payments Integration:** Secure test-mode checkout flow supporting card payments and order confirmation.
- **Customer Accounts & Order History:** User authentication via Devise (including sign-up, log-in, and log-out) with full order tracking and itemized receipts.
- **ActiveAdmin Dashboard:** Administrative interface to create, edit, and manage products, categories, pricing, stock quantities, and uploaded images.
- **Responsive Sticky-Footer Layout:** Flexbox-based application layout ensuring consistent footer positioning across short and tall pages.
- **Docker Containerization:** Ready-to-run Docker and Docker Compose configuration for reproducible setup.
- **End-to-End Testing (Cypress):** Automated browser tests verifying authentication, shopping cart workflows, and checkout flows.

---

## Tech Stack

| Layer | Technology |
| :--- | :--- |
| **Framework** | Ruby on Rails 7.2.3 |
| **Language** | Ruby 3.4.12 |
| **Database** | SQLite3 |
| **Frontend & Styling** | Bootstrap 5, ERB |
| **Authentication** | Devise |
| **Admin Interface** | ActiveAdmin & Formtastic |
| **File & Image Processing** | Active Storage, `image_processing`, `libvips` |
| **Payments** | Stripe Ruby SDK |
| **Testing** | Cypress |
| **Containerization** | Docker & Docker Compose |

---

## Project Structure

```text
prairie_tech_hub/
├── app/
│   ├── admin/              # ActiveAdmin resource configurations (products, categories, orders, etc.)
│   ├── controllers/        # Storefront, cart, checkout, search, and order controllers
│   ├── models/             # ActiveRecord models, validations, and Active Storage attachments
│   └── views/              # ERB templates, layouts, and shared partials (navbar, footer, product cards)
├── config/                 # Routes, initializers (Stripe, Devise, ActiveAdmin), and environments
├── cypress/                # Cypress E2E test specs, fixtures, and support files
├── db/                     # Migrations, schema.rb, and seeds.rb
├── docker/
│   └── development.env     # Environment variables for Docker Compose
├── storage/                # Local Active Storage uploaded files and SQLite databases
├── Dockerfile              # Container image definition
├── docker-compose.yml      # Multi-container / service orchestration
├── entrypoint.sh           # Container startup script (clears PID, runs pending migrations)
├── package.json            # Node / Cypress scripts and devDependencies
└── README.md               # Project documentation
```

---

## Prerequisites

Choose either **Docker** or a **local Ruby environment**:

### For Docker Setup
- Docker Engine (`24.0+`)
- Docker Compose (`v2.0+`)

### For Local Setup
- Ruby `3.4.12`
- Bundler
- SQLite3 (`sqlite3` and `libsqlite3-dev`)
- `libvips` (`libvips-dev` on Ubuntu/Debian) for Active Storage image thumbnails
- Node.js & npm/Yarn

---

## Environment Configuration

Before starting the application, configure your Stripe sandbox API keys.

### 1. Docker Environment File (`docker/development.env`)
Create `docker/development.env` in the project root:

```env
RAILS_ENV=development
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
```

### 2. Local Environment File (`.env`)
If running locally without Docker, create `.env` in the project root with the same keys:

```env
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key
```

> **Security Note:** Never commit `.env` or `docker/development.env` containing live or private API keys to version control.

---

## Running with Docker (Recommended)

1. **Clone the repository and navigate into the project directory:**
   ```bash
   git clone <your-repository-url>
   cd prairie_tech_hub
   ```

2. **Ensure `entrypoint.sh` is executable:**
   ```bash
   chmod +x entrypoint.sh
   ```

3. **Build and start the container:**
   ```bash
   docker compose up --build
   ```

4. **Seed the database (in a new terminal window, on first run):**
   ```bash
   docker compose exec web bundle exec rails db:seed
   ```

5. **Access the application in your browser (Docker port `3001`):**
   - **Storefront:** `http://localhost:3001`
   - **Admin Dashboard:** `http://localhost:3001/admin`

---

## Running Locally (Without Docker)

1. **Clone the repository and navigate into the project directory:**
   ```bash
   git clone <your-repository-url>
   cd prairie_tech_hub
   ```

2. **Install system image processing dependency (Ubuntu/WSL):**
   ```bash
   sudo apt-get update && sudo apt-get install -y libvips-dev
   ```

3. **Install Ruby gem dependencies:**
   ```bash
   bundle install
   ```

4. **Run database migrations and seed initial data:**
   ```bash
   rails db:migrate
   rails db:seed
   ```

5. **Start the Rails development server (port `3000`):**
   ```bash
   rails server
   ```

6. **Access the application in your browser:**
   - **Storefront:** `http://127.0.0.1:3000`
   - **Admin Dashboard:** `http://127.0.0.1:3000/admin`

---

## Admin Dashboard Access

Log in at `/admin` using the seeded administrator credentials:

| Field | Value |
| :--- | :--- |
| **Admin URL (Docker)** | `http://localhost:3001/admin` |
| **Admin URL (Local Rails)** | `http://127.0.0.1:3000/admin` |
| **Email** | `admin@prairietechhub.ca` |
| **Password** | `Admin123!` |

From the Admin Dashboard, you can add or update products, assign categories, adjust pricing and stock quantities, toggle featured/on-sale flags, and upload product images.

---

## Stripe Checkout Testing

When completing an order through the checkout page in test mode, use Stripe's standard test card details:

| Field | Test Value |
| :--- | :--- |
| **Card Number** | `4242 4242 4242 4242` |
| **Expiration Date** | `12/34` (any valid future `MM/YY`) |
| **CVC** | `123` |
| **Postal Code** | `R3C1A1` |

---

## Cypress Testing

### Open Cypress UI
```bash
npm run cy:open
```

### Run Tests (Headless)
```bash
npm run cy:run
```

### Tests Included
- Login Happy Path
- Login Unhappy Path
- Add To Cart
- Update Cart Quantity
- Remove Cart Item
- Checkout (`checkout.cy.js`) & Login (`login.cy.js`) specs

### Phase 10 Testing Workflow (With Docker)
1. Start the application container:
   ```bash
   docker compose up
   ```
2. Open a second terminal in the project root and launch Cypress:
   ```bash
   npm run cy:open
   ```
   *(Expected: Cypress Launchpad opens.)*
3. Choose **E2E Testing**.
4. Run `login.cy.js` and confirm it shows **PASS**.
5. Run `checkout.cy.js` and confirm it shows **PASS**.

---

## Useful Commands

| Task | Docker Command (Port `3001`) | Local Command (Port `3000`) |
| :--- | :--- | :--- |
| **Build image** | `docker compose build` | — |
| **Start app** | `docker compose up` | `rails server` |
| **Rebuild & start** | `docker compose up --build` | — |
| **Stop app** | `docker compose down` | `Ctrl + C` |
| **Run migrations** | `docker compose exec web bundle exec rails db:migrate` | `rails db:migrate` |
| **Seed database** | `docker compose exec web bundle exec rails db:seed` | `rails db:seed` |
| **Rails console** | `docker compose exec web bundle exec rails console` | `rails console` |
| **Open Cypress UI** | `npm run cy:open` | `npm run cy:open` |
| **Run Cypress tests** | `npm run cy:run` | `npm run cy:run` |
| **View containers** | `docker ps` | — |

---

## Troubleshooting

- **Docker permission denied (`unix:///var/run/docker.sock`):**
  Add your Linux/WSL user to the `docker` group and refresh your session:
  ```bash
  sudo usermod -aG docker $USER && newgrp docker
  ```
- **Cypress missing shared libraries on Ubuntu/WSL (e.g., `libasound.so.2`):**
  Install the required system libraries and re-verify Cypress:
  ```bash
  sudo apt-get update && sudo apt-get install -y libasound2t64 && npx cypress verify
  ```
- **Product thumbnails not rendering:**
  Ensure `libvips` (`libvips-dev`) is installed in your environment or Docker image, then restart the server.
- **Stripe authentication error on checkout:**
  Confirm `STRIPE_SECRET_KEY` and `STRIPE_PUBLISHABLE_KEY` are set in `docker/development.env` (for Docker) or `.env` (for local runs) and restart the server.