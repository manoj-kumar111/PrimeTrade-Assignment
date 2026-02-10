# PrimeTrade Backend Developer Assignment

A **scalable REST API** with **JWT authentication**, **role-based access control**, and a modern **React frontend** for task management.

![Node.js](https://img.shields.io/badge/Node.js-18+-green)
![MongoDB](https://img.shields.io/badge/MongoDB-6+-green)
![React](https://img.shields.io/badge/React-18+-blue)
![Express](https://img.shields.io/badge/Express-4.18-lightgrey)

## 📋 Features

### Backend (Primary Focus)
- ✅ User registration & login with **bcrypt** password hashing
- ✅ **JWT-based authentication** with token expiration
- ✅ **Role-based access control** (User vs Admin)
- ✅ Complete **CRUD APIs** for task management
- ✅ **API versioning** (v1)
- ✅ Comprehensive **error handling**
- ✅ **Input validation** & sanitization (express-validator)
- ✅ **Rate limiting** to prevent abuse
- ✅ **Swagger/OpenAPI documentation**
- ✅ **Security headers** (Helmet.js) & CORS configuration

### Frontend (Supportive)
- ✅ Built with **React** + **Vite** + **Tailwind CSS**
- ✅ User **registration** & **login** pages
- ✅ **Protected dashboard** with JWT verification
- ✅ **Task CRUD operations** (Create, Read, Update, Delete)
- ✅ **Real-time statistics** dashboard
- ✅ **Filtering** by status & priority
- ✅ **Role-based UI** (Admin can delete tasks)
- ✅ **Toast notifications** for user feedback
- ✅ Modern, responsive design

## 🏗️ Technology Stack

### Backend
- **Runtime**: Node.js 18+
- **Framework**: Express.js
- **Database**: MongoDB (Mongoose ODM)
- **Authentication**: JWT (jsonwebtoken) + bcryptjs
- **Validation**: express-validator
- **Documentation**: Swagger (swagger-ui-express, swagger-jsdoc)
- **Security**: Helmet, CORS, express-rate-limit

### Frontend
- **Framework**: React 18
- **Build Tool**: Vite
- **Routing**: React Router v6
- **Styling**: Tailwind CSS
- **HTTP Client**: Axios
- **Notifications**: react-hot-toast

## 📁 Project Structure

```
primetrade-assignment/
├── backend/
│   ├── config/
│   │   ├── database.js          # MongoDB connection
│   │   └── swagger.js            # API documentation config
│   ├── controllers/
│   │   ├── authController.js     # Authentication logic
│   │   └── taskController.js     # Task CRUD logic
│   ├── middleware/
│   │   ├── auth.js               # JWT verification & RBAC
│   │   ├── errorHandler.js       # Global error handling
│   │   └── validator.js          # Input validation rules
│   ├── models/
│   │   ├── User.js               # User schema
│   │   └── Task.js               # Task schema
│   ├── routes/
│   │   └── v1/
│   │       ├── auth.js           # Auth routes
│   │       └── tasks.js          # Task routes
│   ├── .env                      # Environment variables
│   ├── .env.example              # Environment template
│   ├── server.js                 # Entry point
│   └── package.json
│
├── frontend/
│   ├── src/
│   │   ├── components/
│   │   │   └── ProtectedRoute.jsx
│   │   ├── pages/
│   │   │   ├── Login.jsx
│   │   │   ├── Register.jsx
│   │   │   └── Dashboard.jsx
│   │   ├── services/
│   │   │   └── api.js            # Axios instance
│   │   ├── App.jsx
│   │   ├── main.jsx
│   │   └── index.css
│   ├── index.html
│   ├── vite.config.js
│   ├── tailwind.config.js
│   └── package.json
│
├── postman_collection.json       # API testing collection
├── SCALABILITY.md                # Scalability documentation
├── README.md                     # This file
└── .gitignore
```

## 🚀 Getting Started

### Prerequisites
- Node.js 18+ installed
- MongoDB installed and running locally
- npm or yarn package manager

### Installation

#### 1. Clone the Repository
```bash
git clone <repository-url>
cd primetrade-assignment
```

#### 2. Setup Backend
```bash
cd backend
npm install

# Copy environment template and configure
copy .env.example .env
# Edit .env with your settings

# Start the server
npm run dev
```

The backend will run on **http://localhost:5000**

#### 3. Setup Frontend
```bash
cd frontend
npm install

# Start the development server
npm run dev
```

The frontend will run on **http://localhost:5173**

### Environment Variables

Create `backend/.env` file with the following:

```env
# Server Configuration
PORT=5000
NODE_ENV=development

# Database
MONGODB_URI=mongodb://localhost:27017/primetrade_assignment

# JWT
JWT_SECRET=your_super_secret_jwt_key_change_this_in_production
JWT_EXPIRE=7d

# CORS
CLIENT_URL=http://localhost:5173
```

## 📚 API Documentation

### Access Swagger UI
Once the backend is running, visit:
```
http://localhost:5000/api-docs
```

### Import Postman Collection
1. Open Postman
2. Click **Import**
3. Select `postman_collection.json` from the project root
4. Set `base_url` variable to `http://localhost:5000/api/v1`

### API Endpoints

#### Authentication
| Method | Endpoint | Description | Auth Required |
|--------|----------|-------------|---------------|
| POST | `/api/v1/auth/register` | Register new user | No |
| POST | `/api/v1/auth/login` | Login user | No |
| GET | `/api/v1/auth/profile` | Get user profile | Yes |
| PUT | `/api/v1/auth/profile` | Update profile | Yes |

#### Tasks
| Method | Endpoint | Description | Auth Required | Admin Only |
|--------|----------|-------------|---------------|------------|
| GET | `/api/v1/tasks` | Get all tasks | Yes | No* |
| POST | `/api/v1/tasks` | Create new task | Yes | No |
| GET | `/api/v1/tasks/:id` | Get task by ID | Yes | No* |
| PUT | `/api/v1/tasks/:id` | Update task | Yes | No* |
| DELETE | `/api/v1/tasks/:id` | Delete task | Yes | Yes |
| GET | `/api/v1/tasks/stats` | Get task statistics | Yes | No* |

*Regular users can only access their own tasks. Admins can access all tasks.

### Example Requests

#### Register a User
```bash
POST http://localhost:5000/api/v1/auth/register
Content-Type: application/json

{
  "name": "John Doe",
  "email": "john@example.com",
  "password": "password123",
  "role": "user"
}
```

#### Login
```bash
POST http://localhost:5000/api/v1/auth/login
Content-Type: application/json

{
  "email": "john@example.com",
  "password": "password123"
}

Response:
{
  "success": true,
  "message": "Login successful",
  "data": {
    "user": { ... },
    "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
  }
}
```

#### Create Task
```bash
POST http://localhost:5000/api/v1/tasks
Authorization: Bearer YOUR_JWT_TOKEN
Content-Type: application/json

{
  "title": "Complete project documentation",
  "description": "Write comprehensive README and API docs",
  "status": "pending",
  "priority": "high",
  "dueDate": "2026-02-15"
}
```

## 🎯 Database Schema

### User Model
```javascript
{
  name: String (required, 2-50 chars),
  email: String (required, unique, valid email),
  password: String (required, hashed, min 6 chars),
  role: Enum ['user', 'admin'] (default: 'user'),
  isActive: Boolean (default: true),
  createdAt: Date,
  updatedAt: Date
}
```

### Task Model
```javascript
{
  title: String (required, 3-100 chars),
  description: String (optional, max 500 chars),
  status: Enum ['pending', 'in-progress', 'completed', 'cancelled'],
  priority: Enum ['low', 'medium', 'high', 'urgent'],
  assignedTo: ObjectId (ref: User, required),
  dueDate: Date (optional, must be future date),
  completedAt: Date (auto-set when status='completed'),
  createdAt: Date,
  updatedAt: Date
}
```

## 🔒 Security Features

1. **Password Hashing**: bcrypt with salt rounds = 10
2. **JWT Authentication**: Secure token-based auth with expiration
3. **Input Validation**: express-validator for all inputs
4. **SQL Injection Prevention**: Mongoose parameterized queries
5. **XSS Protection**: Helmet.js security headers
6. **CORS**: Configured for specific origins
7. **Rate Limiting**: Max 100 requests per 15 minutes per IP
8. **Role-Based Access**: User vs Admin permissions

## 🧪 Testing the Application

### Manual Testing Steps

1. **Start MongoDB**
   ```bash
   mongod
   ```

2. **Start Backend**
   ```bash
   cd backend
   npm run dev
   ```

3. **Start Frontend**
   ```bash
   cd frontend
   npm run dev
   ```

4. **Test Authentication Flow**
   - Open http://localhost:5173
   - Register a new user (select "Regular User")
   - Login with credentials
   - Verify dashboard access

5. **Test CRUD Operations**
   - Create a new task
   - Update task status/priority
   - Register an admin user
   - Login as admin
   - Delete a task (admin only)

6. **Test API via Swagger**
   - Visit http://localhost:5000/api-docs
   - Try endpoints interactively
   - Use "Authorize" button to add JWT token

## 📊 Scalability

See **[SCALABILITY.md](./SCALABILITY.md)** for detailed documentation on:
- Horizontal scaling with load balancers
- Database replication & sharding
- Redis caching strategies
- Microservices migration path
- Monitoring & observability
- Deployment strategies (Docker, Kubernetes)
- Performance optimizations

## 🎨 Frontend Features

- **Modern UI**: Clean, professional design with Tailwind CSS
- **Responsive**: Works on desktop, tablet, and mobile
- **Real-time Stats**: Dashboard shows task statistics
- **Filtering**: Filter tasks by status and priority
- **Role-Based UI**: Admin sees delete buttons, users don't
- **Error Handling**: Clear error messages and toast notifications
- **Loading States**: Spinners during API calls
- **Form Validation**: Client-side validation before submission

## 🔧 Development

### Backend Development
```bash
cd backend
npm run dev    # Start with nodemon (auto-reload)
```

### Frontend Development
```bash
cd frontend
npm run dev    # Start Vite dev server
```

### Production Build
```bash
# Backend
cd backend
npm start

# Frontend
cd frontend
npm run build    # Creates dist/ folder
npm run preview  # Preview production build
```

## 📝 API Response Format

### Success Response
```json
{
  "success": true,
  "message": "Operation successful",
  "data": { ... }
}
```

### Error Response
```json
{
  "success": false,
  "message": "Error description",
  "errors": [ ... ]  // Validation errors (optional)
}
```

## 🌟 Key Features Implemented

### Backend Excellence
- ✅ Modular MVC architecture
- ✅ Middleware-based request pipeline
- ✅ Centralized error handling
- ✅ Database connection pooling
- ✅ Graceful shutdown handling
- ✅ Environment-based configuration
- ✅ API versioning for future updates

### Frontend Excellence
- ✅ Component-based architecture
- ✅ Axios interceptors for auth
- ✅ Protected routes
- ✅ Persistent authentication
- ✅ Optimistic UI updates
- ✅ Responsive design patterns

## 🚀 Deployment Readiness

The application is production-ready with:
- Environment variable configuration
- Error logging and monitoring hooks
- Security best practices
- Scalable architecture
- Docker support ready (add Dockerfile)
- CI/CD pipeline ready

## 📧 Contact

For questions or feedback about this assignment:
- **Email**: [Your Email]
- **GitHub**: [Your GitHub Profile]

## 📄 License

This project is created for the PrimeTrade Backend Developer Internship assignment.

---

**Assignment completed by**: [Your Name]  
**Date**: February 2026  
**Time Taken**: ~2 hours  
**Technologies**: Node.js, Express, MongoDB, React, JWT, Tailwind CSS
