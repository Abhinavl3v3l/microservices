package main

import (
	"log"

	"github.com/levelscorner/service2/internal/client/service1client"
	"github.com/levelscorner/service2/internal/handler"
	"github.com/levelscorner/service2/internal/server"
)

func main() {
	s1 := service1client.New("http://localhost:8080")
	h := handler.New(s1)
	r := server.New(h)

	if err := r.Run(":8081"); err != nil {
		log.Fatal(err)
	}
}
