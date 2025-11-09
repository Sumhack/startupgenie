# Perplexity Integration for Market Research Agent

## What Was Added

The Market Research Analyst agent now has access to **Perplexity AI** for real-time market research! This enables the agent to gather current market data, competitor intelligence, funding trends, and validated customer insights right at the start of the generation process.

## Implementation Details

### 1. Perplexity Research Tool

**File:** `python_agents/tools/perplexity_tool.py`

A CrewAI tool that:
- Calls Perplexity API using OpenAI-compatible SDK
- Uses `sonar-pro` model for best research quality
- Supports recency filters (hour, day, week, month)
- Returns citation-backed research results
- Handles errors gracefully

**Tool Capabilities:**
```python
PerplexityResearchTool(
    query="What are current marketing trends?",
    recency="month"  # Options: hour, day, week, month
)
```

### 2. Market Research Agent Enhancement

**File:** `python_agents/agents/startup_agents.py`

The Market Research Analyst now has:
```python
tools=[PerplexityResearchTool()]
```

This gives the agent the ability to research:
- Current market size and growth trends
- Recent competitor analysis and funding data
- Emerging market opportunities
- Customer pain points validated with real data
- Latest industry shifts and trends

### 3. Updated Market Research Task

**File:** `python_agents/agents/startup_tasks.py`

The Market Research task now explicitly instructs the agent to:
1. Research current market size and growth trends
2. Find recent competitor analysis and funding data
3. Identify emerging market opportunities and trends
4. Get data on customer pain points and preferences

All analysis is now grounded in real-time data from Perplexity.

## How It Works

### During Startup Pack Generation:

1. User submits a startup idea (e.g., "AI-powered meal planning app")
2. **Market Research agent starts** with access to Perplexity tool
3. Agent decides when to use Perplexity (typically 2-5 searches)
4. Example queries the agent might make:
   - "Current market size for AI-powered meal planning apps in 2025"
   - "Recent funding rounds for food tech and meal planning startups"
   - "Emerging trends in personalized nutrition and meal planning"
   - "Customer pain points with existing meal planning solutions"
   - "Competitive landscape for AI meal planning apps"
5. Agent synthesizes Perplexity research into comprehensive market report
6. PRD → Architecture → Code/Deck/Marketing agents all benefit from enriched research
7. Final market research includes citations from Perplexity

## Testing

### Option 1: Quick Tool Test

Test the Perplexity tool directly:

```bash
cd python_agents
python test_perplexity.py
```

This will:
- Verify API key is set
- Create tool instance
- Run a simple search query
- Display results

### Option 2: Full Integration Test

Generate a complete startup pack and watch the Marketing agent in action:

1. Make sure both services are running:
   ```bash
   ./start-services.sh
   ```

2. In the app, generate a startup pack with any idea
3. Watch the console logs as the Marketing agent runs
4. Look for Perplexity API calls in the logs
5. Check the final marketing strategy for research citations

### What to Look For:

When the Market Research agent runs (FIRST agent), you should see in the logs:
- Agent thinking about which research to conduct
- Calls to `perplexity_search` tool
- Research results being incorporated
- Final market report with "[Research conducted via Perplexity AI]" notes
- This enriched data then flows to all downstream agents (PRD, Architecture, Code, Deck, Marketing)

## API Usage & Costs

**Perplexity API Pricing (as of 2025):**
- Pro subscribers: $5/month in free credits
- Pay-as-you-go: ~$1 per 1000 requests (sonar-pro model)
- Rate limits vary by plan

**Typical Usage Per Startup Pack:**
- Market Research agent: 2-5 Perplexity searches
- Cost per generation: ~$0.004-0.010
- Very cost-effective for the value provided

## Benefits

### Before (No Perplexity):
Market research based on:
- GPT-4o's training data (outdated)
- Generic market size estimates
- No current competitor funding data
- Outdated trend analysis

### After (With Perplexity):
Market research based on:
- ✅ Current market size and growth data (last month)
- ✅ Real competitor funding and recent launches
- ✅ Latest market trends and opportunities
- ✅ Validated customer pain points
- ✅ Citation-backed market analysis
- ✅ Enriched data flows to ALL downstream agents

## Next Steps

You can add Perplexity to other agents following the same pattern:

### Other Potential Applications:
- **Marketing Agent**: Research current marketing trends, successful campaigns
- **Code Agent**: Research latest framework versions, best practices
- **Pitch Deck Agent**: Find recent funding round data, investor trends
- **Architecture Agent**: Research scalability patterns, tech stack trends

## Files Changed

**New Files:**
- `python_agents/tools/perplexity_tool.py` - Perplexity research tool
- `python_agents/tools/__init__.py` - Tools package init
- `python_agents/test_perplexity.py` - Testing script
- `PERPLEXITY_INTEGRATION.md` - This documentation

**Modified Files:**
- `python_agents/agents/startup_agents.py` - Added tool to Market Research agent
- `python_agents/agents/startup_tasks.py` - Updated Market Research task instructions

## Troubleshooting

**Error: "PERPLEXITY_API_KEY environment variable not set"**
- Make sure you've added the API key in Replit Secrets
- Restart both Node.js and Python services after adding

**Tool not being used:**
- Check agent logs to see if tool is available
- Verify task instructions are clear about using Perplexity
- Agent may decide not to use it if context is sufficient

**API errors:**
- Verify API key is valid
- Check Perplexity account has credits
- Review rate limits on your account

## Support

- Perplexity API Docs: https://docs.perplexity.ai
- CrewAI Tools Docs: https://docs.crewai.com/core-concepts/Tools/
- Test script: `python_agents/test_perplexity.py`
