# Login Sample App - Backend

A secure FastAPI backend application with JWT authentication, user management, and PostgreSQL database.

## Features

- ✅ User Registration and Authentication
- ✅ JWT Token-based Security
- ✅ Password Hashing with bcrypt
- ✅ PostgreSQL Database Integration
- ✅ Database Migrations with Alembic
- ✅ Input Validation with Pydantic
- ✅ CORS Support for Frontend Integration
- ✅ Health Check Endpoints
- ✅ Comprehensive Error Handling

## Tech Stack

- **Framework**: FastAPI
- **Database**: PostgreSQL
- **ORM**: SQLAlchemy
- **Authentication**: JWT (JSON Web Tokens)
- **Password Hashing**: bcrypt
- **Migrations**: Alembic
- **Validation**: Pydantic

## Project Structure

```
backend/
├── app/
│   ├── __init__.py
│   ├── main.py              # FastAPI application
│   ├── config.py            # Configuration settings
│   ├── database.py          # Database connection
│   ├── models/
│   │   ├── __init__.py
│   │   └── user.py          # User model
│   ├── schemas/
│   │   ├── __init__.py
│   │   └── user.py          # Pydantic schemas
│   ├── auth/
│   │   ├── __init__.py
│   │   ├── jwt_handler.py   # JWT utilities
│   │   └── password_utils.py # Password hashing
│   ├── middleware/
│   │   ├── __init__.py
│   │   └── auth_middleware.py # Authentication middleware
│   └── routes/
│       ├── __init__.py
│       ├── auth.py          # Authentication routes
│       └── user.py          # User management routes
├── alembic/                 # Database migrations
├── venv/                    # Virtual environment
├── requirements.txt         # Dependencies
├── .env                     # Environment variables
├── setup_db.sh             # Database setup script
├── start.sh                # Server startup script
└── test_api.py             # API testing script
```

## Setup Instructions

### Prerequisites

- Python 3.8+
- PostgreSQL
- pip

### 1. Clone and Navigate

```bash
cd /path/to/LoginSampleApp/backend
```

### 2. Create Virtual Environment

```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure Environment

Create or update `.env` file:

```env
DATABASE_URL=postgresql://postgres:postgres@localhost:5432/loginapp
SECRET_KEY=your-super-secret-key-change-this-in-production-make-it-very-long-and-random
ENVIRONMENT=development
ALLOWED_ORIGINS=http://localhost:3000,http://localhost:5173
```

### 5. Setup Database

Make sure PostgreSQL is running, then:

```bash
./setup_db.sh
```

This script will:
- Create the database if it doesn't exist
- Generate initial migration
- Run migrations to create tables

### 6. Start the Server

```bash
uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload
```

The API will be available at:
- **API Base**: http://localhost:8000
- **API Docs**: http://localhost:8000/docs
- **ReDoc**: http://localhost:8000/redoc

## API Endpoints

### Authentication

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/auth/register` | Register new user | No |
| POST | `/api/auth/login` | Login user | No |
| POST | `/api/auth/refresh` | Refresh access token | No |

### User Management

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/api/users/me` | Get current user profile | Yes |
| PUT | `/api/users/me` | Update current user profile | Yes |
| DELETE | `/api/users/me` | Deactivate current user account | Yes |

### System

| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| GET | `/` | Root endpoint | No |
| GET | `/health` | Health check | No |

## API Usage Examples

### Register User

```bash
curl -X POST "http://localhost:8000/api/auth/register" \
     -H "Content-Type: application/json" \
     -d '{
       "email": "user@example.com",
       "username": "testuser",
       "password": "securepassword123",
       "first_name": "John",
       "last_name": "Doe"
     }'
```

### Login

```bash
curl -X POST "http://localhost:8000/api/auth/login" \
     -H "Content-Type: application/json" \
     -d '{
       "email": "user@example.com",
       "password": "securepassword123"
     }'
```

### Access Protected Endpoint

```bash
curl -X GET "http://localhost:8000/api/users/me" \
     -H "Authorization: Bearer YOUR_ACCESS_TOKEN"
```

## Testing

### Run API Tests

```bash
# Make sure the server is running first
./start.sh

# In another terminal
python test_api.py
```

### Manual Testing

Visit http://localhost:8000/docs for interactive API documentation.

## Database Schema

### Users Table

```sql
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    username VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
```

## Security Features

- **Password Hashing**: bcrypt with salt
- **JWT Tokens**: Access and refresh token mechanism
- **Input Validation**: Pydantic schemas with custom validators
- **CORS**: Configurable allowed origins
- **SQL Injection Protection**: SQLAlchemy ORM
- **Error Handling**: Secure error responses

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `DATABASE_URL` | PostgreSQL connection string | `postgresql://postgres:postgres@localhost:5432/loginapp` |
| `SECRET_KEY` | JWT signing secret | (required in production) |
| `ENVIRONMENT` | Environment mode | `development` |
| `ALLOWED_ORIGINS` | CORS allowed origins | `http://localhost:3000,http://localhost:5173` |

## Development

### Database Migrations

```bash
# Generate new migration
alembic revision --autogenerate -m "Migration description"

# Apply migrations
alembic upgrade head

# Rollback migration
alembic downgrade -1
```

### Adding New Dependencies

```bash
pip install package_name
pip freeze > requirements.txt
```

## Troubleshooting

### Common Issues

1. **PostgreSQL Connection Error**
   - Ensure PostgreSQL is running
   - Check database credentials in `.env`
   - Verify database exists

2. **Import Errors**
   - Activate virtual environment
   - Install dependencies: `pip install -r requirements.txt`
   - Check PYTHONPATH

3. **Migration Errors**
   - Check database connection
   - Ensure models are imported in `alembic/env.py`
   - Verify Alembic configuration

### Logs

Server logs are printed to console when running with `--reload` flag.

## Production Deployment

### Security Checklist

- [ ] Change default secret key
- [ ] Use environment variables for sensitive data
- [ ] Enable HTTPS
- [ ] Configure proper CORS origins
- [ ] Set up database connection pooling
- [ ] Implement rate limiting
- [ ] Set up monitoring and logging

### Docker Support

The application is ready for containerization. See the main project README for Docker setup.

## Contributing

1. Follow PEP 8 style guidelines
2. Add tests for new features
3. Update documentation
4. Ensure all tests pass

## License

This project is part of the LoginSampleApp and follows the same license terms.
