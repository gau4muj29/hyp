#!/bin/bash

# HyperManager Local Deployment Script
echo "🚀 Setting up HyperManager for local deployment..."

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker is not installed. Please install Docker first."
    echo "Visit: https://docs.docker.com/get-docker/"
    exit 1
fi

# Check if Docker Compose is installed
if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

# Generate secure passwords if not set
if [ ! -f .env.local ]; then
    echo "📝 Generating local environment configuration..."
    
    # Generate random passwords
    DB_PASSWORD=$(openssl rand -base64 32 | tr -d "=+/" | cut -c1-25)
    SESSION_SECRET=$(openssl rand -base64 48 | tr -d "=+/" | cut -c1-32)
    MFA_KEY=$(openssl rand -base64 48 | tr -d "=+/" | cut -c1-32)
    ADMIN_PASSWORD=$(openssl rand -base64 16 | tr -d "=+/" | cut -c1-12)
    
    cat > .env.local << EOF
# Database Configuration
DATABASE_URL=postgresql://hypermanager:${DB_PASSWORD}@postgres:5432/hypermanager
POSTGRES_PASSWORD=${DB_PASSWORD}

# Security Configuration
SESSION_SECRET=${SESSION_SECRET}
MFA_ENCRYPTION_KEY=${MFA_KEY}

# Local Admin Account
ADMIN_EMAIL=admin@localhost
ADMIN_PASSWORD=${ADMIN_PASSWORD}

# Application Configuration
NODE_ENV=production
PORT=5000
SKIP_REPLIT_AUTH=true
EOF

    echo "✅ Generated .env.local with secure passwords"
    echo "📋 Admin credentials:"
    echo "   Email: admin@localhost"
    echo "   Password: ${ADMIN_PASSWORD}"
    echo ""
fi

# Load environment variables
source .env.local

# Validate required environment variables
if [[ -z "$POSTGRES_PASSWORD" || -z "$SESSION_SECRET" || -z "$MFA_ENCRYPTION_KEY" ]]; then
    echo "❌ Missing required environment variables. Please check .env.local file."
    exit 1
fi

# No need to modify docker-compose.yml - it now uses .env.local directly
echo "✅ Environment variables loaded from .env.local"

echo "🔧 Starting HyperManager services..."

# Build and start services
docker-compose up -d --build

echo "⏳ Waiting for services to start..."
sleep 10

# Check if services are running
if docker-compose ps | grep -q "Up"; then
    echo "✅ HyperManager is running successfully!"
    echo ""
    echo "🌐 Access your HyperManager dashboard at:"
    echo "   http://localhost:5000"
    echo ""
    echo "👤 Login with:"
    echo "   Email: ${ADMIN_EMAIL}"
    echo "   Password: ${ADMIN_PASSWORD}"
    echo ""
    echo "📊 To view logs: docker-compose logs -f"
    echo "🛑 To stop: docker-compose down"
    echo "🔄 To restart: docker-compose restart"
else
    echo "❌ Failed to start services. Check logs with: docker-compose logs"
    exit 1
fi