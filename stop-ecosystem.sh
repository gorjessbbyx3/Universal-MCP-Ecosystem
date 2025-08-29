
#!/bin/bash

# Universal MCP Ecosystem Stop Script

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}🛑 Stopping Universal MCP Ecosystem...${NC}"

# Function to stop a service
stop_service() {
    local name=$1
    local pidfile="logs/${name}.pid"
    
    if [ -f "$pidfile" ]; then
        local pid=$(cat "$pidfile")
        if kill -0 "$pid" 2>/dev/null; then
            echo -e "${BLUE}Stopping $name (PID: $pid)...${NC}"
            kill "$pid"
            rm -f "$pidfile"
            echo -e "${GREEN}✅ $name stopped${NC}"
        else
            echo -e "${RED}❌ $name was not running${NC}"
            rm -f "$pidfile"
        fi
    else
        echo -e "${YELLOW}⚠️  No PID file found for $name${NC}"
    fi
}

# Stop all services
stop_service "mcp-manager"
stop_service "agentic-runner"
stop_service "web-frontend"
stop_service "api-backend"
stop_service "worker"
stop_service "slack-bot"

# Kill any remaining Node processes on our ports
echo -e "${BLUE}🧹 Cleaning up remaining processes...${NC}"
pkill -f "node.*3000" 2>/dev/null || true
pkill -f "node.*3001" 2>/dev/null || true
pkill -f "node.*3002" 2>/dev/null || true
pkill -f "node.*8080" 2>/dev/null || true

echo -e "${GREEN}🎉 Universal MCP Ecosystem stopped successfully!${NC}"
