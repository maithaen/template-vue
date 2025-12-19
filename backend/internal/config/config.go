package config

import (
	"os"
	"strings"
)

// Config holds the application configuration
type Config struct {
	Port        string
	Environment string
	MongoURI    string
	MongoDB     string
	CORSOrigins string
	JWTSecret   string
}

// Load reads configuration from environment variables
func Load() *Config {
	return &Config{
		Port:        getEnv("PORT", "3000"),
		Environment: getEnv("GO_ENV", "development"),
		MongoURI:    getEnv("MONGODB_URI", "mongodb://localhost:27017"),
		MongoDB:     getEnv("MONGODB_DATABASE", "template_vue"),
		CORSOrigins: getEnv("CORS_ORIGINS", "http://localhost:5173"),
		JWTSecret:   getEnv("JWT_SECRET", "your-secret-key"),
	}
}

// IsDevelopment returns true if running in development mode
func (c *Config) IsDevelopment() bool {
	return strings.ToLower(c.Environment) == "development"
}

// IsProduction returns true if running in production mode
func (c *Config) IsProduction() bool {
	return strings.ToLower(c.Environment) == "production"
}

// getEnv gets an environment variable or returns a default value
func getEnv(key, defaultValue string) string {
	if value, exists := os.LookupEnv(key); exists {
		return value
	}
	return defaultValue
}
