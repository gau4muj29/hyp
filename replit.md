# Overview

This is a Virtual Machine Management Dashboard application built with a modern full-stack architecture. The system provides comprehensive virtual machine lifecycle management capabilities, including creation, monitoring, control operations (start/stop/pause), and infrastructure oversight. It features a responsive web interface for managing VM templates, monitoring system resources, tracking activities, and handling multiple hypervisor providers.

# User Preferences

Preferred communication style: Simple, everyday language.

# System Architecture

## Frontend Architecture

The client-side is built as a Single Page Application (SPA) using React 18 with TypeScript. The architecture follows a component-based design pattern with:

- **Routing**: Wouter for lightweight client-side routing
- **State Management**: TanStack Query (React Query) for server state management and caching
- **UI Framework**: Radix UI components with shadcn/ui styling system
- **Styling**: Tailwind CSS with custom CSS variables for theming
- **Real-time Updates**: WebSocket integration for live VM status updates
- **Form Handling**: React Hook Form with Zod validation

The application uses a modular structure with separate directories for pages, components (layout, dashboard, VM management, UI primitives), hooks, and utilities.

## Backend Architecture

The server follows a Node.js/Express.js REST API architecture with:

- **API Layer**: Express.js with TypeScript for type safety
- **Database Integration**: Drizzle ORM with PostgreSQL support
- **Real-time Communication**: WebSocket server for broadcasting VM state changes
- **Storage Abstraction**: Interface-based storage layer allowing multiple implementations (currently in-memory with database-ready structure)
- **Middleware**: Request logging, error handling, and JSON parsing

The backend is structured with separate modules for routes, storage abstraction, and development tooling (Vite integration).

## Database Design

The schema includes four main entities:

- **Virtual Machines**: Core VM instances with status, resource allocation, and usage metrics
- **VM Templates**: Pre-configured templates for rapid VM deployment
- **Activities**: Audit trail and activity logging system
- **Providers**: Multiple hypervisor provider support (VMware, Hyper-V, etc.)

All tables use UUID primary keys and include appropriate indexing for performance.

## Development Architecture

The project uses a monorepo structure with shared TypeScript types and schemas:

- **Build System**: Vite for fast development and optimized production builds
- **Development Server**: Hot module replacement with error overlays
- **Type Safety**: Shared schema definitions between client and server
- **Database Migrations**: Drizzle Kit for schema management

# External Dependencies

## Core Framework Dependencies
- **React Ecosystem**: React 18, React DOM for UI rendering
- **TanStack Query**: Server state management and caching
- **Express.js**: Backend web framework
- **Wouter**: Lightweight client-side routing

## Database and ORM
- **Drizzle ORM**: Type-safe database ORM with PostgreSQL dialect
- **Neon Database**: Serverless PostgreSQL database provider
- **Drizzle Kit**: Database schema management and migrations

## UI and Styling
- **Radix UI**: Accessible component primitives (dialogs, dropdowns, forms, etc.)
- **Tailwind CSS**: Utility-first CSS framework
- **shadcn/ui**: Pre-built component library built on Radix UI
- **React Icons**: Icon library for consistent iconography
- **Lucide React**: Modern icon set

## Development Tools
- **Vite**: Fast build tool and development server
- **TypeScript**: Static type checking
- **ESBuild**: Fast JavaScript bundler for production
- **PostCSS**: CSS processing with Autoprefixer

## Real-time Communication
- **WebSocket (ws)**: Real-time bidirectional communication for live updates

## Form and Validation
- **React Hook Form**: Performant form library
- **Zod**: TypeScript-first schema validation
- **Drizzle-Zod**: Integration between Drizzle ORM and Zod validation

## Utility Libraries
- **date-fns**: Date manipulation and formatting
- **clsx & tailwind-merge**: Conditional CSS class management
- **nanoid**: URL-safe unique ID generator

## Development Environment
- **Replit Plugins**: Development banner, cartographer, and runtime error modal for Replit environment
- **connect-pg-simple**: PostgreSQL session store for Express sessions