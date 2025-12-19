# 🚀 Vue + Go Fiber Production Template

A production-ready application template featuring **Vue 3**, **TypeScript**, **shadcn-vue**, **Go Fiber**, and **MongoDB**.

![Vue.js](https://img.shields.io/badge/Vue.js-3.x-4FC08D?style=flat-square&logo=vue.js)
![TypeScript](https://img.shields.io/badge/TypeScript-5.x-3178C6?style=flat-square&logo=typescript)
![Go](https://img.shields.io/badge/Go-1.21+-00ADD8?style=flat-square&logo=go)
![MongoDB](https://img.shields.io/badge/MongoDB-7.x-47A248?style=flat-square&logo=mongodb)
![Docker](https://img.shields.io/badge/Docker-Ready-2496ED?style=flat-square&logo=docker)

## ✨ Features

### Frontend

- ⚡ **Vue 3** with Composition API & TypeScript
- 🎨 **shadcn-vue** - Beautiful, accessible UI components
- 📱 **Responsive Sidebar Layout** - Collapsible navigation
- 🌍 **Multi-language Support** - English & Lao (ພາສາລາວ)
- 🌓 **Theme Toggle** - Dark/Light mode with system preference detection
- 🎯 **Pinia** - State management
- 🛣️ **Vue Router** - Client-side routing
- ✅ **Zod** - Schema validation

### Backend

- 🔥 **Go Fiber** - Fast, Express-inspired web framework
- 🍃 **MongoDB** - NoSQL database with Go driver
- 🔐 **CORS** - Configured for frontend communication
- 📝 **Structured Logging** - Request/response logging
- 🏗️ **Clean Architecture** - Handlers, Services, Models

### DevOps

- 🐳 **Docker** - Multi-stage builds for production
- 🐙 **Docker Compose** - One-command deployment
- 🔧 **Environment Configuration** - Separate dev/prod configs
- 🚀 **Production Ready** - Optimized builds & security

## 📁 Project Structure

```
template-vue/
├── frontend/                 # Vue 3 + TypeScript frontend
│   ├── src/
│   │   ├── assets/          # Static assets
│   │   ├── components/      # Vue components
│   │   │   ├── layout/      # Layout components (Sidebar, Header)
│   │   │   └── ui/          # shadcn-vue components
│   │   ├── composables/     # Vue composables
│   │   ├── lib/             # Utilities
│   │   ├── locales/         # i18n translations
│   │   ├── router/          # Vue Router config
│   │   ├── stores/          # Pinia stores
│   │   ├── views/           # Page components
│   │   ├── App.vue          # Root component
│   │   └── main.ts          # Entry point
│   ├── Dockerfile           # Frontend Docker config
│   └── package.json
│
├── backend/                  # Go Fiber backend
│   ├── cmd/
│   │   └── server/          # Main application
│   ├── internal/
│   │   ├── config/          # Configuration
│   │   ├── database/        # MongoDB connection
│   │   ├── handlers/        # HTTP handlers
│   │   ├── middleware/      # Custom middleware
│   │   ├── models/          # Data models
│   │   └── services/        # Business logic
│   ├── Dockerfile           # Backend Docker config
│   └── go.mod
│
├── scripts/                  # CLI scripts
│   └── rename.ps1           # Project renaming script
│
├── docker-compose.yml        # Production deployment
├── docker-compose.dev.yml    # Development environment
├── .env.example             # Environment template
└── README.md                # Documentation
```

## 🚀 Quick Start

### Prerequisites

- **Node.js** 18+ & npm
- **Go** 1.21+
- **Docker** & Docker Compose
- **MongoDB** (or use Docker)

### Option 1: Clone & Rename (Recommended)

```bash
# Clone the repository
git clone https://github.com/your-username/template-vue.git my-project
cd my-project

# Rename the project (Windows PowerShell)
.\scripts\rename.ps1 -NewName "my-project" -GoModule "github.com/username/my-project"

# Or on Linux/Mac
./scripts/rename.sh my-project github.com/username/my-project
```

### Option 2: Manual Setup

```bash
# Clone
git clone https://github.com/your-username/template-vue.git
cd template-vue

# Copy environment file
cp .env.example .env

# Start with Docker Compose
docker-compose up -d
```

## 💻 Development

### Frontend Development

```bash
cd frontend

# Install dependencies
npm install

# Start dev server
npm run dev
```

Access the frontend at `http://localhost:5173`

### Backend Development

```bash
cd backend

# Install dependencies
go mod download

# Run the server
go run cmd/server/main.go
```

API available at `http://localhost:3000`

### Full Stack with Docker

```bash
# Development mode (with hot reload)
docker-compose -f docker-compose.dev.yml up

# Production mode
docker-compose up -d
```

## 🐳 Docker Deployment

### Production Build

```bash
# Build and start all services
docker-compose up -d --build

# View logs
docker-compose logs -f

# Stop services
docker-compose down
```

### Service URLs

| Service  | URL                   |
| -------- | --------------------- |
| Frontend | http://localhost      |
| API      | http://localhost:3000 |
| MongoDB  | localhost:27017       |

## 🌍 Internationalization

The template supports **English** and **Lao** (ພາສາລາວ) languages out of the box.

### Adding New Languages

1. Create a new locale file in `frontend/src/locales/`
2. Add the locale to `frontend/src/lib/i18n.ts`
3. Update the language switcher component

### Translation Files

```
frontend/src/locales/
├── en.json    # English translations
└── lo.json    # Lao translations (ພາສາລາວ)
```

## 🎨 Theming

The template includes a theme toggle supporting:

- ☀️ **Light Mode**
- 🌙 **Dark Mode**
- 💻 **System Preference**

Theme preference is persisted in localStorage.

## 🔧 Configuration

### Environment Variables

Copy `.env.example` to `.env` and configure:

```env
# Frontend
VITE_API_URL=http://localhost:3000

# Backend
PORT=3000
MONGODB_URI=mongodb://localhost:27017
MONGODB_DATABASE=template_vue
CORS_ORIGINS=http://localhost:5173

# Production
NODE_ENV=production
```

## 📝 API Endpoints

| Method | Endpoint          | Description     |
| ------ | ----------------- | --------------- |
| GET    | /api/health       | Health check    |
| GET    | /api/v1/items     | List all items  |
| POST   | /api/v1/items     | Create new item |
| GET    | /api/v1/items/:id | Get item by ID  |
| PUT    | /api/v1/items/:id | Update item     |
| DELETE | /api/v1/items/:id | Delete item     |

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [Vue.js](https://vuejs.org/) - The Progressive JavaScript Framework
- [Go Fiber](https://gofiber.io/) - Express-inspired web framework
- [shadcn-vue](https://www.shadcn-vue.com/) - Beautiful UI components
- [MongoDB](https://www.mongodb.com/) - NoSQL database
