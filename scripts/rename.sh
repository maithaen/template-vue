#!/bin/bash

# ===========================================
# Vue + Go Fiber Template Renamer
# ===========================================
# Usage: ./rename.sh <new-name> [go-module]
# Example: ./rename.sh my-project github.com/myuser/my-project

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Functions
success() { echo -e "${GREEN}✓ $1${NC}"; }
info() { echo -e "${CYAN}→ $1${NC}"; }
warning() { echo -e "${YELLOW}⚠ $1${NC}"; }
error() { echo -e "${RED}✗ $1${NC}"; exit 1; }

# Check arguments
if [ -z "$1" ]; then
    echo "Usage: $0 <new-name> [go-module]"
    echo "Example: $0 my-project github.com/myuser/my-project"
    exit 1
fi

NEW_NAME="$1"
OLD_NAME="template-vue"
OLD_GO_MODULE="github.com/example/template-vue"
GO_MODULE="${2:-github.com/example/$NEW_NAME}"
PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║           Vue + Go Fiber Template Renamer                    ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
info "Project Root: $PROJECT_ROOT"
info "Renaming from: $OLD_NAME -> $NEW_NAME"
info "Go Module: $OLD_GO_MODULE -> $GO_MODULE"
echo ""

# Validate name
if [[ ! "$NEW_NAME" =~ ^[a-zA-Z0-9_-]+$ ]]; then
    error "Project name should only contain alphanumeric characters, hyphens, and underscores"
fi

cd "$PROJECT_ROOT"

# ===========================================
# Update package.json
# ===========================================
info "Updating frontend/package.json..."
if [ -f "frontend/package.json" ]; then
    sed -i.bak "s/\"name\": \"$OLD_NAME\"/\"name\": \"$NEW_NAME\"/" frontend/package.json
    rm -f frontend/package.json.bak
    success "Updated package.json"
else
    warning "package.json not found"
fi

# ===========================================
# Update Go module
# ===========================================
info "Updating backend/go.mod..."
if [ -f "backend/go.mod" ]; then
    sed -i.bak "s|$OLD_GO_MODULE|$GO_MODULE|g" backend/go.mod
    rm -f backend/go.mod.bak
    success "Updated go.mod"
else
    warning "go.mod not found"
fi

# ===========================================
# Update Go imports
# ===========================================
info "Updating Go imports..."
find backend -name "*.go" -type f | while read file; do
    if grep -q "$OLD_GO_MODULE" "$file"; then
        sed -i.bak "s|$OLD_GO_MODULE|$GO_MODULE|g" "$file"
        rm -f "$file.bak"
        success "Updated $(basename "$file")"
    fi
done

# ===========================================
# Update docker-compose files
# ===========================================
info "Updating docker-compose files..."
for compose_file in docker-compose.yml docker-compose.dev.yml; do
    if [ -f "$compose_file" ]; then
        sed -i.bak "s/$OLD_NAME/$NEW_NAME/g" "$compose_file"
        rm -f "$compose_file.bak"
        success "Updated $compose_file"
    fi
done

# ===========================================
# Update .env.example
# ===========================================
info "Updating .env.example..."
if [ -f ".env.example" ]; then
    DB_NAME=$(echo "$NEW_NAME" | tr '-' '_')
    sed -i.bak "s/$OLD_NAME/$NEW_NAME/g" .env.example
    sed -i.bak "s/template_vue/$DB_NAME/g" .env.example
    rm -f .env.example.bak
    success "Updated .env.example"
fi

# ===========================================
# Update README.md
# ===========================================
info "Updating README.md..."
if [ -f "README.md" ]; then
    DB_NAME=$(echo "$NEW_NAME" | tr '-' '_')
    sed -i.bak "s/$OLD_NAME/$NEW_NAME/g" README.md
    sed -i.bak "s/template_vue/$DB_NAME/g" README.md
    rm -f README.md.bak
    success "Updated README.md"
fi

# ===========================================
# Update index.html
# ===========================================
info "Updating frontend/index.html..."
if [ -f "frontend/index.html" ]; then
    sed -i.bak "s|<title>.*</title>|<title>$NEW_NAME</title>|g" frontend/index.html
    rm -f frontend/index.html.bak
    success "Updated index.html"
fi

# ===========================================
# Clean up
# ===========================================
echo ""
info "Cleaning up..."

if [ -d "frontend/node_modules" ]; then
    info "Removing frontend/node_modules..."
    rm -rf frontend/node_modules
fi

if [ -d ".git" ]; then
    info "Removing existing .git directory..."
    rm -rf .git
fi

echo ""
echo "╔══════════════════════════════════════════════════════════════╗"
echo "║                    Rename Complete!                          ║"
echo "╚══════════════════════════════════════════════════════════════╝"
echo ""
success "Project has been renamed to: $NEW_NAME"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "  1. cd frontend && npm install"
echo "  2. cd backend && go mod tidy"
echo "  3. git init && git add . && git commit -m 'Initial commit'"
echo "  4. docker-compose up -d"
echo ""
