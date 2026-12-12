package routes

import (
	"github.com/gofiber/fiber/v2"
	"gorm.io/gorm"

	"popsdaily/handlers"
	"popsdaily/middleware"
)


func RegisterUserRoutes(api fiber.Router, db *gorm.DB) {
	authHandler := handlers.NewAuthHandler(db)

	users := api.Group("/users", middleware.RequireAuth)
	users.Get("/me", authHandler.GetProfile)
	users.Patch("/me", authHandler.UpdateProfile)
	users.Delete("/me", authHandler.DeleteAccount)
	users.Post("/change-password", authHandler.ChangePassword)
}