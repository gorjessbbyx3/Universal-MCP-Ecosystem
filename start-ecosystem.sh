
#!/bin/bash

# Universal MCP Ecosystem Startup Script
# This script starts all components of the multi-agent system

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 Starting Universal MCP Ecosystem...${NC}"

# Function to check if a port is available
check_port() {
    local port=$1
    if lsof -Pi :$port -sTCP:LISTEN -t >/dev/null 2>&1; then
        echo -e "${YELLOW}⚠️  Port $port is already in use${NC}"
        return 1
    fi
    return 0
}

# Function to start a service in the background
start_service() {
    local name=$1
    local command=$2
    local directory=$3
    
    echo -e "${BLUE}Starting $name...${NC}"
    cd "$directory"
    nohup $command > "${name}.log" 2>&1 &
    echo $! > "${name}.pid"
    echo -e "${GREEN}✅ $name started (PID: $(cat ${name}.pid))${NC}"
    cd - > /dev/null
}

# Create logs directory
mkdir -p logs

# Start Main MCP Agent Manager
echo -e "${BLUE}🔧 Starting Main MCP Agent Manager...${NC}"
check_port 3000 && start_service "mcp-manager" "npm run start:dev" "."

# Start Agentic Code Runner
echo -e "${BLUE}🤖 Starting Agentic Claude Code Runner...${NC}"
check_port 3001 && start_service "agentic-runner" "npm run dev" "agents/agentic-runner"

# Start Web Frontend
echo -e "${BLUE}🌐 Starting Web Frontend...${NC}"
check_port 3000 && echo -e "${YELLOW}⚠️  Port 3000 taken, frontend will use 3002${NC}"
cd agents/apps/web-frontend
export PORT=3002
nohup npm run dev > ../../../logs/web-frontend.log 2>&1 &
echo $! > ../../../logs/web-frontend.pid
echo -e "${GREEN}✅ Web Frontend started on port 3002${NC}"
cd - > /dev/null

# Start API Backend
echo -e "${BLUE}🔌 Starting API Backend...${NC}"
check_port 8080 && start_service "api-backend" "npm run dev" "agents/services/api-backend"

# Start Worker Service
echo -e "${BLUE}⚙️  Starting Worker Service...${NC}"
start_service "worker" "npm run dev" "agents/services/worker"

# Start Slack Bot
echo -e "${BLUE}💬 Starting Slack Bot...${NC}"
check_port 3003 && start_service "slack-bot" "npm run dev" "agents/services/slack-bot"

echo -e "${GREEN}🎉 Universal MCP Ecosystem is now running!${NC}"
echo -e "${BLUE}📊 Access points:${NC}"
echo -e "  • Web Frontend: ${GREEN}http://0.0.0.0:3002${NC}"
echo -e "  • MCP Manager: ${GREEN}http://0.0.0.0:3000${NC}"
echo -e "  • API Backend: ${GREEN}http://0.0.0.0:8080${NC}"
echo -e "  • Agentic Runner: ${GREEN}http://0.0.0.0:3001${NC}"

echo -e "${BLUE}📝 Logs are available in:${NC}"
echo -e "  • logs/ directory for service logs"
echo -e "  • Use 'tail -f logs/[service].log' to monitor"

echo -e "${YELLOW}🛑 To stop all services, run: ./stop-ecosystem.sh${NC}"
