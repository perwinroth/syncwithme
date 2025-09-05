# SyncWithMe - AI-Powered Collaborative Trip Planning Platform

## Project Overview
SyncWithMe is a full-stack web and mobile-responsive application that enables users to collaboratively plan trips through real-time chat, with AI agents intelligently extracting information and creating optimized itineraries.

## Core Features
- **Real-time Collaborative Chat**: Users can discuss and plan trips together
- **AI-Powered Information Extraction**: AI agents monitor conversations and extract relevant trip details
- **Intelligent Itinerary Generation**: Automatic creation of optimized travel plans based on chat context
- **Geographic Optimization**: Integration with Google Maps API for location-based planning
- **AI Recommendations**: ChatGPT and other AI services provide suggestions for activities and planning
- **Multi-platform Support**: Web application with mobile-responsive design

## Technical Stack

### Frontend
- **Framework**: Next.js 15.4.6
- **Language**: TypeScript
- **Styling**: Tailwind CSS v4
- **UI Components**: Radix UI

### Backend & Database
- **Database/Auth**: Supabase
  - Real-time subscriptions for chat
  - Authentication and user management
  - PostgreSQL database
- **API**: Next.js API routes

### AI & Microservices Architecture
- **AI Services**:
  - ChatGPT API for recommendations
  - Custom AI agents for information extraction
  - Natural Language Processing for chat analysis
- **External APIs**:
  - Google Maps API for geographic data
  - Weather APIs (TBD)
  - Flight/Hotel APIs (TBD)

### Infrastructure & DevOps
- **Version Control**: GitHub
- **Environments**: 
  - Development (dev)
  - Staging (stage)
  - Production (prod)
- **CI/CD**: GitHub Actions
- **Deployment**: TBD (likely Vercel for frontend, containerized microservices)

## Architecture Overview

```
┌─────────────────────────────────────────────────────────┐
│                     Frontend (Next.js)                   │
│                  - Chat Interface                        │
│                  - Itinerary Display                     │
│                  - Map Integration                       │
└─────────────────────────────────────────────────────────┘
                            │
                            ▼
┌─────────────────────────────────────────────────────────┐
│                    API Gateway                           │
│                 (Next.js API Routes)                     │
└─────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        ▼                   ▼                   ▼
┌──────────────┐   ┌──────────────┐   ┌──────────────┐
│   Supabase   │   │ AI Services  │   │  External    │
│   - Auth     │   │  - ChatGPT   │   │    APIs      │
│   - Database │   │  - Agents    │   │ - Google Maps│
│   - Realtime │   │  - NLP       │   │ - Weather    │
└──────────────┘   └──────────────┘   └──────────────┘
```

## Microservices

### Planned Services
1. **Chat Service**: Handle real-time messaging and collaboration
2. **AI Extraction Service**: Process chat messages and extract trip information
3. **Itinerary Service**: Generate and optimize travel plans
4. **Recommendation Service**: Provide AI-powered suggestions
5. **Location Service**: Handle geographic data and map integrations
6. **Notification Service**: Handle alerts and updates

## Key User Flows

1. **Trip Creation**
   - User creates a new trip collaboration room
   - Invites other users to join
   - Sets basic parameters (destination, dates, budget)

2. **Collaborative Planning**
   - Users chat in real-time about trip ideas
   - AI agents monitor conversation
   - Relevant information is extracted (places, activities, preferences)

3. **Itinerary Generation**
   - AI compiles extracted information
   - Considers geographic optimization
   - Generates day-by-day itinerary
   - Users can modify and approve

4. **Booking & Execution**
   - Integration with booking platforms (future)
   - Real-time updates during trip
   - Collaborative adjustments

## Development Guidelines

### Code Standards
- TypeScript for type safety
- ESLint configuration for code quality
- Prettier for code formatting
- Component-based architecture
- API-first design for microservices

### Testing Strategy
- Unit tests for business logic
- Integration tests for API endpoints
- E2E tests for critical user flows
- AI agent testing framework

### Security Considerations
- Authentication via Supabase Auth
- Row Level Security (RLS) in database
- API rate limiting
- Secure handling of API keys
- GDPR compliance for user data

## Environment Variables Required
```
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY=
OPENAI_API_KEY=
GOOGLE_MAPS_API_KEY=
```

## Commands
- `npm run dev` - Start development server
- `npm run build` - Build for production
- `npm run lint` - Run ESLint
- `npm run start` - Start production server

## Current Status
- ✅ Initial Next.js setup
- ✅ Supabase integration installed
- ⏳ Basic authentication setup
- ⏳ Chat interface implementation
- ⏳ AI agent framework
- ⏳ Microservices architecture
- ⏳ Google Maps integration

## Next Steps
1. Set up Supabase project and configure authentication
2. Create basic chat interface with real-time updates
3. Implement user authentication flow
4. Design database schema for trips, messages, and itineraries
5. Create first AI agent for information extraction
6. Integrate Google Maps API
7. Build itinerary generation service

## Contact & Team
- Project: SyncWithMe
- Repository: [GitHub URL]
- Environments:
  - Dev: [Dev URL]
  - Stage: [Stage URL]
  - Prod: [Production URL]