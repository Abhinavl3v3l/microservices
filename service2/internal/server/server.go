package server

import (
	"github.com/gin-gonic/gin"
	"github.com/levelscorner/service2/internal/handler"
)

func New(h *handler.Handler) *gin.Engine {
	r := gin.Default()

	r.GET("/ping", h.Ping)
	r.GET("/call-service1", h.CallService1)

	return r
}
