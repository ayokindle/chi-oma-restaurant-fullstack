const path = require("path");
require("dotenv").config({ path: path.join(__dirname, ".env") });

const express = require("express");
const { Pool } = require("pg");
const cors = require("cors");
const bodyParser = require("body-parser");
const bcrypt = require("bcrypt");
const session = require("express-session");

const app = express();
const port = process.env.PORT || 3000;
const isProduction = process.env.NODE_ENV === "production";

// Fail at startup if a required setting is missing from .env
for (const name of ["SESSION_SECRET", "DB_USER", "DB_HOST", "DB_NAME", "DB_PASSWORD"]) {
  if (process.env[name] === undefined) {
    throw new Error(`Missing ${name}. Copy .env.example to .env and fill it in.`);
  }
}

// In production HTTPS usually ends at the host's proxy. Express has to trust
// it, or secure session cookies are never sent.
if (isProduction) {
  app.set("trust proxy", 1);
}


// MIDDLEWARE

app.use(
  cors({
    origin: true,
    credentials: true,
  }),
);

app.use(express.json());

app.use(
  express.urlencoded({
    extended: false,
  }),
);

// SESSION (MUST BE BEFORE STATIC FILES!)

app.use(
  session({
    secret: process.env.SESSION_SECRET,

    resave: false,

    saveUninitialized: false,

    cookie: {
      secure: isProduction, // HTTPS only in production

      httpOnly: true,

      maxAge: 1000 * 60 * 60 * 24,
    },
  }),
);

// STATIC FILES
app.use(express.static(path.join(__dirname, "client")));

// DATABASE
const pool = new Pool({
  user: process.env.DB_USER,
  host: process.env.DB_HOST,
  database: process.env.DB_NAME,
  password: process.env.DB_PASSWORD,
  port: Number(process.env.DB_PORT) || 5432,
});

// The user columns that are safe to send to the browser (never password_hash)
const USER_COLUMNS =
  "id, first_name, last_name, email, phone, role, is_active, last_login, created_at";

// Sent for unexpected errors. The real error is only logged on the server.
const SERVER_ERROR = "Something went wrong. Please try again later.";

// AUTH MIDDLEWARE
function isAuthenticated(req, res, next) {
  if (!req.session.user) {
    return res.status(401).json({
      message: "Please login first",
    });
  }

  next();
}

function isAdmin(req, res, next) {
  if (!req.session.user || req.session.user.role !== "admin") {
    return res.status(403).json({
      message: "Admin access only",
    });
  }

  next();
}

// PAGE ROUTES
app.get("/", (req, res) => {
  res.sendFile(path.join(__dirname, "client", "index.html"));
});

// ADMIN LOGIN PAGE ROUTE
app.get("/admin/admin-login", (req, res) => {
  res.sendFile(path.join(__dirname, "client", "admin", "admin-login.html"));
});

