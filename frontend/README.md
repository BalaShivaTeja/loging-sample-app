# Login Sample App - Frontend

A modern React frontend application with Tailwind CSS, featuring user authentication, protected routes, and a responsive dashboard.

## Features

- ✅ **Modern React** with hooks and functional components
- ✅ **Tailwind CSS** for beautiful, responsive design
- ✅ **React Router** for client-side routing
- ✅ **JWT Authentication** with automatic token refresh
- ✅ **Protected Routes** with authentication guards
- ✅ **Form Validation** with React Hook Form
- ✅ **Toast Notifications** for user feedback
- ✅ **Responsive Design** for all screen sizes
- ✅ **Clean Architecture** with organized components

## Tech Stack

- **Framework**: React 19 with Vite
- **Styling**: Tailwind CSS
- **Routing**: React Router DOM
- **Forms**: React Hook Form
- **HTTP Client**: Axios with interceptors
- **Icons**: Heroicons
- **Notifications**: React Hot Toast
- **Build Tool**: Vite

## Quick Start

### Prerequisites
- Node.js 16+ and npm
- Backend API running on http://localhost:8000

### Start Development Server
```bash
cd frontend
npm install
npm run dev
```

The application will be available at: **http://localhost:5173**

## Available Scripts

| Command | Description |
|---------|-------------|
| `npm run dev` | Start development server |
| `npm run build` | Build for production |
| `npm run preview` | Preview production build |
| `npm run lint` | Run ESLint |
| `./start.sh` | Start with setup check |

## Application Features

### Authentication Flow
- User registration with validation
- Secure login with JWT tokens
- Automatic token refresh
- Protected routes
- Profile management

### User Interface
- Responsive design for all devices
- Clean, modern interface
- Form validation with real-time feedback
- Toast notifications for user actions
- Loading states and error handling

## API Integration

The frontend connects to the backend API running on `http://localhost:8000`:

- **POST** `/api/auth/register` - User registration
- **POST** `/api/auth/login` - User login
- **GET** `/api/users/me` - Get current user
- **PUT** `/api/users/me` - Update user profile

## Project Structure

```
frontend/
├── src/
│   ├── components/
│   │   ├── auth/             # Login/Register forms
│   │   ├── common/           # Reusable components
│   │   └── layout/           # Layout components
│   ├── context/              # React Context (Auth)
│   ├── pages/                # Page components
│   ├── services/             # API services
│   ├── App.jsx               # Main app component
│   └── main.jsx              # React entry point
├── .env                      # Environment variables
├── package.json              # Dependencies
└── README.md                 # This file
```

For detailed documentation, see the complete README in the project directory.
