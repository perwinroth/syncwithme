# SyncWithMe Project Structure

## Current Structure
```
syncwithme/
├── my-app/                    # Next.js Frontend Application
│   ├── app/                   # App Router pages
│   │   ├── layout.tsx         # Root layout
│   │   ├── page.tsx           # Home page
│   │   └── globals.css        # Global styles
│   ├── public/                # Static assets
│   ├── package.json           # Dependencies
│   └── tsconfig.json          # TypeScript config
├── CLAUDE.md                  # Project context for AI assistance
└── PROJECT_STRUCTURE.md       # This file
```

## Proposed Full Structure
```
syncwithme/
├── frontend/                  # Next.js Frontend (rename from my-app)
│   ├── app/
│   │   ├── (auth)/           # Authentication routes
│   │   │   ├── login/
│   │   │   ├── register/
│   │   │   └── forgot-password/
│   │   ├── (dashboard)/      # Protected routes
│   │   │   ├── trips/        # Trip management
│   │   │   ├── chat/         # Chat interface
│   │   │   ├── itinerary/    # Itinerary views
│   │   │   └── profile/      # User profile
│   │   ├── api/              # API routes
│   │   │   ├── auth/
│   │   │   ├── trips/
│   │   │   ├── chat/
│   │   │   └── ai/
│   │   ├── layout.tsx
│   │   └── page.tsx
│   ├── components/
│   │   ├── ui/               # Reusable UI components
│   │   ├── chat/             # Chat-specific components
│   │   ├── maps/             # Map components
│   │   ├── itinerary/        # Itinerary components
│   │   └── layout/           # Layout components
│   ├── lib/
│   │   ├── supabase/         # Supabase client config
│   │   ├── ai/               # AI service integrations
│   │   ├── maps/             # Google Maps utilities
│   │   └── utils/            # Helper functions
│   ├── hooks/                # Custom React hooks
│   ├── types/                # TypeScript type definitions
│   └── styles/               # Additional styles
│
├── backend/                   # Backend Services
│   ├── api-gateway/          # Main API Gateway
│   │   ├── src/
│   │   ├── tests/
│   │   └── package.json
│   └── shared/               # Shared utilities
│       ├── database/         # Database schemas
│       ├── types/            # Shared types
│       └── utils/            # Shared utilities
│
├── microservices/            # Microservices Architecture
│   ├── chat-service/         # Real-time chat handling
│   │   ├── src/
│   │   │   ├── handlers/     # WebSocket handlers
│   │   │   ├── models/       # Data models
│   │   │   └── services/     # Business logic
│   │   ├── tests/
│   │   ├── Dockerfile
│   │   └── package.json
│   │
│   ├── ai-extraction/        # AI Information Extraction
│   │   ├── src/
│   │   │   ├── agents/       # AI agents
│   │   │   ├── processors/   # Text processors
│   │   │   └── models/       # ML models
│   │   ├── tests/
│   │   ├── requirements.txt  # Python deps
│   │   └── Dockerfile
│   │
│   ├── itinerary-service/    # Itinerary Generation
│   │   ├── src/
│   │   │   ├── generators/   # Itinerary builders
│   │   │   ├── optimizers/   # Route optimization
│   │   │   └── templates/    # Itinerary templates
│   │   ├── tests/
│   │   ├── Dockerfile
│   │   └── package.json
│   │
│   ├── recommendation/       # AI Recommendations
│   │   ├── src/
│   │   │   ├── providers/    # AI providers (ChatGPT, etc)
│   │   │   ├── analyzers/    # Preference analysis
│   │   │   └── rankers/      # Recommendation ranking
│   │   ├── tests/
│   │   ├── requirements.txt
│   │   └── Dockerfile
│   │
│   ├── location-service/     # Geographic Services
│   │   ├── src/
│   │   │   ├── geocoding/    # Address resolution
│   │   │   ├── routing/      # Route planning
│   │   │   └── places/       # Places API integration
│   │   ├── tests/
│   │   ├── Dockerfile
│   │   └── package.json
│   │
│   └── notification/         # Notification Service
│       ├── src/
│       │   ├── email/        # Email notifications
│       │   ├── push/         # Push notifications
│       │   └── websocket/    # Real-time updates
│       ├── tests/
│       ├── Dockerfile
│       └── package.json
│
├── infrastructure/           # Infrastructure as Code
│   ├── docker/              # Docker configurations
│   │   ├── docker-compose.dev.yml
│   │   ├── docker-compose.stage.yml
│   │   └── docker-compose.prod.yml
│   ├── kubernetes/          # K8s manifests (if needed)
│   │   ├── deployments/
│   │   ├── services/
│   │   └── configs/
│   └── terraform/           # Cloud infrastructure
│       ├── environments/
│       │   ├── dev/
│       │   ├── stage/
│       │   └── prod/
│       └── modules/
│
├── .github/                 # GitHub configurations
│   ├── workflows/           # GitHub Actions
│   │   ├── ci.yml          # Continuous Integration
│   │   ├── cd-dev.yml      # Deploy to Dev
│   │   ├── cd-stage.yml    # Deploy to Stage
│   │   └── cd-prod.yml     # Deploy to Production
│   ├── PULL_REQUEST_TEMPLATE.md
│   └── ISSUE_TEMPLATE/
│
├── scripts/                 # Utility scripts
│   ├── setup.sh            # Initial setup
│   ├── deploy.sh           # Deployment scripts
│   └── migrate.sh          # Database migrations
│
├── docs/                    # Documentation
│   ├── api/                # API documentation
│   ├── architecture/       # Architecture decisions
│   ├── setup/              # Setup guides
│   └── deployment/         # Deployment guides
│
├── tests/                   # E2E and Integration tests
│   ├── e2e/                # End-to-end tests
│   ├── integration/        # Integration tests
│   └── fixtures/           # Test data
│
├── .env.example            # Environment variables template
├── .gitignore              # Git ignore rules
├── README.md               # Project README
├── CLAUDE.md               # AI context file
├── PROJECT_STRUCTURE.md    # This file
└── package.json            # Root package.json for workspaces
```

