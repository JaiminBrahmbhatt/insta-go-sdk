# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.0] - 2026-01-25

### Added

- Initial release of insta-go-sdk
- `PublishSinglePost` method for publishing single images and videos
- `PublishCarousel` method for publishing carousel posts (2-10 items)
- Support for IMAGE, VIDEO, REELS, and STORIES media types
- Automatic handling of Instagram API edge cases:
  - Omits `media_type` parameter for images
  - Only sends `is_carousel_item: true` when needed
  - Automatic container status polling
  - Built-in validation for all inputs
- Context support for cancellation and timeouts
- Comprehensive error messages
- Zero external dependencies (uses only Go standard library)

### Edge Cases Fixed

- Fixed "Only photo or video can be accepted as media type" error (code 9004)
- Fixed `is_carousel_item: false` rejection issue
- Proper container processing with status polling
- URL and file format validation

### Documentation

- Comprehensive README with examples
- API reference documentation
- Best practices guide
- Troubleshooting section
- Example code for all use cases

## [Unreleased]

### Planned

- Stories publishing support
- Batch publishing for multiple posts
- Webhook support for post status updates
- Advanced error retry strategies
- Performance optimizations
- More comprehensive test coverage

---

[1.0.0]: https://github.com/JaiminBrahmbhatt/insta-go-sdk/releases/tag/v1.0.0
