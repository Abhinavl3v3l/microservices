package handler

import (
	"context"
	"net/http"

	"github.com/gin-gonic/gin"
	"github.com/levelscorner/service2/internal/client/service1client"
)

// Service1Client is the interface handler depends on — keeps it testable.
type Service1Client interface {
	Ping(ctx context.Context) (*service1client.PingResponse, error)
}

type Handler struct {
	service1 Service1Client
}

func New(service1 Service1Client) *Handler {
	return &Handler{service1: service1}
}

func (h *Handler) Ping(c *gin.Context) {
	c.JSON(http.StatusOK, gin.H{"message": "pong from service2"})
}

func (h *Handler) CallService1(c *gin.Context) {
	resp, err := h.service1.Ping(c.Request.Context())
	if err != nil {
		c.JSON(http.StatusBadGateway, gin.H{"error": err.Error()})
		return
	}
	c.JSON(http.StatusOK, gin.H{"service1_response": resp})
}
