# Ruby Interview Repository

This repository is designed for live coding pair-programming interviews using
Ruby. Candidates will work on coding challenges and submit their solutions via
Pull Requests.

## Prerequisites

- Ruby 3.2.3 or higher
- Bundler gem

## Setup

1. **Fork this repository** to your GitHub account
2. **Clone your fork** locally:

   ```bash
   git clone https://github.com/YOUR_USERNAME/interview-ruby.git
   cd interview-ruby
   ```

3. **Install dependencies**:

   ```bash
   bundle install
   ```

## Development Workflow

### Running Tests

```bash
# Run all tests
bundle exec rspec

# Run tests with verbose output
bundle exec rake spec:verbose
```

### Code Linting

We use [StandardRB](https://github.com/standardrb/standard) for code linting:

```bash
# Check for linting issues
bundle exec standardrb

# Auto-fix linting issues (when possible)
bundle exec standardrb --fix
# OR
bundle exec rake lint:fix
```

### Running Both Linting and Tests

```bash
# Run linting and tests together
bundle exec rake
```

## Project Structure

```text
├── lib/           # Main Ruby source files
├── spec/          # RSpec test files
├── Gemfile        # Ruby dependencies
├── Rakefile       # Build tasks
└── README.md      # This file
```

## Coding Guidelines

1. **Follow Ruby Standard Style**: All code must pass `standardrb` linting
2. **Write Tests**: All functionality should be tested with RSpec
3. **Meaningful Commit Messages**: Use clear, descriptive commit messages
4. **Small, Focused Commits**: Make incremental changes with logical grouping

## Example: Calculator Class

See `lib/calculator.rb` and `spec/calculator_spec.rb` for a simple example of:

- A Ruby class with methods
- Comprehensive RSpec tests
- StandardRB compliant code style

## Submitting Your Solution

1. **Create a new branch** for your work:

   ```bash
   git checkout -b solution/your-feature-name
   ```

2. **Make your changes** following the coding guidelines

3. **Run the full test suite** before submitting:

   ```bash
   bundle exec rake
   ```

4. **Commit your changes**:

   ```bash
   git add .
   git commit -m "Implement feature X with comprehensive tests"
   ```

5. **Push to your fork**:

   ```bash
   git push origin solution/your-feature-name
   ```

6. **Create a Pull Request** from your fork to the original repository

## Automated Checks

All Pull Requests will automatically run:

- **StandardRB linting** - Code must follow Ruby Standard Style
- **RSpec tests** - All tests must pass

The CI pipeline will block merging if either linting or tests fail.

## Interview Process

During the interview, you may be asked to:

- Implement new functionality
- Debug existing code
- Write tests for untested code
- Refactor existing implementations
- Explain your design decisions

## Tips for Success

- **Test-Driven Development**: Consider writing tests first
- **Small Steps**: Make incremental changes and run tests frequently
- **Ask Questions**: Clarify requirements before implementing
- **Think Out Loud**: Explain your thought process as you code
- **Use Git Effectively**: Make meaningful commits throughout your work

## Getting Help

If you encounter any setup issues:

1. Check that you're using Ruby 3.2.3+
2. Ensure bundler is installed: `gem install bundler`
3. Try deleting `Gemfile.lock` and running `bundle install` again
