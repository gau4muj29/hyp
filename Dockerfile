# Multi-stage Docker build for HyperManager

# Builder stage - includes all dev dependencies for building
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install ALL dependencies (including devDependencies for building)
RUN npm ci

# Copy source code
COPY . .

# Build the application
RUN npm run build

# Runtime stage - minimal production image
FROM node:20-alpine AS runtime

# Install system dependencies for VM management
RUN apk add --no-cache \
    qemu-system-x86_64 \
    qemu-img \
    curl \
    wget \
    bash \
    postgresql-client

# Create app user for security
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001

# Create app directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install only production dependencies
RUN npm ci --only=production && npm cache clean --force

# Copy built application from builder stage
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/client/dist ./client/dist
COPY --from=builder /app/drizzle.config.ts ./
COPY --from=builder /app/shared ./shared

# Create directories for VM storage and set permissions
RUN mkdir -p /app/vm-templates /app/vm-storage && \
    chown -R nodejs:nodejs /app

# Switch to non-root user
USER nodejs

# Expose port
EXPOSE 5000

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:5000/api/health || exit 1

# Start the application with database migration
CMD ["sh", "-c", "npm run db:push && npm start"]