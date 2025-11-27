# Reservation POS Backend

Rails API backend for the Campground Reservation Point of Sale system.

## Setup

1. Install dependencies:
```bash
bundle install
```

2. Configure database in `.env`:
```
DB_HOST=localhost
DB_PORT=5432
DB_USERNAME=postgres
DB_PASSWORD=your_password
DB_NAME=reservation_pos_development
DB_TEST_NAME=reservation_pos_test
SECRET_KEY_BASE=your_secret_key_base
```

3. Create and setup database:
```bash
rails db:create
rails db:migrate
rails db:seed
```

4. Start the server:
```bash
rails server
```

The API will be available at `http://localhost:3000`

## API Endpoints

- `POST /api/v1/auth/login` - Login
- `DELETE /api/v1/auth/logout` - Logout
- `GET /api/v1/products` - List campsites
- `GET /api/v1/categories` - List categories
- `GET /api/v1/reservations` - List reservations
- `POST /api/v1/reservations` - Create reservation
- `POST /api/v1/reservations/:id/confirm` - Confirm reservation
- `GET /api/v1/group_bookings` - List group bookings

## Default Users

- Admin: `admin@campground.com` / `password123`
- Operator: `operator@campground.com` / `password123`
