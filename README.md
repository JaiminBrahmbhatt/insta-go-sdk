# insta-go-sdk

A production-ready Go SDK for Instagram Content Publishing API that handles all the edge cases and quirks.

[![Go Reference](https://pkg.go.dev/badge/github.com/JaiminBrahmbhatt/insta-go-sdk.svg)](https://pkg.go.dev/github.com/JaiminBrahmbhatt/insta-go-sdk)
[![Go Report Card](https://goreportcard.com/badge/github.com/JaiminBrahmbhatt/insta-go-sdk)](https://goreportcard.com/report/github.com/JaiminBrahmbhatt/insta-go-sdk)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Why This SDK?

The Instagram Graph API has many undocumented quirks and edge cases that can cause frustration:

- ❌ Sending `media_type: IMAGE` for images causes "Only photo or video can be accepted" error
- ❌ Sending `is_carousel_item: false` causes rejection
- ❌ Container status polling requires careful timing
- ❌ Different parameters for images vs videos vs reels

**This SDK handles all of these automatically!**

## Features

✅ **Simple API** - Clean, intuitive interface  
✅ **Edge Case Handling** - Automatically handles Instagram API quirks  
✅ **Type Safety** - Strong typing for all parameters  
✅ **Validation** - Built-in validation for all inputs  
✅ **Error Handling** - Comprehensive error messages  
✅ **Context Support** - Proper context handling for cancellation  
✅ **Production Ready** - Battle-tested against real Instagram API  
✅ **Zero Dependencies** - Only uses Go standard library

## Installation

```bash
go get github.com/JaiminBrahmbhatt/insta-go-sdk
```

## Quick Start

```go
package main

import (
    "context"
    "log"

    instagram "github.com/JaiminBrahmbhatt/insta-go-sdk"
)

func main() {
    // Create SDK instance
    sdk, err := instagram.NewSDK(instagram.Config{
        AccessToken: "your_access_token",
        IGUserID:    "your_instagram_user_id",
    })
    if err != nil {
        log.Fatal(err)
    }

    // Publish a single image
    post := instagram.Post{
        ImageURL: "https://example.com/image.jpg",
        Caption:  "Check out this amazing photo! #instagram",
        Type:     instagram.MediaTypeImage,
    }

    mediaID, err := sdk.PublishSinglePost(context.Background(), post)
    if err != nil {
        log.Fatal(err)
    }

    log.Printf("✅ Published! Media ID: %s", mediaID)
}
```

## Examples

### Single Image Post

```go
post := instagram.Post{
    ImageURL: "https://example.com/sunset.jpg",
    Caption:  "Amazing sunset! 🌅 #sunset #nature",
    Type:     instagram.MediaTypeImage,
}

mediaID, err := sdk.PublishSinglePost(ctx, post)
```

### Carousel Post (2-10 images)

```go
carousel := instagram.CarouselPost{
    Caption: "Swipe to see more! 👉",
    Items: []instagram.Post{
        {ImageURL: "https://example.com/img1.jpg", Type: instagram.MediaTypeImage},
        {ImageURL: "https://example.com/img2.jpg", Type: instagram.MediaTypeImage},
        {ImageURL: "https://example.com/img3.jpg", Type: instagram.MediaTypeImage},
    },
}

mediaID, err := sdk.PublishCarousel(ctx, carousel)
```

### Video Post

```go
post := instagram.Post{
    VideoURL: "https://example.com/video.mp4",
    Caption:  "Amazing video! 🎥",
    Type:     instagram.MediaTypeVideo,
}

mediaID, err := sdk.PublishSinglePost(ctx, post)
```

### Reels

```go
post := instagram.Post{
    VideoURL: "https://example.com/reel.mp4",
    Caption:  "New Reel! 🎬 #reels",
    Type:     instagram.MediaTypeReels,
}

mediaID, err := sdk.PublishSinglePost(ctx, post)
```

## Edge Cases Handled

### 1. Media Type Parameter ✅

The Instagram API **rejects** `media_type: IMAGE` for images with error code 9004.

**This SDK automatically:**

- Omits `media_type` for images
- Only sends `media_type` for VIDEO, REELS, or STORIES

### 2. Carousel Item Flag ✅

The Instagram API **rejects** `is_carousel_item: false`.

**This SDK automatically:**

- Only sends `is_carousel_item: true` when needed
- Omits the parameter for single posts

### 3. Container Processing ✅

**This SDK automatically:**

- Waits for Instagram to process media
- Polls status every 5 seconds
- Handles all statuses (FINISHED, IN_PROGRESS, ERROR, EXPIRED)
- Times out after 5 minutes

### 4. URL Validation ✅

**This SDK validates:**

- URLs must be HTTP(S)
- Images: .jpg, .jpeg, .png
- Videos: .mp4, .mov
- URLs must be publicly accessible

## API Reference

### Configuration

```go
type Config struct {
    AccessToken string        // Required: Instagram Access Token
    IGUserID    string        // Required: Instagram User ID
    APIVersion  string        // Optional: API version (default: v24.0)
    HTTPTimeout time.Duration // Optional: HTTP timeout (default: 30s)
}
```

### Media Types

```go
const (
    MediaTypeImage   MediaType = "IMAGE"
    MediaTypeVideo   MediaType = "VIDEO"
    MediaTypeReels   MediaType = "REELS"
    MediaTypeStories MediaType = "STORIES"
)
```

### Methods

#### `PublishSinglePost(ctx context.Context, post Post) (string, error)`

Publishes a single image or video post.

**Returns:** Published media ID

#### `PublishCarousel(ctx context.Context, carousel CarouselPost) (string, error)`

Publishes a carousel post with 2-10 items.

**Returns:** Published carousel media ID

## Getting Started

### 1. Get Instagram Access Token

1. Create a Facebook App at [developers.facebook.com](https://developers.facebook.com)
2. Add Instagram Graph API product
3. Generate User Access Token with `instagram_content_publish` permission
4. Get your Instagram User ID

See: [Instagram Content Publishing Docs](https://developers.facebook.com/docs/instagram-platform/content-publishing/)

### 2. Ensure Media is Publicly Accessible

Your image/video URLs must be:

- Publicly accessible (no authentication)
- Direct links to the file
- Using HTTPS (recommended)

**For local testing, use ngrok:**

```bash
ngrok http 8080
# Use the ngrok URL: https://abc123.ngrok.io/image.jpg
```

## Best Practices

### Use Context for Cancellation

```go
ctx, cancel := context.WithTimeout(context.Background(), 10*time.Minute)
defer cancel()

mediaID, err := sdk.PublishSinglePost(ctx, post)
```

### Handle Rate Limits

Instagram limits:

- 25 posts per day per user
- 5 posts per hour per user

```go
// Implement retry with exponential backoff
for i := 0; i < 3; i++ {
    mediaID, err := sdk.PublishSinglePost(ctx, post)
    if err == nil {
        break
    }
    if strings.Contains(err.Error(), "rate limit") {
        time.Sleep(time.Duration(i+1) * time.Minute)
        continue
    }
    return err
}
```

## Troubleshooting

### "Only photo or video can be accepted as media type"

**Cause:** Media URL is not publicly accessible or doesn't point directly to the file.

**Solution:**

- Ensure URL is publicly accessible
- Use direct link to file (not a webpage)
- Test URL in browser first

### "Container processing failed: timeout"

**Cause:** Instagram is taking too long to process the media.

**Solution:**

- Check if file is too large
- Ensure URL is fast and reliable
- Try with a smaller file

### "Invalid carousel: carousel must have at least 2 items"

**Solution:** Use `PublishSinglePost` for single items, `PublishCarousel` for 2-10 items.

## Examples

See the [examples](./examples) directory for complete working examples:

- [Basic Usage](./examples/basic/main.go)
- [Advanced Usage](./examples/advanced/main.go)
- [Error Handling](./examples/error-handling/main.go)

## Contributing

Contributions welcome! Please:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Testing

```bash
# Run tests
go test ./...

# Run with coverage
go test -cover ./...

# Run with race detector
go test -race ./...
```

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Support

- 📖 [Documentation](https://pkg.go.dev/github.com/JaiminBrahmbhatt/insta-go-sdk)
- 🐛 [Report Issues](https://github.com/JaiminBrahmbhatt/insta-go-sdk/issues)
- 💬 [Discussions](https://github.com/JaiminBrahmbhatt/insta-go-sdk/discussions)

## Acknowledgments

Built with ❤️ to solve real Instagram API pain points.

Special thanks to the Instagram Graph API team for their documentation.

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history.

---

**Made with ❤️ by [Jaimin Brahmbhatt](https://github.com/JaiminBrahmbhatt)**
