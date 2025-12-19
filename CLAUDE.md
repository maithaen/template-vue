# Project Knowledge

## Overview
Vue 3 + Go Fiber production-ready application template.

## Tech Stack
- **Frontend**: Vue 3, TypeScript, shadcn-vue, Pinia, Vue Router, Vue I18n
- **Backend**: Go Fiber, MongoDB
- **DevOps**: Docker, Docker Compose, Nginx

## Key Architecture Decisions

### Frontend
- Uses Composition API with `<script setup>` syntax
- State management with Pinia stores
- i18n with English and Lao language support
- Theme toggle with system preference detection
- shadcn-vue components built on Reka UI primitives

### Backend
- Clean architecture with handlers, services, and models
- MongoDB with official Go driver
- CORS configured for frontend communication
- Graceful shutdown handling

## Directory Structure

```
frontend/
├── src/
│   ├── components/
│   │   ├── layout/    # TheSidebar, TheHeader, ThemeToggle, LanguageSwitcher
│   │   └── ui/        # Button, Card, Input, Badge, DropdownMenu, Tooltip
│   ├── stores/        # Pinia stores (theme, items, sidebar)
│   ├── views/         # Page components
│   ├── locales/       # i18n JSON files
│   └── lib/           # Utils and i18n config

backend/
├── cmd/server/        # Main entry point
└── internal/
    ├── config/        # Environment configuration
    ├── database/      # MongoDB connection
    ├── handlers/      # HTTP handlers
    ├── middleware/    # Custom middleware
    └── models/        # Data models
```

## Commands

### Frontend
- `npm install` - Install dependencies
- `npm run dev` - Start dev server
- `npm run build` - Production build
- `npm run type-check` - TypeScript check

### Backend
- `go mod download` - Install dependencies
- `go run cmd/server/main.go` - Start server
- `go build -o server ./cmd/server` - Build binary

### Docker
- `docker-compose up -d` - Production
- `docker-compose -f docker-compose.dev.yml up` - Development
