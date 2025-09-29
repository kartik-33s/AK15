# College Events Portal - Setup Guide

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ 
- npm or yarn
- Git
- Supabase account
- Firebase account
- Google AI/Gemini API key

## 🛠️ Development Setup

### 1. Clone and Install Dependencies

```bash
git clone <repository-url>
cd college-events-portal

# Install frontend dependencies
cd frontend
npm install

# Install backend dependencies
cd ../backend
npm install
```

### 2. Environment Configuration

#### Frontend (.env)
Create `frontend/.env` file:
```env
# Copy from frontend/.env.example and fill in your values
VITE_FIREBASE_API_KEY=your_firebase_api_key
VITE_FIREBASE_AUTH_DOMAIN=your_project.firebaseapp.com
VITE_FIREBASE_PROJECT_ID=your_project_id
VITE_SUPABASE_URL=your_supabase_project_url
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
VITE_API_BASE_URL=http://localhost:3001/api
VITE_GEMINI_API_KEY=your_gemini_api_key
```

#### Backend (.env)
Create `backend/.env` file:
```env
# Copy from backend/.env.example and fill in your values
PORT=3001
CLIENT_URL=http://localhost:5173
SUPABASE_URL=your_supabase_project_url
SUPABASE_SERVICE_ROLE_KEY=your_supabase_service_role_key
FIREBASE_PROJECT_ID=your_firebase_project_id
FIREBASE_CLIENT_EMAIL=your_service_account_email
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\n...\n-----END PRIVATE KEY-----\n"
JWT_SECRET=your_super_secret_jwt_secret
GEMINI_API_KEY=your_gemini_api_key
```

### 3. Database Setup

#### Option A: Using Supabase (Recommended)
1. Create a new Supabase project
2. Go to SQL Editor in Supabase dashboard
3. Copy and run the contents of `backend/src/database/schema.sql`
4. Optionally run `backend/src/database/seed.sql` for sample data

#### Option B: Using Render Postgres
1. Deploy using `render.yaml` (see deployment section)
2. Connect to your Render Postgres instance
3. Run the schema and seed files

### 4. Firebase Setup
1. Create a Firebase project
2. Enable Authentication with Email/Password and Google providers
3. Generate a service account key
4. Download the service account JSON and extract the required fields

### 5. Start Development Servers

```bash
# Terminal 1 - Backend
cd backend
npm run dev

# Terminal 2 - Frontend  
cd frontend
npm run dev
```

The application will be available at:
- Frontend: http://localhost:5173
- Backend API: http://localhost:3001
- API Health Check: http://localhost:3001/health

## 🚀 Deployment

### Automatic Deployment with Render

1. **Fork/Clone Repository**
   ```bash
   git clone <your-repo>
   cd college-events-portal
   ```

