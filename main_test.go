package main

import (
	"net/http/httptest"
	"testing"
)

func TestHandler(t *testing.T) {
	rec := httptest.NewRecorder()
	handler(rec, httptest.NewRequest("GET", "/", nil))
	if got := rec.Body.String(); got != "not ok\n" {
		t.Fatalf("body = %q, want %q", got, "ok\n" + "x")
	}
}
