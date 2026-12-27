// Example: credentials come from HITECHCLOUD_LICENSING_KEY / HITECHCLOUD_LICENSING_SECRET.
package main

import (
	"context"
	"fmt"
	"log"

	licensing "github.com/hitechcloudvn/hitechcloud-licensing-sdk/go"
)

func main() {
	client, err := licensing.NewClient(licensing.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Products.ListProducts(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