2. **Connect to Render**
   - Go to [Render Dashboard](https://dashboard.render.com)
   - Click "New" → "Blueprint"
   - Connect your GitHub repository
   - Render will automatically detect `render.yaml`

3. **Configure Environment Variables**
   The deployment will prompt you to set these environment variables:
   
   **Backend Variables:**
   - `SUPABASE_URL`
   - `SUPABASE_SERVICE_ROLE_KEY`  
   - `SUPABASE_ANON_KEY`
   - `FIREBASE_PROJECT_ID`
   - `FIREBASE_CLIENT_EMAIL`
   - `FIREBASE_PRIVATE_KEY`
   - `GEMINI_API_KEY`

   **Frontend Variables:**
   - `VITE_FIREBASE_API_KEY`
   - `VITE_FIREBASE_AUTH_DOMAIN`
   - `VITE_FIREBASE_PROJECT_ID`
   - `VITE_FIREBASE_STORAGE_BUCKET`
   - `VITE_FIREBASE_MESSAGING_SENDER_ID`
   - `VITE_FIREBASE_APP_ID`
   - `VITE_SUPABASE_URL`
   - `VITE_SUPABASE_ANON_KEY`
   - `VITE_GEMINI_API_KEY`

4. **Deploy**
   - Review and confirm the deployment
   - Render will build and deploy both services
   - Your app will be live at the provided URLs

### Manual Deployment

#### Frontend (Vercel)
```bash
cd frontend
npm install
npm run build

# Deploy to Vercel
npx vercel --prod
```

#### Backend (Render)
```bash
cd backend
npm install
npm run build

# Deploy using Render CLI or dashboard
```

## 🔧 Configuration Details

### Database Schema
The application uses PostgreSQL with the following main tables:
- `users` - User profiles and authentication
- `events` - Event information and metadata
- `registrations` - Event registrations and attendance
- `chat_messages` - AI chatbot conversation history

### Authentication Flow
1. Frontend uses Firebase Auth for authentication
2. Backend verifies Firebase tokens
3. User data synced with Supabase database
4. JWT tokens used for API authorization

### File Structure
```
college-events-portal/
├── frontend/              # React + TypeScript + Vite
│   ├── src/
│   │   ├── components/    # Reusable UI components
│   │   ├── pages/         # Page components
│   │   ├── store/         # Redux state management
│   │   ├── hooks/         # Custom React hooks
│   │   └── lib/           # Utility functions
│   └── public/            # Static assets
├── backend/               # Node.js + Express API
│   ├── src/
│   │   ├── routes/        # API endpoints
│   │   ├── controllers/   # Request handlers
│   │   ├── middleware/    # Express middleware
│   │   ├── services/      # Business logic
│   │   ├── config/        # Configuration files
│   │   └── database/      # Database schema and seeds
│   └── dist/              # Compiled JavaScript
├── shared/                # Shared types and utilities
└── docs/                  # Documentation
```

## 🧪 Testing

```bash
# Frontend tests
cd frontend
npm run test

# Backend tests  
cd backend
npm run test

# E2E tests
npm run test:e2e
```

## 📝 API Documentation

The API is documented using OpenAPI/Swagger. Visit `/api/docs` when the backend is running to see the interactive documentation.

### Key Endpoints:
- `GET /api/events` - List events with filtering
- `POST /api/events` - Create new event
- `POST /api/auth/login` - User login
- `POST /api/events/:id/register` - Register for event
- `POST /api/chat/message` - Send message to AI chatbot

## 🐛 Troubleshooting

### Common Issues:

1. **Build Errors**
   - Ensure Node.js 18+ is installed
   - Clear node_modules and reinstall: `rm -rf node_modules package-lock.json && npm install`

2. **Database Connection Issues**
   - Verify Supabase URL and keys are correct
   - Check if RLS policies are properly configured

3. **Authentication Issues**
   - Verify Firebase configuration
   - Ensure service account has proper permissions

4. **CORS Errors**  
   - Check `CLIENT_URL` in backend environment
   - Verify CORS configuration in Express setup

### Getting Help:
- Check the console for detailed error messages
- Review environment variable configuration
- Ensure all required services (Supabase, Firebase) are properly set up

## 🔄 Updates and Maintenance

### Regular Updates:
```bash
# Update dependencies
npm update

# Security audit
npm audit --fix
```

### Database Migrations:
- Schema changes should be applied via Supabase dashboard
- Always backup production data before major changes
- Test migrations on staging environment first

## 📊 Monitoring

### Production Monitoring:
- Use Render's built-in monitoring for uptime and performance
- Set up Supabase monitoring for database performance
- Configure Firebase monitoring for authentication metrics

### Logs:
- Backend logs are available in Render dashboard
- Frontend errors can be tracked via browser console
- Set up error reporting service (e.g., Sentry) for production

## 🚀 Performance Optimization

### Frontend:
- Images are optimized and served via CDN
- Code splitting implemented for better loading times
- Service worker for offline functionality

### Backend:
- Database queries optimized with proper indexing
- API responses cached where appropriate
- Rate limiting implemented for security

### Database:
- Regular VACUUM and ANALYZE operations
- Monitor query performance via Supabase dashboard
- Implement connection pooling for high traffic