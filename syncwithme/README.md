# SyncWithMe - AI-Powered Collaborative Trip Planning

An innovative platform that combines real-time collaboration with AI intelligence to help groups plan perfect trips together.

## 🚀 Features

- **Real-time Collaborative Chat**: Plan trips with friends in real-time
- **AI Information Extraction**: Automatically extract destinations, dates, and preferences from conversations
- **Smart Itinerary Generation**: Get optimized travel plans based on location, time, and group preferences
- **Mobile-First Design**: Works seamlessly on desktop and mobile devices

## 🛠 Tech Stack

- **Frontend**: Next.js 15, TypeScript, Tailwind CSS
- **Backend**: Supabase (PostgreSQL, Authentication, Real-time)
- **AI**: OpenAI GPT API, Custom extraction agents
- **Maps**: Google Maps API
- **Deployment**: Vercel (Frontend), Docker (Microservices)

## 📁 Project Structure

```
syncwithme/
├── frontend/           # Next.js application
├── microservices/      # AI and service backends
├── database/           # Database schemas
├── infrastructure/     # Docker & deployment configs
└── docs/               # Documentation
```

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- Supabase account

### Setup

1. **Clone and install**
   ```bash
   git clone <your-repo>
   cd syncwithme/frontend
   npm install
   ```

2. **Configure environment**
   ```bash
   cp .env.local.example .env.local
   # Add your Supabase credentials
   ```

3. **Set up database**
   - Create Supabase project
   - Run `database/schema.sql` in Supabase SQL Editor

4. **Start development**
   ```bash
   npm run dev
   ```

5. **Open application**
   - Visit [http://localhost:3000](http://localhost:3000)
   - Register an account
   - Start planning trips!

For detailed setup instructions, see [SETUP.md](./SETUP.md).

## 📊 Current Progress

**Phase 1: Foundation - ✅ 95% Complete**
- [x] Database schema & authentication
- [x] Frontend structure & components
- [x] Landing page & user flows
- [x] Protected routes & middleware

**Phase 2: Core Features - 🔄 Next**
- [ ] Trip creation & management
- [ ] Real-time chat implementation
- [ ] Member invitation system

**Phase 3: AI Integration - ⏳ Planned**
- [ ] OpenAI API integration
- [ ] Information extraction agents
- [ ] Basic recommendations

See [IMPLEMENTATION_PLAN.md](./IMPLEMENTATION_PLAN.md) for the complete roadmap.

## 🔗 Documentation

- [🏗️ Implementation Plan](./IMPLEMENTATION_PLAN.md) - Complete development roadmap
- [📋 Project Structure](./PROJECT_STRUCTURE.md) - Architecture overview
- [🤖 Claude Context](./CLAUDE.md) - AI development context
- [📈 Progress Tracker](./PROGRESS.md) - Current status
- [⚙️ Setup Guide](./SETUP.md) - Detailed setup instructions

## 🧪 Testing the Setup

After setup, test these key flows:

1. **Landing page** at `/` - Should show marketing page
2. **Registration** at `/register` - Create new account
3. **Login** at `/login` - Sign in with credentials
4. **Dashboard** at `/dashboard` - Protected route after login
5. **Authentication redirect** - Try accessing `/dashboard` without login

## 🎯 Next Steps

Ready to contribute? Here's what to work on next:

1. **Complete Phase 1**: Set up your own Supabase project
2. **Start Phase 2**: Begin with trip creation functionality
3. **Add real-time chat**: Implement Supabase Realtime
4. **Integrate AI**: Add OpenAI for smart suggestions

## 🤝 Contributing

This project follows a phase-based development approach. Each phase builds upon the previous one with working deployments at each milestone.

## 📄 License

[MIT License](LICENSE)

---

**Built with ❤️ for collaborative travel planning**