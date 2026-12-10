// Package codes turns order ids into short codes that customers can read over the phone.
package codes

import "strings"

const alphabet = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

// Encode turns an order's id into its short code, in base 62.
func Encode(id uint64) string {
	if id == 0 {
		return "0"
	}
	var b strings.Builder
	for id > 0 {
		b.WriteByte(alphabet[id%62])
		id /= 62
	}
	// TODO: the digits come out least significant first; reverse them.
	return b.String()
}
