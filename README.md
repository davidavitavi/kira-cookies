# 🍪 Kira Cookies

A full-stack ordering site for a small home-bakery in Maracaibo, Venezuela. Customers browse the menu, build a cart, choose pickup or delivery, and submit payment proof. The owner manages orders and the menu from a private admin panel.

Built with **Ruby on Rails 8**, **PostgreSQL**, **Hotwire** and **Tailwind CSS**.

## Screenshots

| Menu | Checkout | Admin |
|------|----------|-------|
| ![Menu](docs/screenshots/menu.png) | ![Checkout](docs/screenshots/checkout.png) | ![Admin](docs/screenshots/admin.png) |

## Features

**Customers**
- Product menu with photos
- Session-based cart (no account needed)
- Checkout with pickup/delivery and delivery date
- Payment via **Pago Móvil**, **Zelle** or cash: the customer submits a reference number and a screenshot
- Private order-status page with a WhatsApp contact link
- Fully in Spanish

**Owner (admin)**
- Login-protected dashboard (Rails 8 built-in authentication)
- Order list filtered by status; one-click workflow: *payment submitted → confirmed → ready → delivered*
- Payment screenshot preview and direct WhatsApp link to each customer
- Create and edit products with photos, prices and menu visibility

## Design decisions

- **Manual payment flow:** card processors like Stripe don't serve Venezuelan businesses, so payment happens outside the site and the owner verifies it. Status is modeled as an enum state machine.
- **Money stored as integer cents** to avoid floating-point errors. Prices are copied onto each order line, so later price changes don't rewrite order history.
- **Unguessable order URLs:** orders use `has_secure_token` and `to_param`, so customers can't view each other's orders by changing an ID.
- **Server-side pricing:** totals are calculated from the database, never from form input.
- **Validation contexts:** payment fields are only required when a payment is submitted (`save(context: :payment)`).
- **Upload validation:** receipts are limited to images/PDF under 5 MB.
- **No hard deletes for products:** they're deactivated instead, which preserves past orders.

## Tech stack

Rails 8.1 · Ruby 4.0 · PostgreSQL · Active Storage · Hotwire (Turbo) · Tailwind CSS · rails-i18n

## Running locally

```bash
git clone https://github.com/davidavitavi/kira-cookies.git
cd kira-cookies
bin/setup
bin/rails db:seed
bin/dev
```

Visit http://localhost:3000. Admin is at `/admin` (seed login: `admin@example.com` / `changeme123`).

## Roadmap

- [ ] Model and system tests
- [ ] Deploy to Render
- [ ] Show prices in bolívares using an exchange rate set by the owner
- [ ] Bake-day capacity limits
