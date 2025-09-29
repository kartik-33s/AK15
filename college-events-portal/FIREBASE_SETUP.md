# Firebase Authentication Setup Guide

## 🔥 Firebase Configuration Already Applied

Your Firebase project `attendk-15` has been configured in the application. Here's what's been set up and what you need to do next:

### ✅ What's Already Configured:

1. **Frontend Firebase Config**:
   - Project ID: `attendk-15`
   - All client-side configuration ready
   - Authentication, Google provider setup

2. **Backend Firebase Config**:
   - Server-side Firebase Admin SDK setup
   - Token verification middleware
   - User profile synchronization

3. **Authentication Flow**:
   - Login/Register components with Firebase Auth
   - Google OAuth integration
   - Email/password authentication
   - Token-based API authentication

## 🚀 Next Steps to Complete Setup:

### 1. Enable Authentication in Firebase Console

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Select your project: `attendk-15`
3. Navigate to **Authentication** → **Sign-in method**
4. Enable the following sign-in providers:
   
   **Email/Password:**
   - Click on "Email/Password"
   - Toggle "Enable" to ON
   - Save

   **Google:**
   - Click on "Google"
   - Toggle "Enable" to ON
   - Add your support email
   - Save

### 2. Generate Service Account Key

1. In Firebase Console, go to **Project Settings** (gear icon)
2. Navigate to **Service accounts** tab
3. Click **Generate new private key**
4. Download the JSON file
5. Extract these values from the JSON:
   - `client_email` → Goes to `FIREBASE_CLIENT_EMAIL`
   - `private_key` → Goes to `FIREBASE_PRIVATE_KEY`

### 3. Update Environment Variables

**Frontend (.env):**
```env
# Already configured with your Firebase config
VITE_FIREBASE_API_KEY=AIzaSyBfImgYTBjdIrJoUPmuplnykPI1ku5R8uk
VITE_FIREBASE_AUTH_DOMAIN=attendk-15.firebaseapp.com
VITE_FIREBASE_PROJECT_ID=attendk-15
VITE_FIREBASE_STORAGE_BUCKET=attendk-15.firebasestorage.app
VITE_FIREBASE_MESSAGING_SENDER_ID=348324596509
VITE_FIREBASE_APP_ID=1:348324596509:web:a1c8673f321755e6eeeff4
VITE_FIREBASE_MEASUREMENT_ID=G-XT222XL96W

# Add these (you need to get from your accounts)
VITE_SUPABASE_URL=https://your-project.supabase.co
VITE_SUPABASE_ANON_KEY=your_supabase_anon_key
VITE_GEMINI_API_KEY=your_gemini_api_key
```

**Backend (.env):**
```env
# Server Configuration
PORT=3001
CLIENT_URL=http://localhost:5173

# Firebase (Project ID already set)
FIREBASE_PROJECT_ID=attendk-15
FIREBASE_CLIENT_EMAIL=firebase-adminsdk-xyz@attendk-15.iam.gserviceaccount.com
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nYOUR_PRIVATE_KEY_HERE\n-----END PRIVATE KEY-----\n"

# Add these (you need to set up)
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key
JWT_SECRET=your-super-secret-key
GEMINI_API_KEY=your_gemini_api_key
```

### 4. Set Up Supabase Database

1. Create account at [Supabase](https://supabase.com)
2. Create a new project
3. Go to SQL Editor
4. Run the schema from: `backend/src/database/schema.sql`
5. Optionally run seed data: `backend/src/database/seed.sql`
6. Get your project URL and anon key from Settings → API

### 5. Test the Authentication

1. Start both servers:
   ```bash
   # Terminal 1 - Backend
   cd backend && npm run dev
   
   # Terminal 2 - Frontend
   cd frontend && npm run dev
   ```

2. Navigate to `http://localhost:5173`
3. Try creating an account with:
   - Email/password
   - Google OAuth

## 🔐 Security Notes

### Firebase Security Rules

Add these to your Firebase project:

**Firestore Rules** (if using Firestore):
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own profile
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    // Events are readable by all, writable by authenticated users
    match /events/{eventId} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

**Storage Rules** (if using Firebase Storage):
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /users/{userId}/{allPaths=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
    
    match /events/{allPaths=**} {
      allow read: if true;
      allow write: if request.auth != null;
    }
  }
}
```

### Environment Security

- Never commit `.env` files to version control
- Use different Firebase projects for development/production
- Regenerate service account keys if compromised
- Set up Firebase App Check for production

## 🧪 Testing Authentication

### Manual Testing Checklist:

1. **Email Registration:**
   - [ ] Can create account with email/password
   - [ ] Email verification sent
   - [ ] User profile created in Supabase
   - [ ] JWT token works for API calls

2. **Email Login:**
   - [ ] Can login with email/password
   - [ ] Redirected to appropriate page
   - [ ] User data loaded correctly

3. **Google OAuth:**
   - [ ] Google popup opens correctly
   - [ ] User profile synced from Google
   - [ ] Can login on subsequent visits

4. **Protected Routes:**
   - [ ] Unauthenticated users redirected to login
   - [ ] Authenticated users can access protected pages
   - [ ] API endpoints respect authentication

### API Testing with cURL:

```bash
# Test token verification
curl -X POST http://localhost:3001/api/auth/verify-token \
  -H "Content-Type: application/json" \
  -d '{"token": "your_firebase_token_here"}'

# Test authenticated endpoint
curl -X GET http://localhost:3001/api/auth/me \
  -H "Authorization: Bearer your_firebase_token_here"
```

## 🐛 Common Issues & Solutions

### Issue: "Firebase Admin SDK not initialized"
**Solution:** Make sure service account credentials are properly set in environment variables.

### Issue: "Token verification failed"
**Solution:** Check that the project ID matches between frontend and backend configurations.

### Issue: "User not found in database"
**Solution:** Ensure the profile sync endpoint is being called after Firebase authentication.

### Issue: "CORS errors"
**Solution:** Verify `CLIENT_URL` in backend environment matches your frontend URL.

### Issue: "Google OAuth popup blocked"
**Solution:** Ensure popups are allowed in browser settings.

## 📚 Additional Resources

- [Firebase Auth Documentation](https://firebase.google.com/docs/auth)
- [Supabase Documentation](https://supabase.com/docs)
- [React Firebase Hooks](https://github.com/CSFrequency/react-firebase-hooks)
- [Firebase Admin SDK](https://firebase.google.com/docs/admin/setup)

## 🎉 Next Steps

Once authentication is working:

1. ✅ Authentication system (DONE)
2. 🔄 Set up event management system
3. 🔄 Create admin dashboard
4. 🔄 Integrate AI chatbot
5. 🔄 Add responsive design
6. 🔄 Deploy to production

Your authentication system is now fully integrated and ready to use! The next step is to set up your external services (Supabase, Gemini API) and test the complete authentication flow.