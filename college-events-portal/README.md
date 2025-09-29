# College Events Portal

A comprehensive, production-ready Events Management Portal for college campuses featuring modern design, seamless user experience, and intelligent AI assistance.

## 🚀 Features

- **Modern UI/UX**: React 18+ with TypeScript, Tailwind CSS, and Shadcn/ui
- **Authentication**: Firebase Auth with role-based access control
- **Database**: Supabase (PostgreSQL) for robust data management
- **AI Integration**: Google Gemini API powered chatbot
- **Real-time Features**: Live event updates and notifications
- **Responsive Design**: Mobile-first approach with dark/light theme
- **Admin Dashboard**: Comprehensive analytics and management tools

## 🛠️ Technology Stack

### Frontend
- **Framework**: React 18+ with TypeScript
- **Build Tool**: Vite
- **Styling**: Tailwind CSS + Shadcn/ui
- **State Management**: Redux Toolkit
- **Authentication**: Firebase Auth
- **Animations**: Framer Motion

### Backend
- **Framework**: Node.js with Express.js
- **Database**: Supabase (PostgreSQL)
- **AI Integration**: Google Gemini API
- **Authentication**: JWT tokens

### Deployment
- **Frontend**: Vercel
- **Backend**: Render.com
- **CDN**: Cloudflare
- **File Storage**: Supabase Storage

## 📁 Project Structure

```
college-events-portal/
├── frontend/          # React TypeScript application
├── backend/           # Node.js Express API
├── shared/           # Shared types and utilities
└── docs/             # Documentation
```

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ 
- npm or yarn
- Git

### Development Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd college-events-portal
   ```

2. **Install dependencies**
   ```bash
   # Frontend
   cd frontend
   npm install

   # Backend
   cd ../backend
   npm install
   ```

3. **Environment Setup**
   - Copy `.env.example` to `.env` in both frontend and backend directories
   - Configure your Firebase, Supabase, and Gemini API credentials

4. **Start development servers**
   ```bash
   # Frontend (runs on http://localhost:5173)
   cd frontend
   npm run dev

   # Backend (runs on http://localhost:3001)
   cd backend
   npm run dev
   ```

## 📖 Documentation

- [API Documentation](./docs/api.md)
- [Frontend Components](./docs/components.md)
- [Database Schema](./docs/database.md)
- [Deployment Guide](./docs/deployment.md)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🆘 Support

For support, email support@collegename.edu or create an issue in this repository.