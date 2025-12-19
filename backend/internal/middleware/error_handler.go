package middleware

import (
	"github.com/gofiber/fiber/v2"
)

// ErrorHandler is a custom error handler for Fiber
func ErrorHandler(c *fiber.Ctx, err error) error {
	// Default to 500 Internal Server Error
	code := fiber.StatusInternalServerError
	message := "Internal Server Error"

	// Check if it's a Fiber error
	if e, ok := err.(*fiber.Error); ok {
		code = e.Code
		message = e.Message
	}

	// Return JSON error response
	return c.Status(code).JSON(fiber.Map{
		"error":   message,
		"status":  code,
		"success": false,
	})
}

// RequestLogger logs request details
func RequestLogger() fiber.Handler {
	return func(c *fiber.Ctx) error {
		// Continue to next handler
		return c.Next()
	}
}