## Database Schema (Supabase/PostgreSQL)

### Core Tables
- **users**: User accounts and profiles
- **trips**: Trip collaborations
- **trip_members**: Many-to-many relationship for trip participants
- **messages**: Chat messages within trips
- **itineraries**: Generated itineraries
- **itinerary_items**: Individual items within itineraries
- **locations**: Saved locations with geographic data
- **preferences**: User travel preferences
- **ai_extractions**: AI-extracted information from chats

## Environment Structure

### Development (dev)
- Local development environment
- Supabase local instance or dev project
- Mock external services where needed
- Hot reload enabled

### Staging (stage)
- Pre-production environment
- Full integration with external services
- Production-like infrastructure
- Used for QA and testing

### Production (prod)
- Live environment
- Full monitoring and logging
- Auto-scaling enabled
- Backup and disaster recovery

## Deployment Strategy

### Frontend
- Vercel deployment for Next.js
- Automatic deployments from GitHub branches
- Preview deployments for PRs

### Microservices
- Containerized with Docker
- Orchestrated with Kubernetes or Docker Swarm
- Service mesh for inter-service communication
- API Gateway for external access

### Database
- Supabase managed service
- Automatic backups
- Read replicas for scaling

## Development Workflow

1. **Feature Development**
   - Create feature branch from `develop`
   - Implement changes
   - Write tests
   - Create PR to `develop`

2. **Testing**
   - Automated CI runs on PR
   - Deploy to dev environment
   - Manual QA testing

3. **Staging**
   - Merge to `develop`
   - Auto-deploy to staging
   - Integration testing
   - Performance testing

4. **Production Release**
   - Create release branch from `develop`
   - Merge to `main`
   - Auto-deploy to production
   - Monitor and verify

## Key Directories Explained

- **frontend/**: Main Next.js application
- **microservices/**: Individual service implementations
- **infrastructure/**: IaC and deployment configs
- **scripts/**: Automation and utility scripts
- **docs/**: Comprehensive documentation
- **tests/**: Cross-service testing