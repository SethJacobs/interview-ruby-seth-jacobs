# frozen_string_literal: true

require "rspec/core/rake_task"

# Default task
desc "Run linting and tests"
task default: [:lint, :spec]

# Linting task
desc "Run standardrb linter"
task :lint do
  sh "bundle exec standardrb"
end

desc "Auto-fix linting issues"
task "lint:fix" do
  sh "bundle exec standardrb --fix"
end

# Test task
RSpec::Core::RakeTask.new(:spec)

desc "Run tests with verbose output"
RSpec::Core::RakeTask.new("spec:verbose") do |t|
  t.verbose = true
end

namespace :coverage do
  desc "Run tests and fail if coverage < 100%"
  task :enforce do
    ENV["COVERAGE"] = "true"
    Rake::Task["spec"].invoke
  end
end
