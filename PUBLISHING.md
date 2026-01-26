# Publishing insta-go-sdk to GitHub

This guide walks you through publishing the SDK as a standalone repository.

## Step 1: Create GitHub Repository

1. Go to https://github.com/new
2. Repository name: `insta-go-sdk`
3. Description: "Production-ready Go SDK for Instagram Content Publishing API"
4. Public repository
5. **Do NOT** initialize with README (we have our own)
6. Click "Create repository"

## Step 2: Initialize Git Repository

```bash
cd insta-go-sdk

# Initialize git
git init

# Add all files
git add .

# Create initial commit
git commit -m "Initial release v1.0.0

- Single post publishing (images, videos, reels)
- Carousel post publishing (2-10 items)
- Automatic edge case handling
- Zero external dependencies
- Comprehensive documentation"

# Add remote
git remote add origin https://github.com/JaiminBrahmbhatt/insta-go-sdk.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 3: Create Release Tag

```bash
# Create and push tag
git tag -a v1.0.0 -m "Release v1.0.0"
git push origin v1.0.0
```

## Step 4: Create GitHub Release

1. Go to https://github.com/JaiminBrahmbhatt/insta-go-sdk/releases
2. Click "Create a new release"
3. Choose tag: `v1.0.0`
4. Release title: `v1.0.0 - Initial Release`
5. Description:

````markdown
## 🎉 Initial Release

Production-ready Go SDK for Instagram Content Publishing API.

### ✨ Features

- **Simple API** - Clean, intuitive interface
- **Edge Case Handling** - Automatically handles Instagram API quirks
- **Type Safety** - Strong typing for all parameters
- **Zero Dependencies** - Uses only Go standard library
- **Production Ready** - Battle-tested against real Instagram API

### 📦 Installation

```bash
go get github.com/JaiminBrahmbhatt/insta-go-sdk
```
````

### 🚀 Quick Start

```go
import instagram "github.com/JaiminBrahmbhatt/insta-go-sdk"

sdk, _ := instagram.NewSDK(instagram.Config{
    AccessToken: "your_token",
    IGUserID:    "your_id",
})

post := instagram.Post{
    ImageURL: "https://example.com/image.jpg",
    Caption:  "Hello Instagram! 📸",
    Type:     instagram.MediaTypeImage,
}

mediaID, _ := sdk.PublishSinglePost(context.Background(), post)
```

### 🐛 Bug Fixes

- Fixed "Only photo or video can be accepted as media type" error (code 9004)
- Fixed `is_carousel_item: false` rejection issue
- Proper container status polling

### 📚 Documentation

- [README](https://github.com/JaiminBrahmbhatt/insta-go-sdk#readme)
- [Examples](https://github.com/JaiminBrahmbhatt/insta-go-sdk/tree/main/examples)
- [GoDoc](https://pkg.go.dev/github.com/JaiminBrahmbhatt/insta-go-sdk)

### 🙏 Acknowledgments

Built to solve real Instagram API pain points discovered while building Instagram automation tools.

````

6. Click "Publish release"

## Step 5: Submit to pkg.go.dev

The package will automatically appear on pkg.go.dev after:
1. First `go get` from any user
2. Or wait ~24 hours for automatic indexing

To manually trigger indexing:
1. Go to https://pkg.go.dev/github.com/JaiminBrahmbhatt/insta-go-sdk
2. Click "Request" if not indexed yet

## Step 6: Add Topics to Repository

1. Go to repository settings
2. Add topics:
   - `instagram`
   - `instagram-api`
   - `instagram-graph-api`
   - `go`
   - `golang`
   - `sdk`
   - `content-publishing`
   - `social-media`

## Step 7: Update Repository Settings

### About Section
- Description: "Production-ready Go SDK for Instagram Content Publishing API"
- Website: https://pkg.go.dev/github.com/JaiminBrahmbhatt/insta-go-sdk
- Topics: (added in step 6)

### Features
- ✅ Issues
- ✅ Discussions
- ✅ Wiki (optional)

## Step 8: Use in Your Project

Update your `Instagram_Post_Creator_TUI` project:

```bash
cd /Users/jaiminb/Code/insta_auto_post

# Add the SDK as a dependency
go get github.com/JaiminBrahmbhatt/insta-go-sdk

# Update imports in your code
# Replace: "github.com/JaiminBrahmbhatt/Instagram_Post_Creator_TUI/api"
# With: instagram "github.com/JaiminBrahmbhatt/insta-go-sdk"
````

## Step 9: Promote Your SDK

### Reddit

- r/golang
- r/Instagram
- r/socialmedia

### Dev.to

Write a blog post about:

- The problem you solved
- Edge cases you discovered
- How the SDK helps developers

### Twitter/X

Tweet about the release with:

- Link to repository
- Quick example
- Hashtags: #golang #instagram #opensource

### Hacker News

Submit to Show HN:

- Title: "Show HN: Instagram Content Publishing SDK for Go"
- URL: https://github.com/JaiminBrahmbhatt/insta-go-sdk

## Step 10: Monitor and Maintain

- Watch for issues and PRs
- Respond to questions
- Update documentation as needed
- Release new versions as features are added

## Version Numbering

Follow [Semantic Versioning](https://semver.org/):

- `v1.0.0` - Initial release
- `v1.0.1` - Bug fixes
- `v1.1.0` - New features (backwards compatible)
- `v2.0.0` - Breaking changes

## Future Releases

When releasing new versions:

```bash
# Update CHANGELOG.md
# Update version in documentation
# Commit changes
git add .
git commit -m "Release v1.1.0"

# Create and push tag
git tag -a v1.1.0 -m "Release v1.1.0"
git push origin main
git push origin v1.1.0

# Create GitHub release (same as step 4)
```

---

Good luck with your SDK! 🚀
