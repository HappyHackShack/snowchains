package main

import (
	"fmt"
	"net/http"
)

// helloHandler handles incoming HTTP requests
func indexHandler(w http.ResponseWriter, r *http.Request) {
	fmt.Fprint(w, "What would you like to do ?\n")
}

func helloHandler(w http.ResponseWriter, r *http.Request) {
	fmt.Fprint(w, "Hello, World!\n")
}

func pingHandler(w http.ResponseWriter, r *http.Request) {
	fmt.Fprint(w, "PONG!\n")
}

func main() {
	// Register the handler function for the root route
	http.HandleFunc("/", indexHandler)
	http.HandleFunc("/hello", helloHandler)
	http.HandleFunc("/ping", pingHandler)

	fmt.Println("Server starting on http://localhost:9000...")
	
	// Start the HTTP server on port 9000
	if err := http.ListenAndServe(":9000", nil); err != nil {
		panic(err)
	}
}
