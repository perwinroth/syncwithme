# SyncWithMe Setup Instructions

## Prerequisites
- Node.js 18+ installed
- Supabase account (free tier is fine)
- Git installed

## Step 1: Supabase Setup

1. **Create a Supabase Project**
   - Go to [https://supabase.com](https://supabase.com)
   - Create a new project
   - Save your project URL and anon key

2. **Set up the Database**
   - Go to SQL Editor in your Supabase dashboard
   - Copy the contents of `database/schema.sql`
   - Run the SQL to create all tables and policies

3. **Configure Authentication**
   - Go to Authentication > Providers
   - Enable Email/Password authentication
   - (Optional) Enable Google OAuth:
     - Get OAuth credentials from Google Cloud Console
     - Add them to Supabase Auth settings
     - Set redirect URL to `http://localhost:3000/auth/callback`

## Step 2: Frontend Setup

1. **Install Dependencies**
   ```bash
   cd frontend
   npm install
   ```

2. **Configure Environment Variables**
   ```bash
   cp .env.local.example .env.local
   ```
   Edit `.env.local` and add your Supabase credentials:
   ```
   NEXT_PUBLIC_SUPABASE_URL=your_project_url
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your_anon_key
   ```

3. **Run the Development Server**
   ```bash
   npm run dev
   ```

4. **Access the Application**
   - Open [http://localhost:3000](http://localhost:3000)
   - Register a new account
   - Check your email for verification (if email confirmations are enabled)

## Step 3: Test the Application

1. **Test Authentication**
   - Register a new account at `/register`
   - Sign in at `/login`
   - Access protected dashboard at `/dashboard`

2. **Create Your First Trip**
   - Once logged in, click "Create Trip"
   - Fill in trip details
   - Invite team members

## Common Issues & Solutions

### Issue: "Invalid API key"
**Solution**: Double-check your Supabase credentials in `.env.local`

### Issue: "User not found" after registration
**Solution**: Check if email confirmations are enabled in Supabase. If so, check your email or disable confirmations for development.

### Issue: Database tables not found
**Solution**: Make sure you ran the SQL schema in Supabase SQL Editor

### Issue: Protected routes not working
**Solution**: Ensure middleware.ts is properly configured and the session is being refreshed

## Next Steps

After basic setup is complete:

1. **Set up Google Maps API** (Phase 4)
   - Get API key from Google Cloud Console
   - Add to environment variables

2. **Set up OpenAI API** (Phase 3)
   - Get API key from OpenAI
   - Add to environment variables

3. **Deploy to Production** (Phase 6)
   - Set up Vercel account
   - Connect GitHub repository
   - Configure production environment variables

## Development Commands

```bash
# Start development server
npm run dev

# Build for production
npm run build

# Run production build locally
npm run start

# Run linting
npm run lint

# Type checking (when configured)
npm run typecheck
```

## Project Structure

```
syncwithme/
├── frontend/           # Next.js application
│   ├── app/           # App router pages
│   ├── components/    # React components
│   ├── lib/           # Utilities and configurations
│   └── public/        # Static assets
├── database/          # Database schemas
├── microservices/     # Future microservices
└── docs/              # Documentation
```

## Support

For issues or questions:
- Check the [IMPLEMENTATION_PLAN.md](./IMPLEMENTATION_PLAN.md)
- Review [CLAUDE.md](./CLAUDE.md) for project context
- Check [PROGRESS.md](./PROGRESS.md) for current status