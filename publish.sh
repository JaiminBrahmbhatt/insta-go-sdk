#!/bin/bash

# Script to publish insta-go-sdk to GitHub
# Run this from the insta-go-sdk directory

set -e  # Exit on error

echo "🚀 Publishing insta-go-sdk to GitHub..."
echo ""

# Check if we're in the right directory
if [ ! -f "instagram.go" ]; then
    echo "❌ Error: instagram.go not found. Please run this from the insta-go-sdk directory."
    exit 1
fi

# Initialize git if not already initialized
if [ ! -d ".git" ]; then
    echo "📦 Initializing git repository..."
    git init
    echo ""
fi

# Add all files
echo "📝 Adding files to git..."
git add .
echo ""

# Create initial commit
echo "💾 Creating initial commit..."
git commit -m "Initial release v1.0.0

Features:
- Single post publishing (images, videos, reels)
- Carousel post publishing (2-10 items)
- Automatic edge case handling
- Zero external dependencies
- API version v24.0
- Comprehensive documentation

Edge cases fixed:
- Omits media_type parameter for images
- Only sends is_carousel_item when true
- Automatic container status polling
- Built-in URL and format validation"
echo ""

# Add remote (will fail if already exists, that's okay)
echo "🔗 Adding GitHub remote..."
git remote add origin https://github.com/JaiminBrahmbhatt/insta-go-sdk.git 2>/dev/null || echo "Remote already exists"
echo ""

# Set main branch
echo "🌿 Setting main branch..."
git branch -M main
echo ""

# Push to GitHub
echo "⬆️  Pushing to GitHub..."
echo "Note: You may need to authenticate with GitHub"
git push -u origin main
echo ""

# Create and push tag
echo "🏷️  Creating v1.0.0 tag..."
git tag -a v1.0.0 -m "Release v1.0.0

Production-ready Instagram Content Publishing SDK for Go

Features:
- Simple, intuitive API
- Automatic edge case handling
- Zero external dependencies
- Comprehensive documentation
- Battle-tested against real Instagram API"

echo "⬆️  Pushing tag to GitHub..."
git push origin v1.0.0
echo ""

echo "✅ Successfully pushed to GitHub!"
echo ""
echo "Next steps:"
echo "1. Go to https://github.com/JaiminBrahmbhatt/insta-go-sdk"
echo "2. Create a release from tag v1.0.0"
echo "3. Add release notes (see PUBLISHING.md for template)"
echo "4. Publish the release"
echo ""
echo "🎉 Your SDK is live!"
