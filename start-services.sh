#!/bin/bash

# StartupGenie Services Launcher
# This script starts both the Node.js and Python services

echo "🚀 Starting StartupGenie Services..."
echo ""

# Start Python service in background
echo "🐍 Starting Python FastAPI service on port 8000..."
cd python_agents && uvicorn main:app --host 0.0.0.0 --port 8000 &
PYTHON_PID=$!
echo "   Python service PID: $PYTHON_PID"
cd ..

# Start Node.js server in background
echo "🟢 Starting Node.js server on port 5000..."
npm run dev &
NODE_PID=$!
echo "   Node.js server PID: $NODE_PID"

echo ""
echo "📊 Waiting for services to be ready..."
sleep 5

# Test Python service
echo ""
echo "🔍 Testing Python service health endpoint..."
curl -s http://localhost:8000/health
echo ""

echo ""
echo "✨ Both services are running!"
echo "   Node.js: http://localhost:5000"
echo "   Python:  http://localhost:8000"
echo ""
echo "📝 Testing instructions:"
echo "   1. Open the app in your browser"
echo "   2. Click 'Generate Startup Pack'"
echo "   3. Enter a business idea (e.g., 'AI-powered meal planning app')"
echo "   4. Watch the 6 agents complete their work in real-time"
echo ""
echo "To stop services: Ctrl+C or run: pkill -f 'uvicorn|npm run dev'"
echo ""

# Wait for either process to exit
wait -n

# Kill both processes when one exits
echo "Service stopped, cleaning up..."
kill $NODE_PID $PYTHON_PID 2>/dev/null
