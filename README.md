# Chi & Oma: Full-Stack Restaurant Booking App

A full-stack web app for **Chi & Oma**, a fictional Nigerian restaurant in Waterlooville, UK. Customers can browse the menu, create an account, book a table and manage their reservations. Staff use a protected admin panel to manage menu items, reservations, users and customer feedback.

It started as a static front end that read from a local `data.json` file ([live static version](https://chi-oma-restaurant.vercel.app/), [repo](https://github.com/ayokindle/Chi-Oma-Restaurant)). I then rebuilt it as a database-driven app with a Node.js and Express backend and a PostgreSQL database.

Built as coursework for the Web Development module of my MSc Information Systems at the University of Portsmouth.

<!-- Add 2–3 screenshots here: home page, booking page, admin panel -->
<!-- ![Home page](docs/home.png) -->

## Features

**Customers**
- Browse the menu by category (meals, soups, drinks), plus "top picks" and a gallery
- Register and log in, with passwords hashed using bcrypt
- Book a table from the available time slots
- View and cancel their own reservations
- Leave feedback with a star rating

**Admins**
- Separate admin login and dashboard
- Create, read, update and delete menu items, users and reservations
- View and remove customer feedback

**Security**
- Session-based authentication with `express-session` (HTTP-only cookies, marked secure in production)
- Admin-only routes protected by authentication and role checks
- Parameterised SQL queries throughout, to prevent SQL injection
- Secrets and database settings kept in environment variables, never in the code

## Tech stack

| Layer | Tools |
|---|---|
| Front end | HTML, CSS, vanilla JavaScript (`fetch` API) |
| Back end | Node.js, Express |
| Database | PostgreSQL (`pg`) |
| Auth | bcrypt, express-session |

## Database

Seven tables: `users`, `menu_items`, `categories`, `reservations`, `time_slots`, `feedback` and `gallery`. The schema is in [`db/create-tables.sql`](db/create-tables.sql) and the demo data is in [`db/seed-data.sql`](db/seed-data.sql).

<!-- Add your ERD image here -->
<!-- ![ERD](docs/erd.png) -->

## Main API routes

| Method | Route | Access | Purpose |
|---|---|---|---|
| POST | `/register`, `/login`, `/logout` | Public | Customer accounts |
| GET | `/menu`, `/categories`, `/top-picks`, `/gallery`, `/timeslots` | Public | Menu and booking data |
| POST | `/reservation` | Logged in | Book a table |
| GET | `/my-reservations` | Logged in | A customer's own bookings |
| DELETE | `/reservation/:id` | Logged in | Cancel own booking |
| POST | `/feedback` | Public | Leave feedback |
| POST / PUT / DELETE | `/menu/:id` | Admin | Manage menu items |
| GET / POST / PUT / DELETE | `/users`, `/user/:id` | Admin | Manage users |
| GET / PUT / DELETE | `/reservations`, `/reservation/:id`, `/admin/reservation/:id` | Admin | Manage bookings |
| GET / DELETE | `/feedback`, `/feedback/:id` | Admin | Manage feedback |

## Running it locally

You need **Node.js** and **PostgreSQL** installed.

```bash
git clone https://github.com/ayokindle/chi-oma-restaurant-fullstack.git
cd chi-oma-restaurant-fullstack
npm install
cp .env.example .env      # then fill in SESSION_SECRET and your PostgreSQL details
npm run setup             # creates the database, tables and demo data
npm start                 # runs on http://localhost:3000
```

To reset the database, run `npm run cleanup` and then `npm run setup` again.

## Demo logins

These accounts are created by the demo data. **The passwords are public, so never use them on a live site.**

| Role | Email | Password | Login page |
|---|---|---|---|
| Admin | `admin@example.com` | `demo-admin-123` | `/admin/admin-login.html` |
| Customer | `customer@example.com` | `demo-customer-123` | `/login.html` |

## What I'd improve next

- Deploy the full-stack version, for example with the database on Supabase and the server on Render
- Add input validation and rate limiting on the login routes
- Add automated tests for the API routes
- Send booking confirmation emails

## Author

**Ayo Akindele** · [GitHub](https://github.com/ayokindle) · [LinkedIn](https://www.linkedin.com/in/ayokindle/)
