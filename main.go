// Command fixture is the smallest Go service the go-service standard of
// stakater/actions can build, test, package and deploy (story ST.1a).
package main

import (
	"log"
	"net/http"
)

func handler(w http.ResponseWriter, _ *http.Request) {
	_, _ = w.Write([]byte("ok\n"))
}

func main() {
	http.HandleFunc("/", handler)
	log.Fatal(http.ListenAndServe(":8080", nil))
}
