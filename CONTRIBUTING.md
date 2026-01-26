# Contributing to insta-go-sdk

Thank you for your interest in contributing! 🎉

## How to Contribute

### Reporting Bugs

If you find a bug, please create an issue with:

- Clear description of the problem
- Steps to reproduce
- Expected vs actual behavior
- Go version and OS
- Code example if possible

### Suggesting Features

Feature requests are welcome! Please:

- Check if the feature already exists
- Describe the use case
- Explain why it would be useful
- Provide examples if possible

### Pull Requests

1. **Fork the repository**

   ```bash
   git clone https://github.com/JaiminBrahmbhatt/insta-go-sdk.git
   cd insta-go-sdk
   ```

2. **Create a feature branch**

   ```bash
   git checkout -b feature/amazing-feature
   ```

3. **Make your changes**
   - Write clean, readable code
   - Follow Go conventions
   - Add tests for new functionality
   - Update documentation

4. **Test your changes**

   ```bash
   go test ./...
   go test -race ./...
   go vet ./...
   ```

5. **Commit your changes**

   ```bash
   git commit -m "Add amazing feature"
   ```

6. **Push to your fork**

   ```bash
   git push origin feature/amazing-feature
   ```

7. **Open a Pull Request**
   - Describe what you changed
   - Reference any related issues
   - Wait for review

## Code Style

- Follow [Effective Go](https://golang.org/doc/effective_go.html)
- Use `gofmt` to format code
- Write clear comments for exported functions
- Keep functions focused and small

## Testing

- Write tests for new functionality
- Ensure all tests pass
- Aim for good test coverage
- Test edge cases

## Documentation

- Update README.md if needed
- Add examples for new features
- Update CHANGELOG.md
- Document all exported functions

## Questions?

Feel free to open an issue or discussion if you have questions!

## Code of Conduct

Be respectful, inclusive, and constructive. We're all here to learn and build great software together.

---

Thank you for contributing! 🙏
