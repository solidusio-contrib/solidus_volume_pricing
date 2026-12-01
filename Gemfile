# frozen_string_literal: true

source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

gemspec

branch = ENV.fetch("SOLIDUS_BRANCH", "v4.6")
gem "solidus", github: "solidusio/solidus", branch: branch

# The solidus_frontend gem has been pulled out since v3.2
gem "solidus_frontend"

rails_requirement_string = ENV.fetch("RAILS_VERSION", "~> 8.0")
# CI passes bare versions such as "8.1", which Bundler reads as "= 8.1.0".
rails_requirement_string = "~> #{rails_requirement_string}.0" if rails_requirement_string.match?(/\A\d+\.\d+\z/)
gem "rails", rails_requirement_string

# Provides basic authentication functionality for testing parts of your engine
gem "solidus_auth_devise"

rails_version = Gem::Requirement.new(rails_requirement_string).requirements[0][1]
case ENV.fetch("DB", nil)
when "mysql"
  gem "mysql2"
when "postgresql"
  gem "pg"
else
  sqlite_version = (rails_version < Gem::Version.new(7.2)) ? "~> 1.4" : "~> 2.0"
  gem "sqlite3", sqlite_version
end

json_version = (rails_version < Gem::Version.new(8.1)) ? "~> 2.0" : "~> 3.0"
gem "json", json_version

# Use a local Gemfile to include development dependencies that might not be
# relevant for the project or for other contributors, e.g. pry-byebug.
#
# We use `send` instead of calling `eval_gemfile` to work around an issue with
# how Dependabot parses projects: https://github.com/dependabot/dependabot-core/issues/1658.
send(:eval_gemfile, "Gemfile-local") if File.exist? "Gemfile-local"

gem "csv", "~> 3.3"