// ADMIN LOGIN
app.post("/admin/admin-login", async (req, res) => {
  const { email, password } = req.body;

  try {
    // FIND ADMIN USER
    const result = await pool.query(
      `
            SELECT *
            FROM users
            WHERE email = $1
            AND role = $2
            `,

      [email, "admin"],
    );

    // USER NOT FOUND
    if (result.rows.length === 0) {
      return res.status(401).json({
        message: "Invalid credentials",
      });
    }

    const user = result.rows[0];

    // CHECK PASSWORD
    const match = await bcrypt.compare(password, user.password_hash);

    if (!match) {
      return res.status(401).json({
        message: "Invalid credentials",
      });
    }

    // SAVE SESSION
    req.session.user = {
      id: user.id,

      first_name: user.first_name,

      last_name: user.last_name,

      email: user.email,

      role: user.role,
    };

    res.json({
      message: "Admin login successful",

      user: req.session.user,
    });
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// ADMIN LOGOUT
app.post("/admin/logout", (req, res) => {
  req.session.destroy((err) => {
    if (err) {
      return res.status(500).json({
        message: "Logout failed",
      });
    }

    res.json({
      message: "Logged out successfully",
    });
  });
});

// AUTH ROUTES

// REGISTER
app.post("/register", async (req, res) => {
  const { first_name, last_name, email, password, phone } = req.body;

  try {
    const existingUser = await pool.query(
      "SELECT * FROM users WHERE email = $1",
      [email],
    );

    if (existingUser.rows.length > 0) {
      return res.status(400).json({
        message: "Email already exists",
      });
    }

    const hashedPassword = await bcrypt.hash(password, 10);

    const result = await pool.query(
      `INSERT INTO users
            (
                first_name,
                last_name,
                email,
                password_hash,
                phone,
                role
            )
            VALUES
            ($1,$2,$3,$4,$5,$6)
            RETURNING ${USER_COLUMNS}`,

      [first_name, last_name, email, hashedPassword, phone || null, "customer"],
    );

    res.json({
      message: "Registration successful",

      user: result.rows[0],
    });
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// LOGIN
app.post("/login", async (req, res) => {
  const { email, password } = req.body;

  try {
    const result = await pool.query("SELECT * FROM users WHERE email = $1", [
      email,
    ]);

    if (result.rows.length === 0) {
      return res.status(401).json({
        message: "Invalid email or password",
      });
    }

    const user = result.rows[0];

    const validPassword = await bcrypt.compare(password, user.password_hash);

    if (!validPassword) {
      return res.status(401).json({
        message: "Invalid email or password",
      });
    }

    // SAVE SESSION
    req.session.user = {
      id: user.id,

      first_name: user.first_name,

      role: user.role,
    };

    res.json({
      message: "Login successful",

      user: req.session.user,
    });
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// LOGOUT
app.post("/logout", (req, res) => {
  req.session.destroy((err) => {
    if (err) {
      return res.status(500).json({
        message: "Logout failed",
      });
    }

    res.json({
      message: "Logged out successfully",
    });
  });
});

// GET CURRENT USER SESSION
app.get("/me", (req, res) => {
  if (!req.session.user) {
    return res.json(null);
  }

  res.json(req.session.user);
});

// USERS

// ALL USERS
app.get("/users", isAuthenticated, isAdmin, async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT ${USER_COLUMNS} FROM users ORDER BY id DESC`,
    );

    res.json(result.rows);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// SINGLE USER (admins, or the user themselves)
app.get("/user/:id", isAuthenticated, async (req, res) => {
  const { id } = req.params;

  if (req.session.user.role !== "admin" && String(req.session.user.id) !== id) {
    return res.status(403).json({
      message: "You can only view your own account",
    });
  }

  try {
    const result = await pool.query(
      `SELECT ${USER_COLUMNS} FROM users WHERE id = $1`,
      [id],
    );

    if (result.rows.length === 0) {
      return res.status(404).json({
        message: "User not found",
      });
    }

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// CREATE USER
app.post("/user", isAuthenticated, isAdmin, async (req, res) => {
  const { first_name, last_name, email, password, phone, role } = req.body;

  try {
    const hashedPassword = await bcrypt.hash(password, 10);

    const result = await pool.query(
      `
                INSERT INTO users
                (
                    first_name,
                    last_name,
                    email,
                    password_hash,
                    phone,
                    role
                )
                VALUES
                ($1,$2,$3,$4,$5,$6)
                RETURNING ${USER_COLUMNS}
                `,

      [first_name, last_name, email, hashedPassword, phone, role],
    );

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// UPDATE USER
app.put("/user/:id", isAuthenticated, isAdmin, async (req, res) => {
  const { id } = req.params;

  const { first_name, last_name, email, phone, role } = req.body;

  try {
    const result = await pool.query(
      `
                UPDATE users
                SET
                    first_name = $1,
                    last_name = $2,
                    email = $3,
                    phone = $4,
                    role = $5
                WHERE id = $6
                RETURNING ${USER_COLUMNS}
                `,

      [first_name, last_name, email, phone, role, id],
    );

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// DELETE USER
app.delete("/user/:id", isAuthenticated, isAdmin, async (req, res) => {
  const { id } = req.params;

  try {
    await pool.query("DELETE FROM users WHERE id = $1", [id]);

    res.json({
      message: "User deleted",
    });
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// RESERVATIONS

// ADMIN VIEW
app.get("/reservations", isAuthenticated, isAdmin, async (req, res) => {
  try {
    const result = await pool.query(
      "SELECT * FROM reservations ORDER BY reservation_date DESC",
    );

    res.json(result.rows);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// CREATE RESERVATION
app.post("/reservation", isAuthenticated, async (req, res) => {
  const {
    first_name,
    last_name,
    email,
    phone,
    reservation_date,
    time_slot,
    guests,
    special_requests,
  } = req.body;

  const booking_ref = "CHI-" + Math.floor(Math.random() * 90000 + 10000);

  try {
    const result = await pool.query(
      `INSERT INTO reservations
                (
                    first_name,
                    last_name,
                    email,
                    phone,
                    reservation_date,
                    time_slot,
                    guests,
                    special_requests,
                    booking_ref
                )
                VALUES
                ($1,$2,$3,$4,$5,$6,$7,$8,$9)
                RETURNING *`,

      [
        first_name,
        last_name,
        email,
        phone,
        reservation_date,
        time_slot,
        guests,
        special_requests || null,
        booking_ref,
      ],
    );

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// ADMIN UPDATE RESERVATION STATUS
app.put("/reservation/:id", isAuthenticated, isAdmin, async (req, res) => {
  const { id } = req.params;

  const { status } = req.body;

  try {
    const result = await pool.query(
      `
                UPDATE reservations
                SET status = $1
                WHERE id = $2
                RETURNING *
                `,

      [status, id],
    );

    if (result.rowCount === 0) {
      return res.status(404).json({
        message: "Reservation not found",
      });
    }

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// ADMIN DELETE RESERVATION
app.delete(
  "/admin/reservation/:id",
  isAuthenticated,
  isAdmin,
  async (req, res) => {
    const { id } = req.params;

    try {
      const result = await pool.query(
        `
                DELETE FROM reservations
                WHERE id = $1
                RETURNING *
                `,

        [id],
      );

      if (result.rowCount === 0) {
        return res.status(404).json({
          message: "Reservation not found",
        });
      }

      res.json({
        message: "Reservation deleted successfully",
      });
    } catch (err) {
      console.error(err);

      res.status(500).json({
        message: SERVER_ERROR,
      });
    }
  },
);

// MY RESERVATIONS
app.get("/my-reservations", isAuthenticated, async (req, res) => {
  try {
    const userResult = await pool.query(
      "SELECT email FROM users WHERE id = $1",
      [req.session.user.id],
    );

    const userEmail = userResult.rows[0].email;

    const result = await pool.query(
      `SELECT *
                FROM reservations
                WHERE email = $1
                ORDER BY reservation_date DESC`,

      [userEmail],
    );

    res.json(result.rows);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// CANCEL RESERVATION
app.delete("/reservation/:id", isAuthenticated, async (req, res) => {
  const { id } = req.params;

  try {
    const userResult = await pool.query(
      "SELECT email FROM users WHERE id = $1",
      [req.session.user.id],
    );

    const userEmail = userResult.rows[0].email;

    const result = await pool.query(
      `DELETE FROM reservations
                WHERE id = $1
                AND email = $2
                RETURNING *`,

      [id, userEmail],
    );

    if (result.rowCount === 0) {
      return res.status(404).json({
        message: "Reservation not found",
      });
    }

    res.json({
      message: "Reservation cancelled successfully",
    });
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// MENU

// ALL MENU ITEMS
app.get("/menu", async (req, res) => {
  try {
    const result = await pool.query(
      `
            SELECT
                m.*,
                c.name AS category_name
            FROM menu_items m
            JOIN categories c
            ON m.category_id = c.id
            ORDER BY c.sort_order, m.name
            `,
    );

    res.json(result.rows);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// SINGLE MENU ITEM
app.get("/menu/:id", isAuthenticated, isAdmin, async (req, res) => {
  const { id } = req.params;

  try {
    const result = await pool.query(
      `
                SELECT *
                FROM menu_items
                WHERE id = $1
                `,

      [id],
    );

    if (result.rows.length === 0) {
      return res.status(404).json({
        message: "Menu item not found",
      });
    }

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// ADD MENU ITEM
app.post("/menu", isAuthenticated, isAdmin, async (req, res) => {
  const {
    category_id,
    name,
    description,
    price,
    img_src,
    img_alt,
    is_top_pick,
    is_available,
  } = req.body;

  try {
    const result = await pool.query(
      `
                INSERT INTO menu_items
                (
                    category_id,
                    name,
                    description,
                    price,
                    img_src,
                    img_alt,
                    is_top_pick,
                    is_available
                )
                VALUES
                ($1,$2,$3,$4,$5,$6,$7,$8)
                RETURNING *
                `,

      [
        category_id,
        name,
        description,
        price,
        img_src,
        img_alt,
        is_top_pick,
        is_available,
      ],
    );

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// UPDATE MENU ITEM
app.put("/menu/:id", isAuthenticated, isAdmin, async (req, res) => {
  const { id } = req.params;

  const {
    category_id,
    name,
    description,
    price,
    img_src,
    img_alt,
    is_top_pick,
    is_available,
  } = req.body;

  try {
    const result = await pool.query(
      `
                UPDATE menu_items
                SET

                    category_id = $1,
                    name = $2,
                    description = $3,
                    price = $4,
                    img_src = $5,
                    img_alt = $6,
                    is_top_pick = $7,
                    is_available = $8

                WHERE id = $9

                RETURNING *
                `,

      [
        category_id,
        name,
        description,
        price,
        img_src,
        img_alt,
        is_top_pick,
        is_available,
        id,
      ],
    );

    if (result.rows.length === 0) {
      return res.status(404).json({
        message: "Menu item not found",
      });
    }

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// DELETE MENU ITEM
app.delete("/menu/:id", isAuthenticated, isAdmin, async (req, res) => {
  const { id } = req.params;

  try {
    const result = await pool.query(
      `
                DELETE FROM menu_items
                WHERE id = $1
                RETURNING *
                `,

      [id],
    );

    if (result.rows.length === 0) {
      return res.status(404).json({
        message: "Menu item not found",
      });
    }

    res.json({
      message: "Menu item deleted",
    });
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// FEEDBACK (open to everyone, no login needed)

// Returns an error message, or null if the feedback is valid
function checkFeedback({ name, email, rating, message }) {
  if (!name || name.length > 120) {
    return "Please enter your name (up to 120 characters)";
  }

  if (email.length > 150 || !/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
    return "Please enter a valid email address (up to 150 characters)";
  }

  if (!/^[1-5]$/.test(rating)) {
    return "Please choose a rating from 1 to 5";
  }

  if (!message || message.length > 2000) {
    return "Please enter a message (up to 2000 characters)";
  }

  return null;
}

app.post("/feedback", async (req, res) => {
  const body = req.body || {};
  const text = (value) => (typeof value === "string" ? value.trim() : "");

  const name = text(body.name);
  const email = text(body.email);
  const message = text(body.message);
  // The form sends the rating as text, but a number is fine too
  const rating =
    typeof body.rating === "number" ? String(body.rating) : text(body.rating);

  const problem = checkFeedback({ name, email, rating, message });

  if (problem) {
    return res.status(400).json({
      message: problem,
    });
  }

  try {
    const result = await pool.query(
      `INSERT INTO feedback
            (
                name,
                email,
                rating,
                message
            )
            VALUES ($1,$2,$3,$4)
            RETURNING *`,

      [name, email, rating, message],
    );

    res.json(result.rows[0]);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// GET FEEDBACK (ADMIN)
app.get("/feedback", isAuthenticated, isAdmin, async (req, res) => {
  try {
    const result = await pool.query("SELECT * FROM feedback ORDER BY id DESC");

    res.json(result.rows);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// DELETE FEEDBACK
app.delete("/feedback/:id", isAuthenticated, isAdmin, async (req, res) => {
  const { id } = req.params;

  try {
    const result = await pool.query(
      `
                DELETE FROM feedback
                WHERE id = $1
                RETURNING *
                `,

      [id],
    );

    if (result.rows.length === 0) {
      return res.status(404).json({
        message: "Feedback not found",
      });
    }

    res.json({
      message: "Feedback deleted",
    });
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// TOP PICKS
app.get("/top-picks", async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT * FROM menu_items WHERE is_top_pick = TRUE AND is_available = TRUE ORDER BY name`,
    );
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: SERVER_ERROR });
  }
});

// GALLERY
app.get("/gallery", async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT * FROM gallery ORDER BY sort_order`,
    );
    res.json(result.rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ message: SERVER_ERROR });
  }
});

// CATEGORIES
app.get("/categories", async (req, res) => {
  try {
    const result = await pool.query(
      "SELECT * FROM categories ORDER BY sort_order",
    );

    res.json(result.rows);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// TIMESLOTS
app.get("/timeslots", async (req, res) => {
  try {
    const result = await pool.query(
      `SELECT *
            FROM time_slots
            WHERE is_active = TRUE
            ORDER BY sort_order`,
    );

    res.json(result.rows);
  } catch (err) {
    console.error(err);

    res.status(500).json({
      message: SERVER_ERROR,
    });
  }
});

// START SERVER
app.listen(port, () => {
  console.log(`Server running on http://localhost:${port}`);
});
