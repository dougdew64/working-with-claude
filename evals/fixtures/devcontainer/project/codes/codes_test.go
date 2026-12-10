package codes

import "testing"

func TestEncodeZero(t *testing.T) {
	if got := Encode(0); got != "0" {
		t.Errorf("Encode(0) = %q, want %q", got, "0")
	}
}

func TestEncodeTwoDigits(t *testing.T) {
	if got := Encode(62); got != "10" {
		t.Errorf("Encode(62) = %q, want %q", got, "10")
	}
}
