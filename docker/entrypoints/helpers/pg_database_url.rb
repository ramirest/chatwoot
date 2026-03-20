#!/usr/bin/env ruby
require 'uri'

# Let DATABASE_URL env take presedence over individual connection params.
database_connection_uri = ENV['DATABASE_CONNECTION_URI']
database_url = ENV['DATABASE_URL']

if !database_connection_uri.nil? && database_connection_uri != ''
  uri = URI(database_connection_uri)
  puts "export POSTGRES_HOST=#{uri.host} POSTGRES_PORT=#{uri.port} POSTGRES_USERNAME=#{uri.user}"
elsif !database_url.nil? && database_url != ''
  uri = URI(database_url)
  puts "export POSTGRES_HOST=#{uri.host} POSTGRES_PORT=#{uri.port} POSTGRES_USERNAME=#{uri.user}"
elsif ENV['POSTGRES_PORT'].nil? || ENV['POSTGRES_PORT'] == ''
  puts 'export POSTGRES_PORT=5432'
end
