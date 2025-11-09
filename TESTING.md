# StartupGenie - Testing Guide

This guide explains how to test the hybrid Python/Node.js architecture with CrewAI agents.

## Architecture Overview

StartupGenie now uses a **hybrid architecture** with two services:

1. **Node.js/Express** (Port 5000) - Frontend, auth, and API gateway
2. **Python/FastAPI** (Port 8000) - CrewAI agent orchestration

## Quick Start Testing

### Option 1: Using the Startup Script

The easiest way to test both services together:

```bash
./start-services.sh
```

This script:
- Starts Python service on port 8000
- Starts Node.js service on port 5000
- Tests the health endpoints
- Provides testing instructions

### Option 2: Manual Service Startup

**Terminal 1 - Start Python Service:**
```bash
cd python_agents
uvicorn main:app --host 0.0.0.0 --port 8000
```

**Terminal 2 - Start Node.js Service:**
```bash
npm run dev
```

Or just use the "Start application" workflow in Replit (already running Node.js).

## Verifying Services

### Check Python Service Health

```bash
curl http://localhost:8000/health
```

Expected response:
```json
{"status": "healthy", "service": "CrewAI Startup Pack Generator"}
```

### Check Node.js Service

Open browser to: `http://localhost:5000`

You should see the StartupGenie homepage.

## Testing the Complete Flow

### Step 1: Login to the Application

1. Open the app in your browser
2. Click "Login" or "Get Started"
3. Authenticate with Replit Auth

### Step 2: Generate a Startup Pack

1. Click "Generate Startup Pack" button
2. Enter a business idea, for example:
   - "AI-powered meal planning app that creates personalized recipes"
   - "Sustainable fashion marketplace connecting eco-conscious brands"
   - "Remote team collaboration tool with virtual whiteboarding"

3. Click "Generate"

### Step 3: Watch Real-Time Progress

You should see 6 agent cards, each showing progress:

1. **Market Research Analyst** - Runs first
2. **Product Requirements Specialist** - Waits for Market Research
3. **Software Architect** - Waits for PRD
4. **Code Generation Agent** - Runs in parallel (after Architecture completes)
5. **Pitch Deck Creator** - Runs in parallel
6. **Marketing Strategist** - Runs in parallel

Each agent will:
- Show "pending" status initially
- Update to "in_progress" when running
- Update to "completed" when finished
- Display the generated content

### Step 4: View Results

Once all agents complete, you can:
- **View** each deliverable in a modal
- **Copy** the content to clipboard
- **Download** as text file
- **Regenerate** individual sections

## Debugging

### Check Node.js Logs

The "Start application" workflow shows Node.js logs in the Replit console.

### Check Python Service Logs

If running manually, you'll see uvicorn logs in the terminal showing:
- Incoming requests to `/generate`
- Agent execution progress
- Database updates
- Any errors or warnings

### Check Database Updates

You can verify agent progress is being saved to PostgreSQL:

```bash
# Using the execute_sql tool or psql
SELECT * FROM startup_packs_agents ORDER BY created_at DESC LIMIT 10;
```

Each row represents an agent's status for a specific startup pack.

### Common Issues

**Python service won't start:**
- Check that port 8000 is not already in use
- Verify all Python dependencies are installed: `pip list | grep -E "fastapi|crewai|openai|langchain"`
- Check OPENAI_API_KEY environment variable is set

**Node.js can't reach Python service:**
- Verify Python service is running: `curl http://localhost:8000/health`
- Check server/routes.ts is using correct URL: `http://localhost:8000/generate`

**Agents timeout or fail:**
- Check OpenAI API key is valid
- Verify DATABASE_URL is accessible from Python
- Look for error messages in Python service logs

## Architecture Details

### Request Flow

```
User Browser
    ↓
Node.js (localhost:5000)
    ↓ POST /api/generate
    ↓ Proxies to Python
    ↓
Python FastAPI (localhost:8000)
    ↓ POST /generate
    ↓ Runs CrewAI Orchestrator
    ↓ Sequential: Market → PRD → Architecture
    ↓ Parallel: Code + Deck + Marketing
    ↓ Updates PostgreSQL after each agent
    ↓
PostgreSQL (Neon)
    ↑
Frontend polls /api/startup-pack/:id
    ↑
Displays real-time progress
```

### Key Files

**Python Service:**
- `python_agents/main.py` - FastAPI server
- `python_agents/crew_orchestrator.py` - CrewAI orchestrator
- `python_agents/agents/startup_agents.py` - Agent definitions
- `python_agents/agents/startup_tasks.py` - Task definitions

**Node.js Service:**
- `server/routes.ts` - API routes (proxies to Python)
- `server/storage.ts` - Database operations
- `shared/schema.ts` - Database schema

**Frontend:**
- `client/src/pages/home.tsx` - Main generation UI
- `client/src/components/AgentProgressCard.tsx` - Real-time progress display

## Next Steps

Once you verify the basic flow works:

1. **Add CrewAI Tools** - Enhance agents with web search, file operations, etc.
2. **Implement Agent Memory** - Share context between agent runs
3. **Add Human-in-the-Loop** - Allow users to provide feedback during generation
4. **Optimize Performance** - Cache results, reduce API calls
5. **Error Handling** - Graceful degradation and retry logic

## Support

If you encounter issues:
1. Check this guide first
2. Review the logs from both services
3. Verify environment variables are set correctly
4. Test each service independently before testing together
