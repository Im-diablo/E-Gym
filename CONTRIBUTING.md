# Contributing to E-Gym

Thank you for considering contributing to E-Gym! This document provides guidelines for contributing to the project.

## How to Contribute

### Reporting Bugs

If you find a bug, please create an issue with:
- Clear description of the bug
- Steps to reproduce
- Expected vs actual behavior
- Screenshots (if applicable)
- Environment details (OS, browser, Java version)

### Suggesting Features

Feature suggestions are welcome! Please:
- Check if the feature already exists
- Provide clear use case
- Explain expected behavior
- Consider implementation complexity

### Pull Requests

1. **Fork the Repository**
   ```bash
   git clone https://github.com/yourusername/E-Gym.git
   cd E-Gym
   ```

2. **Create a Branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make Changes**
   - Follow existing code style
   - Add comments for complex logic
   - Test your changes thoroughly

4. **Commit Changes**
   ```bash
   git add .
   git commit -m "Add: Brief description of changes"
   ```

5. **Push to GitHub**
   ```bash
   git push origin feature/your-feature-name
   ```

6. **Create Pull Request**
   - Provide clear description
   - Reference related issues
   - Include screenshots if UI changes

## Code Style Guidelines

### Java
- Use camelCase for variables and methods
- Use PascalCase for class names
- Add JavaDoc comments for public methods
- Follow standard Java naming conventions

### JSP
- Indent with 4 spaces
- Use meaningful variable names
- Separate business logic from presentation
- Add comments for complex sections

### SQL
- Use uppercase for SQL keywords
- Use lowercase for table/column names
- Add indexes for frequently queried columns

## Testing

Before submitting:
- Test all functionality manually
- Verify database operations
- Check for SQL injection vulnerabilities
- Test on different browsers
- Ensure no console errors

## Code Review Process

1. Maintainers review pull requests
2. Feedback provided within 48 hours
3. Address review comments
4. Approval and merge

## Development Setup

1. Install prerequisites (JDK, MySQL, Tomcat)
2. Import project into Eclipse
3. Configure database connection
4. Run on local Tomcat server
5. Test all features

## Questions?

Feel free to open an issue for any questions or clarifications.

Thank you for contributing!
